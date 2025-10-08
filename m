From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.tcod-haskell: fix eval with allowBroken
Date: Wed, 08 Oct 2025 07:32:44 +0000
Message-ID: <449764.rc2412872248@nixpkgs.nixlore.dev>
In-Reply-To: <449764.r3313392965@nixpkgs.nixlore.dev>
References: <449764@nixpkgs.nixlore.dev> <449764.r3313392965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449764#discussion_r2412872248
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -845,6 +845,10 @@ builtins.intersectAttrs super {
>    colour = dontCheck super.colour;
>    spatial-rotations = dontCheck super.spatial-rotations;
>  
> +  tcod-haskell = overrideCabal (drv: {
> +    libraryPkgconfigDepends = [ ];
> +  }) super.tcod-haskell;
> +

No need for this override here, because there is no specific code for libtcod in cabal2nix.

You'll need to run `maintainers/scripts/haskell/regenerate-hackage-packages.sh --fast` once - that will change `hackage-packages.nix` accordingly.
