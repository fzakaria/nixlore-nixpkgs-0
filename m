From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{liquidhaskell, liquidhaskell-boot, liquid-fixpoint, smtlib-backends-process, smtlib-backends-tests}: unbreak
Date: Tue, 19 Aug 2025 15:51:18 +0000
Message-ID: <433722.rc2285682984@nixpkgs.nixlore.dev>
In-Reply-To: <433722.patch.c36dbedd95db@nixpkgs.nixlore.dev>
References: <433722@nixpkgs.nixlore.dev> <433722.patch.c36dbedd95db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433722#discussion_r2285682984
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -791,11 +791,25 @@ builtins.intersectAttrs super {
> [...]
> +  liquid-fixpoint = dontCheck (
> +    overrideCabal (drv: {
> +      preCheck = ''
> +        export PATH=$PWD/dist/build/fixpoint:$PATH
> +      ''
> +      + (drv.preCheck or "");
> +    }) super.liquid-fixpoint
> +  );

This doesn't make sense to me - why are we now saying `dontCheck` *and* `preCheck = ...`? I don't think we need the preCheck stuff if we disable the tests, right?
