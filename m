From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {_7zz,_7zip-zstd}/setup-hook.sh: don't extract alternate streams; allow safe parent symlinks; _7zip-zstd: install 7z.so on darwin
Date: Fri, 11 Sep 2026 02:44:15 +0000
Message-ID: <562093.c5628666458@nixpkgs.nixlore.dev>
In-Reply-To: <562093@nixpkgs.nixlore.dev>
References: <562093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562093#issuecomment-5628666458
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Demo program that demonstates that `-snld` is safe:

```shell
#!/usr/bin/env bash

set -euo pipefail

seven_zip=$(nix build --no-link --print-out-paths nixpkgs#_7zz)/bin/7zz

demo_root=$(mktemp -d "${TMPDIR:-/tmp}/7zip-snld-demo.XXXXXX")
trap 'rm -rf "$demo_root"' EXIT

mkdir -p \
    "$demo_root/input/tree/safe" \
    "$demo_root/input/tree/escape"
touch "$demo_root/input/tree/target"
touch "$demo_root/outside"

# Resolves to input/tree/target and remains inside the extraction root.
ln -s ../target "$demo_root/input/tree/safe/link"

# Resolves to demo_root/outside, beyond the extraction root.
ln -s ../../../outside "$demo_root/input/tree/escape/link"

tar -cf "$demo_root/links.tar" -C "$demo_root/input" .

mkdir "$demo_root/output"
if "$seven_zip" x -bd -snld -o"$demo_root/output" "$demo_root/links.tar"; then
    echo "ERROR: 7-Zip accepted the escaping symlink"
    exit 1
fi

safe_link="$demo_root/output/tree/safe/link"
escape_link="$demo_root/output/tree/escape/link"

[[ -L $safe_link ]]
[[ $(readlink "$safe_link") == ../target ]]
[[ -e $safe_link ]]
[[ ! -L $escape_link ]]

printf '\nPASS: -snld created the in-tree ../target link and rejected ../../../outside.\n'

```

```
>  /tmp/7zip-snld-demo.sh

7-Zip (z) 26.02 (arm64) : Copyright (c) 1999-2026 Igor Pavlov : 2026-06-25
 64-bit arm_v:8-A locale=C.UTF-8 Threads:10 OPEN_MAX:4096, ASM

Scanning the drive for archives:
1 file, 4608 bytes (5 KiB)

Extracting archive: /var/folders/36/97s55mw54fzb0bw3r2w44h9r0000gn/T//7zip-snld-demo.EIG54V/links.tar
--
Path = /var/folders/36/97s55mw54fzb0bw3r2w44h9r0000gn/T//7zip-snld-demo.EIG54V/links.tar
Type = tar
Physical Size = 4608
Headers Size = 4608
Code Page = UTF-8
Characteristics = POSIX ASCII

ERROR: Dangerous link path was ignored : ./tree/escape/link : ../../../outside

Sub items Errors: 1

Archives with Errors: 1

Sub items Errors: 1

PASS: -snld created the in-tree ../target link and rejected ../../../outside.
```
