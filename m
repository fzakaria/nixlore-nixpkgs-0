From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wpewebkit,webkitgtk_{6_0,4_1}: refactor to unified common.nix; add webkit WPE Port
Date: Sat, 21 Mar 2026 20:26:26 +0000
Message-ID: <501400.rc2970169505@nixpkgs.nixlore.dev>
In-Reply-To: <501400@nixpkgs.nixlore.dev>
References: <501400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501400#discussion_r2970169505
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkit/common.nix b/pkgs/development/libraries/webkit/common.nix
> @@ -98,10 +113,8 @@ clangStdenv.mkDerivation (finalAttrs: {
>    # Can't be linked within a 4GB address space.
>    separateDebugInfo = clangStdenv.hostPlatform.isLinux && !clangStdenv.hostPlatform.is32bit;
>  
> -  src = fetchurl {
> -    url = "https://webkitgtk.org/releases/webkitgtk-${finalAttrs.version}.tar.xz";
> -    hash = "sha256-Kygav4iU/8YXIVLlZgt17u7b4cxD1ng9Cdx598hlu0I=";
> -  };
> +  src =

GTK and WPE releases are currently in sync, but they're published independently so this could drift. Better to have each wrapper own its `version` and `src` and pass them in as arguments — then a version bump for one port can't accidentally apply the wrong hash to the other.

This means removing the `webkitgtkSrc`/`wpewebkitSrc` let-bindings from `common.nix` entirely, replacing `version` and `src` with parameters, and moving the `fetchurl` calls into each wrapper.
