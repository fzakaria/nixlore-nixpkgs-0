From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{liquidhaskell, liquidhaskell-boot, liquid-fixpoint, smtlib-backends-process, smtlib-backends-tests}: unbreak
Date: Tue, 19 Aug 2025 15:53:16 +0000
Message-ID: <433722.rc2285687899@nixpkgs.nixlore.dev>
In-Reply-To: <433722.patch.c36dbedd95db@nixpkgs.nixlore.dev>
References: <433722@nixpkgs.nixlore.dev> <433722.patch.c36dbedd95db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433722#discussion_r2285687899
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
> +  - liquidhaskell == 0.9.10.*
> +  - liquidhaskell-boot == 0.9.10.*
> +  # the current liquidhaskell-boot requires this specific version of liquid-fixpoint
> +  - liquid-fixpoint == 0.9.6.3.2

I was thinking like this:

```suggestion
  # liquidhaskell-boot 0.9.10.1.2 requires this specific version of liquid-fixpoint
  - liquid-fixpoint == 0.9.6.3.2
```

This way we can quickly check whether `liquidhaskell-boot` is still on 0.9.10.1.2 or not - and based on that consider even trying to update `liquid-fixpoint`.

Without the version number, we don't know anymore when exactly this specific constraint was introduced (except when git blaming our way through).
