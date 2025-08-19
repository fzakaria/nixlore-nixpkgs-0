From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{liquidhaskell, liquidhaskell-boot, liquid-fixpoint, smtlib-backends-process, smtlib-backends-tests}: unbreak
Date: Tue, 19 Aug 2025 15:01:10 +0000
Message-ID: <433722.rc2285553510@nixpkgs.nixlore.dev>
In-Reply-To: <433722.rc2285483900@nixpkgs.nixlore.dev>
References: <433722@nixpkgs.nixlore.dev> <433722.rc2285483900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433722#discussion_r2285553510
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

Yeah, ofc they can break - but they are pinned regardless. With the wildcard, we get updates whenever the haskell-updates branch is updated. As a maintainer you will be pinged to fix the breakage.

That's better than keeping this on a more specific version than is required for GHC 9.10 forever and never updating, I think?

wrt to `liquid-fixpoint` it would be good to add the `0.9.10.1.2` version of `liquidhaskell-boot` to the comment. This makes it easier to later check whether this version can possibly be adjusted or not.
