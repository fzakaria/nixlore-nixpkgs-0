From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{liquidhaskell, liquidhaskell-boot, liquid-fixpoint, smtlib-backends-process, smtlib-backends-tests}: unbreak
Date: Fri, 15 Aug 2025 19:40:06 +0000
Message-ID: <433722.rc2279755776@nixpkgs.nixlore.dev>
In-Reply-To: <433722.patch.c36dbedd95db@nixpkgs.nixlore.dev>
References: <433722@nixpkgs.nixlore.dev> <433722.patch.c36dbedd95db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433722#discussion_r2279755776
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3196,6 +3196,25 @@ with haskellLib;
> [...]
> +
> +  # 2025-8-13: the test suite depends on CVC5 and Z3 being available at run time
> +  liquid-fixpoint = overrideCabal (drv: {
> +    testSystemDepends = (drv.testSystemDepends or [ ]) ++ [
> +      pkgs.cvc5
> +      pkgs.z3
> +    ];
> +  }) super.smtlib-backends-process;

Copy&Paste error:

```suggestion
  # 2025-8-13: the test suite depends on CVC5 and Z3 being available at run time
  liquid-fixpoint = overrideCabal (drv: {
    testSystemDepends = (drv.testSystemDepends or [ ]) ++ [
      pkgs.cvc5
      pkgs.z3
    ];
  }) super.liquid-fixpoint;
```
