#!/bin/sh -e
# We want each file to be a separate argument below so we allow unquoted
# variables.
# shellcheck disable=SC2086

get_scm_dir()
{
    if [ -e .git ]; then
        echo "$(dirname "$0")"/scm/git
    else
        echo "$(dirname "$0")"/scm/hg
    fi
}
SCM_DIR=$(get_scm_dir)

ALL_FILES=$("${SCM_DIR}/ls-files.sh")
SH_FILES=$("${SCM_DIR}/ls-files.sh" | grep '\.sh$' | tr '\n' ' ')

scripts/check-whitespace.sh ${ALL_FILES}
shellcheck ${SH_FILES}
