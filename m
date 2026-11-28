From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ili2c: mark broken
Date: Sat, 28 Nov 2026 23:08:56 +0000
Message-ID: <594519.c7247232605@nixpkgs.nixlore.dev>
In-Reply-To: <594519@nixpkgs.nixlore.dev>
References: <594519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594519#issuecomment-7247232605
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> because current nixpkgs (outdated) version is broken since the last ant update

In case you refer to a feature of ili2c not working: Please tell which feature and please provide steps to reproduce.

In case you refer to a failing build: Can't reproduce on current `master` (c646b6aa):
```
~/dev/nixpkgs> jj status
The working copy has no changes.
Working copy  (@) : nkxurxkz 57d32ecf (empty) (no description set)
Parent commit (@-): mpltykso c646b6aa master | (empty) surface-control: use finalAttrs (#594248)
~/dev/nixpkgs> nix build --no-link .#ili2c
~/dev/nixpkgs> $env.LAST_EXIT_CODE
0
```
Same for 93b565316f437a98480dcd0d1e9e986cb554100e (where PR #560919, which bumped `ant` from 1.10.17 to 1.10.18 got merged) and 1b1a5da89a42de8335f523bd6dca23044b4ba134 (currently last change to `ant` on `master` according to https://github.com/NixOS/nixpkgs/commits/master/pkgs/by-name/an/ant)

Output of `nix-info -m`
- system: `"x86_64-linux"`
 - host os: `Linux 6.18.63, NixOS, 26.11 (Zokor), 26.11.20261111.d4f25a3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.97.0-dev-pre20261112-dev_dba4c63
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/das-g/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/das-g/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/das-g/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/das-g/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/das-g/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/w9cr5pxpnsil6zbyiknsnczg48af3gff-gnome-settings-daemon-51.0/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/3gk5aly33mf24ikl14hkhrd1y09x21ak-lix-2.97.0-dev-pre20261112-dev_dba4c63/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/yxkqzvl5bf7knrh55lbl5xjxksq6ydmp-source`

On what Nixpkgs revision and on what system did the build problem occur and what was/were the exact error message(s)?

What specific Ant update are you referring to?
