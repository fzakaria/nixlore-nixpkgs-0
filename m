From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] various: rename references to old xorg package names to their new names
Date: Fri, 06 Feb 2026 09:54:04 +0000
Message-ID: <487427.c3859234828@nixpkgs.nixlore.dev>
In-Reply-To: <487427@nixpkgs.nixlore.dev>
References: <487427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487427#issuecomment-3859234828
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as of now, there are no new references to these aliases in staging

```fish
$ set pkgs (git log --oneline -n28 xorg-remove-aliases-2~ | cut -d' ' -f 6 | string join '|')
$ rg $pkgs | rg -v '^pkgs/top-level/aliases\.nix' | rg -v "($pkgs)(.so|Support)" | rg -v "(lib/|--pname )($pkgs)"
pkgs/tools/graphics/mangohud/default.nix:      libX11 = libx11;
pkgs/by-name/xv/xvkbd/package.nix:    # workaround absence of libXt in $DESTDIR location.
pkgs/by-name/xt/xteddy/package.nix:    "${finalAttrs.src}/debian/patches/10_libXext.patch"
pkgs/applications/virtualization/virtualbox/default.nix:    grep 'libXfixes\.so\.3'     src include -rI --files-with-match | xargs sed -i -e '
nixos/modules/config/xdg/icons.nix:    # libXcursor looks for cursors in XCURSOR_PATH
nixos/doc/manual/release-notes/rl-2305.section.md:- Deprecated `xlibsWrapper` transitional package has been removed in favour of direct use of its constituents: `xorg.libX11`, `freetype` and others.
pkgs/by-name/fx/fxlinuxprintutil/package.nix:    # /usr/lib/X11/locale with /nix/store/libX11/share/X11/locale
pkgs/by-name/fx/fxlinuxprintutil/package.nix:      libX11 = libx11;
pkgs/by-name/fx/fxlinuxprintutil/fxlocalechk.tcl.patch:+set locale_alias_path @libX11@/share/X11/locale
pkgs/by-name/jo/josm/package.nix:        # Add libXxf86vm to path because it is needed by at least Kendzi3D plugin
pkgs/by-name/pl/plplot/package.nix:    libX11 = libx11;
pkgs/development/haskell-modules/hackage-packages.nix:          description = "Open OpenGL context windows in X11 with libX11";
```

^ all matches are non-references
