From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.{rvar,QuickCheck-safe}: fix build
Date: Sat, 13 Jun 2026 15:37:39 +0000
Message-ID: <531374.rc3408180945@nixpkgs.nixlore.dev>
In-Reply-To: <531374.patch.248b70dc3bd5@nixpkgs.nixlore.dev>
References: <531374@nixpkgs.nixlore.dev> <531374.patch.248b70dc3bd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531374#discussion_r3408180945
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -376,6 +376,14 @@ with haskellLib;
> [...]
>  
> +  # https://github.com/haskell-numerics/random-fu/issues/100
> +  rvar = super.rvar.override {
> +    random = self.random_1_2_1_3;
> +  };
> +
> +  # Allow QuickCheck >= 2.16
> +  QuickCheck-safe = doJailbreak super.QuickCheck-safe;

Can you link an upstream issue here as well?
