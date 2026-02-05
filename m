From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] various: rename references and deprecate alias
Date: Thu, 05 Feb 2026 18:04:52 +0000
Message-ID: <486994.c3855321115@nixpkgs.nixlore.dev>
In-Reply-To: <486994@nixpkgs.nixlore.dev>
References: <486994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486994#issuecomment-3855321115
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as of now, there are none
tested with

```
$ git fetch upstream
[...]
$ git reset --hard upstream/staging
HEAD is now at 77600db68bb2 Revert "python3Packages.elasticsearch: 8.18.1 -> 9.2.1"
$ git merge xorg-remove-aliases
[...]
$ rg (eval printf "%s\n" (git log xorg-remove-aliases --oneline -n19 | cut -d: -f1 | cut -d' ' -f2) | string join '|') | rg -v xcbutilxrm | rg -v '^pkgs/top-level/aliases.nix:'
pkgs/tools/typesetting/tex/texlive/tlpdb.nix:  collection-fontutils = {
pkgs/tools/typesetting/tex/texlive/tlpdb.nix:      "collection-fontutils"
pkgs/tools/typesetting/tex/texlive/tlpdb.nix:      "collection-fontutils"
pkgs/tools/typesetting/tex/texlive/tlpdb.nix:      "collection-fontutils"
pkgs/tools/typesetting/tex/texlive/tlpdb.nix:      "collection-fontutils"
pkgs/by-name/av/avalonia/package.nix:          --replace-fail '"libICE.so.6"' '"${lib.getLib libice}/lib/libICE.so.6"'
pkgs/by-name/av/avalonia/package.nix:          --replace-fail '"libSM.so.6"' '"${lib.getLib libsm}/lib/libSM.so.6"'
nixos/doc/manual/release-notes/rl-2205.section.md:      pkgs.xorg.fontbhlucidatypewriter100dpi
nixos/doc/manual/release-notes/rl-2205.section.md:      pkgs.xorg.fontbh100dpi
pkgs/by-name/gd/gdm/package.nix:      xorgserver = xorg-server;
pkgs/by-name/gd/gdm/fix-paths.patch:+        { "xorg", GDM_KEY_XORG_ENABLE, "@xorgserver@/bin/Xorg", "x11" },
pkgs/by-name/fo/font-util/package.nix:    pkgConfigModules = [ "fontutil" ];
pkgs/by-name/ic/iceauth/package.nix:    description = "libICE authority file utility";
pkgs/by-name/li/libxcb-cursor/package.nix:    url = "mirror://xorg/individual/lib/xcb-util-cursor-${finalAttrs.version}.tar.xz";
pkgs/by-name/li/libxcb-cursor/package.nix:      version="$(list-directory-versions --pname xcb-util-cursor \
pkgs/by-name/li/libsm/package.nix:    url = "mirror://xorg/individual/lib/libSM-${finalAttrs.version}.tar.xz";
pkgs/by-name/li/libsm/package.nix:      version="$(list-directory-versions --pname libSM \
pkgs/by-name/li/libice/package.nix:    url = "mirror://xorg/individual/lib/libICE-${finalAttrs.version}.tar.xz";
pkgs/by-name/li/libice/package.nix:      version="$(list-directory-versions --pname libICE \
pkgs/by-name/li/libfs/package.nix:    url = "mirror://xorg/individual/lib/libFS-${finalAttrs.version}.tar.xz";
pkgs/by-name/li/libfs/package.nix:      version="$(list-directory-versions --pname libFS \
pkgs/development/interpreters/python/manylinux/default.nix:      "libICE.so.6" = libice;
pkgs/development/interpreters/python/manylinux/default.nix:      "libSM.so.6" = libsm;

```
^ all matches are non-references
