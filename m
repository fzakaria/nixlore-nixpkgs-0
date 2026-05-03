From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: 5.45 -> 5.47
Date: Sun, 03 May 2026 21:12:07 +0000
Message-ID: <514964.c4367185856@nixpkgs.nixlore.dev>
In-Reply-To: <514964@nixpkgs.nixlore.dev>
References: <514964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514964#issuecomment-4367185856
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 8281160d1586ddae424604feb46a84c4d414fc1b `file: 5.45 -> 5.47` broke `xdg-utils` in `staging` as:

```
$ nix build --no-link -f. xdg-utils -L
...
xdg-utils> Running phase: fixupPhase
xdg-utils> [resholve context] : invoking resholve with PWD=/nix/store/pslz6wzmgkahabhw9sik5zhgb1p3f17m-xdg-utils-1.2.1
xdg-utils> [resholve context] RESHOLVE_LORE=/nix/store/i0aj4xvwsfx7lgdzmzqb3viibpnz5p8n-more-binlore
xdg-utils> [resholve context] RESHOLVE_EXECER=cannot:/nix/store/lsn5j2krmifma5aka3k2q7vvkv2vcqgd-xdg-user-dirs-0.20/bin/xdg-user-dir
xdg-utils> [resholve context] RESHOLVE_FAKE='external:explorer.exe;gnome-default-applications-properties;kde-config;xprop;gconftool-2'
xdg-utils> [resholve context] RESHOLVE_INPUTS=/nix/store/y4vsfzk0af3h0nvsc07gn5p7xz933rrf-dbus-1.16.2/bin:/nix/store/9ypz3flqsrl5xl495mm8h645gadjsxi1-coreutils-9.11/bin:/nix/store/gn94gpcp5q08x4v6g8mvw8v4r65rcjzk-gnugrep-3.12/bin:/nix/store/kgxafhycw2kybbqih759ykc2043qyi5j-gnused-4.9/bin:/nix/store/lsn5j2krmifma5aka3k2q7vvkv2vcqgd-xdg-user-dirs-0.20/bin
xdg-utils> [resholve context] RESHOLVE_INTERPRETER=/nix/store/p2pw8zg2jk47i4mflmzsjfd6pgidgr06-bash-interactive-5.3p9/bin/bash
xdg-utils> [resholve context] RESHOLVE_KEEP='$KDE_SESSION_VERSION'
xdg-utils> [resholve context] RESHOLVE_PROLOGUE=/nix/store/g5fv531lzlaf7hcbdrm9kcdwfsxvj7lw-xdg-utils-prologue
xdg-utils> [resholve context] /nix/store/rd754glbvbcn0pykhq6j3b9ymwh0w6m5-resholve-0.10.7/bin/resholve --overwrite bin/xdg-desktop-icon

xdg-utils>                   eval 'cp "$desktop_file" "$x/$basefile"'$xdg_redirect_output
xdg-utils>                        ^
xdg-utils> /nix/store/pslz6wzmgkahabhw9sik5zhgb1p3f17m-xdg-utils-1.2.1/bin/xdg-desktop-icon:781: FEEDBACK WANTED: Letting quoted 'eval' through for now.
xdg-utils>
xdg-utils> https://github.com/abathur/resholve/issues/2
xdg-utils>               grep -q "^Exec.*$base" "$file" || continue
xdg-utils>               ^~~~
xdg-utils> /nix/store/pslz6wzmgkahabhw9sik5zhgb1p3f17m-xdg-utils-1.2.1/bin/xdg-desktop-icon:247: I don't have any lore for '/nix/store/gn94gpcp5q08x4v6g8mvw8v4r65rcjzk-gnugrep-3.12/bin/grep'
```
