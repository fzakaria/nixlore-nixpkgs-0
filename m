From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix on aarch64-darwin (all nix versions probably)
Date: Fri, 09 Jan 2026 11:25:28 +0000
Message-ID: <476794.c3728514253@nixpkgs.nixlore.dev>
In-Reply-To: <476794@nixpkgs.nixlore.dev>
References: <476794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476794#issuecomment-3728514253
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> /nix/var/nix/builds/nix-97496-3659740541/nix-test/flakes/shebang/nonFlake/shebang.sh: line 6: 84675 Segmentation fault: 11     foo
> ```

Not sure if relevant, but I've seen similar errors while building different packages on aarch64-darwin.  One example is https://github.com/NixOS/nixpkgs/pull/478345.

Note that [pkgs/build-support/setup-hooks/audit-tmpdir.sh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/audit-tmpdir.sh) also have no shebang.

Build log:
```
qq> building '/nix/store/fjxiyby93mjl5zyk1y0xlxyw5r72yn6l-qq-6.9.87-2026-01-08.drv'
qq> Running phase: unpackPhase
qq> unpacking source archive /nix/store/yby1dp7p5kqa112l67rih7g82qjpzl0d-QQ_6.9.87_260108_01.dmg
qq> WARNING: cannot fopen TabControl_�+.png
qq> WARNING: cannot fopen TabControl_�+@2x.png
qq> source root is .
qq> Running phase: patchPhase
qq> Running phase: updateAutotoolsGnuConfigScriptsPhase
qq> Running phase: configurePhase
qq> no configure script, doing nothing
qq> Running phase: buildPhase
qq> no Makefile or custom buildPhase, doing nothing
qq> Running phase: installPhase
qq> Running phase: fixupPhase
qq> checking for references to /nix/var/nix/builds/nix-75369-1435281965/ in /nix/store/xc3vxj026p8pxswc6d0c16vm66k1yd29-qq-6.9.87-2026-01-08...
qq> /nix/store/cv1d7p48379km6a85h4zp6kr86brh32q-audit-tmpdir.sh: line 39: 75460 Broken pipe: 13            find "$dir" -type f -not -path '*/.build-id/*' -print0
qq>      75461 Segmentation fault: 11     | while IFS= read -r -d '' file; do
qq>     if isELF "$file"; then
qq>         printf '%s\0' "$file" 1>&3;
qq>     else
qq>         if isScript "$file"; then
qq>             filename=${file##*/}; dir=${file%/*}; if [ -e "$dir/.$filename-wrapped" ]; then
qq>                 printf '%s\0' "$file" 1>&4;
qq>             fi;
qq>         fi;
qq>     fi;
qq> done
qq> patching script interpreter paths in /nix/store/xc3vxj026p8pxswc6d0c16vm66k1yd29-qq-6.9.87-2026-01-08
qq> stripping (with command strip and flags -S) in  /nix/store/xc3vxj026p8pxswc6d0c16vm66k1yd29-qq-6.9.87-2026-01-08/Applications
```
