From: "ulysses4ever" <ulysses4ever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{liquidhaskell, liquidhaskell-boot, liquid-fixpoint, smtlib-backends-process, smtlib-backends-tests}: unbreak
Date: Tue, 19 Aug 2025 14:43:19 +0000
Message-ID: <433722.rc2285503438@nixpkgs.nixlore.dev>
In-Reply-To: <433722.rc2285483900@nixpkgs.nixlore.dev>
References: <433722@nixpkgs.nixlore.dev> <433722.rc2285483900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433722#discussion_r2285503438
X-GitHub-Login: ulysses4ever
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

I was afraid of using any form of wildcards (*) in these: they are very delicate things, and I'm pretty sure it can brake if it gets an even slightly different version. I can change it for sure but I'm sceptical.
