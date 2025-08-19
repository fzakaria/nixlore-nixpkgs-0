From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{liquidhaskell, liquidhaskell-boot, liquid-fixpoint, smtlib-backends-process, smtlib-backends-tests}: unbreak
Date: Tue, 19 Aug 2025 14:36:26 +0000
Message-ID: <433722.rc2285483900@nixpkgs.nixlore.dev>
In-Reply-To: <433722.patch.c36dbedd95db@nixpkgs.nixlore.dev>
References: <433722@nixpkgs.nixlore.dev> <433722.patch.c36dbedd95db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433722#discussion_r2285483900
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -31,6 +31,11 @@ default-package-overrides:
>    - hiedb < 0.7
>    # 2025-08-03: need to match stackage version of hosc
>    - hsc3 >= 0.21 && < 0.22
> +  # liquidhaskell(-boot) support one GHC at a time, so we choose the one matching the current GHC (9.10)
> +  - liquidhaskell == 0.9.10.1.2
> +  - liquidhaskell-boot == 0.9.10.1.2
> +  # liquidhaskell-boot above requires an older version of liquid-fixpoint:
> +  - liquid-fixpoint == 0.9.6.3.2

Can we do something like this?

```suggestion
  - liquidhaskell == 0.9.10.*
  - liquidhaskell-boot == 0.9.10.*
  # liquidhaskell-boot above requires an older version of liquid-fixpoint:
  - liquid-fixpoint == 0.9.6.3.2
```

(and probably something similar for liquid-fixpoint?)
