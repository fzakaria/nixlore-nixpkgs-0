From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: prefer standard name for old and final Attrs
Date: Fri, 12 Dec 2025 08:31:46 +0000
Message-ID: <470081.rc2613375531@nixpkgs.nixlore.dev>
In-Reply-To: <470081.rc2613338609@nixpkgs.nixlore.dev>
References: <470081@nixpkgs.nixlore.dev> <470081.rc2613338609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470081#discussion_r2613375531
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
> @@ -27,19 +27,19 @@ let
> [...]
>      pname = "bash${lib.optionalString interactive "-interactive"}";
> -    version = "5.3${fa.patch_suffix}";
> -    patch_suffix = "p${toString (builtins.length upstreamPatches)}";
> +    version = "5.3${patch_suffix}";
>  
>      src = fetchurl {
> -      url = "mirror://gnu/bash/bash-${lib.removeSuffix fa.patch_suffix fa.version}.tar.gz";
> +      url = "mirror://gnu/bash/bash-${lib.removeSuffix patch_suffix finalAttrs.version}.tar.gz";

Right, and your refactoring is changing the expression because it no longer depends on finalAttrs, causing a stdenv rebuild. A refactor like this should cause 0 rebuilds, and I'm thinking it will once you revert this part
