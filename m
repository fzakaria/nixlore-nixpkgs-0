From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hip: increase simplifier ticks
Date: Sun, 22 Feb 2026 17:07:39 +0000
Message-ID: <492093.rc2838266634@nixpkgs.nixlore.dev>
In-Reply-To: <492093.patch.9dd7204f9fe1@nixpkgs.nixlore.dev>
References: <492093@nixpkgs.nixlore.dev> <492093.patch.9dd7204f9fe1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492093#discussion_r2838266634
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2515,6 +2515,13 @@ with haskellLib;
> [...]
>    }) super.hexstring;
>  
> +  # 2026-02-19: GHC 9.10 increased simplifier ticks, need higher threshold
> +  hip = overrideCabal (drv: {
> +    configureFlags = (drv.configureFlags or [ ]) ++ [
> +      "--ghc-options=-fsimpl-tick-factor=200"
> +    ];
> +  }) super.hip;

```suggestion
  # 2026-02-19: GHC 9.10 increased simplifier ticks, need higher threshold
  # https://github.com/lehins/hip/issues/56
  hip = overrideCabal (drv: {
    configureFlags = (drv.configureFlags or [ ]) ++ [
      "--ghc-options=-fsimpl-tick-factor=200"
    ];
  }) super.hip;
```
