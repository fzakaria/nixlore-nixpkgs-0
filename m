From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setup.sh, bash: isELF & isMachO no longer works with bash 5.3, which affects some wrapper (e.g. wrapQtAppsHook)
Date: Fri, 08 Aug 2025 20:45:49 +0000
Message-ID: <431934.c3169244185@nixpkgs.nixlore.dev>
In-Reply-To: <431934@nixpkgs.nixlore.dev>
References: <431934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431934#issuecomment-3169244185
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, looks like `read -r -n 4 -u 10 magic` changed semantics (or locale) to read CHARS instead of BYTES. On my `ru_RU.UTF-8` locale both `bash-5.2` and `bash-5.3` fail this one:
```bash
# cat setup.sh
# Return success if the specified file is a Mach-O object.
isMachO() {
    local fn="$1"
    local fd
    local magic
    exec {fd}< "$fn"
    read -r -n 4 -u "$fd" magic
    exec {fd}<&-

   printf "%s" "$magic" | hexdump -C

    if [[ "$magic" = $(echo -ne "\xcf\xfa\xed\xfe") ]]; then
        # MH_MAGIC_64 || MH_CIGAM_64
        return 0;
    fi
    return 1;
}

isMachO ./re2c.macho && echo yes || echo no
```
```
$ bash --version
GNU bash, version 5.2.37(1)-release (x86_64-pc-linux-gnu)
Copyright (C) 2022 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>

This is free software; you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.

$ bash -x ./setup.sh
+ isMachO ./re2c.macho
+ local fn=./re2c.macho
+ local fd
+ local magic
+ exec
+ read -r -n 4 -u 10 magic
+ exec
+ printf %s $'\317\372\355\376\f\001'
+ hexdump -C
00000000  cf fa ed fe 0c 01                                 |......|
00000006
++ echo -ne '\xcf\xfa\xed\xfe'
+ [[
      =  ]]
+ return 1
+ echo no
no

$ LANG=C bash -x ./setup.sh
+ isMachO ./re2c.macho
+ local fn=./re2c.macho
+ local fd
+ local magic
+ exec
+ read -r -n 4 -u 10 magic
+ exec
+ printf %s $'\317\372\355\376'
+ hexdump -C
00000000  cf fa ed fe                                       |....|
00000004
++ echo -ne '\xcf\xfa\xed\xfe'
+ [[  =  ]]
+ return 0
+ echo yes
yes
```
