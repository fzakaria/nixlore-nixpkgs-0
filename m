From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.dataframe: unpin from 0.3.3.6
Date: Mon, 01 Jun 2026 20:52:54 +0000
Message-ID: <526717.rc3337107043@nixpkgs.nixlore.dev>
In-Reply-To: <526717.patch.4b9529d4909e@nixpkgs.nixlore.dev>
References: <526717@nixpkgs.nixlore.dev> <526717.patch.4b9529d4909e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526717#discussion_r3337107043
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1783,6 +1790,15 @@ with haskellLib;
> [...]
> +    # doJailbreak doesn't catch the conitional constraint
> +    postPatch = (drv.postPatch or "") + ''
> +      sed -i 's/ghc-typelits-natnormalise ==0.9.3/ghc-typelits-natnormalise/' dataframe-hasktorch.cabal
> +    '';
> +  }) super.dataframe-hasktorch;
> +
> +  ghc-typelits-extra = dontCheck super.ghc-typelits-extra;
> +

Seems like some unrelated changes have sneaked in.
