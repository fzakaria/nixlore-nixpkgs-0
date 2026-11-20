From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shogihome: fix darwin sandboxed build
Date: Fri, 20 Nov 2026 13:42:08 +0000
Message-ID: <590812.rc4643122620@nixpkgs.nixlore.dev>
In-Reply-To: <590812.rc4642786898@nixpkgs.nixlore.dev>
References: <590812@nixpkgs.nixlore.dev> <590812.rc4642786898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590812#discussion_r4643122620
X-GitHub-Login: iedame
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

Thank you for the feedback! I am not very familiar with electron packages, so this is interesting information. I’ll keep an eye on electron-builder v27, since ELECTRON_BUILDER_ICONS_TOOLSET_DIR goes away there, and I think more packages can be fixed with the same approach.

I also added autoSignDarwinBinariesHook to fix the launch crash that naderhaj found, could you take another look?

I can step up as darwin maintainer for shogihome. It came up in the nixpkgs gaming team packages I’m going through, and that’s how I got to this fix.
