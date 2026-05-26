From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghc-typelits-natnormalise: fix tests
Date: Tue, 26 May 2026 14:47:16 +0000
Message-ID: <524100.rc3304616792@nixpkgs.nixlore.dev>
In-Reply-To: <524100.r4364735421@nixpkgs.nixlore.dev>
References: <524100@nixpkgs.nixlore.dev> <524100.r4364735421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524100#discussion_r3304616792
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
> @@ -105,6 +105,16 @@ with haskellLib;
> [...]
>    generic-lens = dontCheck super.generic-lens;
>  
> +  # Tests spawn ghc with -fplugin and need this package's in-place package db.
> +  # https://hydra.nixos.org/build/329190094
> +  ghc-typelits-natnormalise = warnAfterVersion "0.9.6" (
> +    overrideCabal (drv: {
> +      preCheck = (drv.preCheck or "") + ''
> +        export NIX_GHC_PACKAGE_PATH_FOR_TEST=$PWD/dist/package.conf.inplace/:$packageConfDir:

The trailing `:` should not be necessary.

```suggestion
        export NIX_GHC_PACKAGE_PATH_FOR_TEST=$PWD/dist/package.conf.inplace/:$packageConfDir
```
