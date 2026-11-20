From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shogihome: fix darwin sandboxed build
Date: Fri, 20 Nov 2026 13:07:24 +0000
Message-ID: <590812.rc4642786898@nixpkgs.nixlore.dev>
In-Reply-To: <590812.patch.f51ab2ef2c47@nixpkgs.nixlore.dev>
References: <590812@nixpkgs.nixlore.dev> <590812.patch.f51ab2ef2c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590812#discussion_r4642786898
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shogihome/package.nix b/pkgs/by-name/sh/shogihome/package.nix
> @@ -18,6 +19,14 @@
>    jq,
>  }:
>  
> +let
> +  # electron-builder downloads this icon toolset (JavaScript and WebAssembly) to convert
> +  # the app icon for macOS
> +  iconsToolset = fetchzip {
> +    url = "https://github.com/electron-userland/electron-builder-binaries/releases/download/icons@1.2.3/icons-bundle.tar.gz";

**note** (non-blocking):

As a note for future updates, `icons@1.2.3` is pinned to a fixed version here. Also, judging from
https://github.com/electron-userland/electron-builder/blob/10f6f710a71ac6c111b0f9a7dc1d1bfab9632095/website/docs/migration/v27-build-changes.md?plain=1#L153-L196 and
https://github.com/sunfish-shogi/shogihome/blob/v1.30.0/package.json#L98, `ELECTRON_BUILDER_ICONS_TOOLSET_DIR` will stop working in the next major `electron-builder` update to v27.
If this breaks again in future updates and no Darwin maintainer steps up, I may simply mark it as broken on Darwin.
