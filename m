From: "iam-TJ" <iam-TJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: add MODULE_DECOMPRESS to common-config.nix
Date: Wed, 05 Aug 2026 08:48:02 +0000
Message-ID: <546157.c5189637317@nixpkgs.nixlore.dev>
In-Reply-To: <546157@nixpkgs.nixlore.dev>
References: <546157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546157#issuecomment-5189637317
X-GitHub-Login: iam-TJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it not possible for us to write a script/hook which can assert that every ko.xz file in $out is compressed correctly so that it can be decompressed without issue through this mechanism, at build time, through a hook?

This could be the basis for a check:
```
#!/usr/bin/env sh
# SPDX-License-Identifier: GPL-2.0
# Copyright 2026 Tj <linux@iam.tj>
#
# Find xz compressed kernel modules that use options not compatible with kernel decompressor
#
# set KERNEL in environment to parent directory of modules to be checked
# otherwise the current running kernel's modules will be checked

set -e

kernel="${KERNEL:-/usr/lib/modules/$(uname -r)/kernel}"
if ! [ -d "${kernel}" ]; then
  printf "Error: %s '%s'\n" "Directory incorrect" "${kernel}"
  exit 1
fi
cd "${kernel}" || exit 1

find . -type f -name '*.ko.xz' | \
  while read -r filename; do
    xz --robot --list --verbose --verbose "${filename}" \
      | grep '^block' \
      | while read -r _type _st_num _blk_num_st _blk_num_file _file_off_comp _file_off_uncomp \
                _size_comp _size_uncomp _comp_ratio _check _check_hex _blk_hd_size _blk_flags \
                _size_comp_data _decomp_mem_req _filters ; do
          printf "%s %s %s\n" "${filename}" "${_check}" "${_filters}"
        done
  done \
  | grep -vE '(CRC32|dict=1MiB)'
```
I deliberately recompressed a single module with `xz` default options and then ran it against 4231 modules and it reports:
```
$ /usr/my/bin/linux-xz-check.sh
./drivers/i2c/busses/i2c-i801.ko.xz CRC64 --lzma2=dict=8MiB
```
