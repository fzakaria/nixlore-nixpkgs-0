From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{liquidhaskell, liquidhaskell-boot, liquid-fixpoint, smtlib-backends-process, smtlib-backends-tests}: unbreak
Date: Fri, 15 Aug 2025 19:40:56 +0000
Message-ID: <433722.rc2279756974@nixpkgs.nixlore.dev>
In-Reply-To: <433722.patch.c36dbedd95db@nixpkgs.nixlore.dev>
References: <433722@nixpkgs.nixlore.dev> <433722.patch.c36dbedd95db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433722#discussion_r2279756974
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -794,8 +794,13 @@ builtins.intersectAttrs super {
> [...]
> -  liquidhaskell = dontCheck (disableSharedExecutables super.liquidhaskell);
> +  liquid-fixpoint = overrideCabal (drv: {
> +    preCheck = ''
> +      export PATH=$PWD/dist/build/fixpoint:$PATH
> +    ''
> +    + (drv.preCheck or "");
> +  }) super.liquid-fixpoint;
> +  liquidhaskell = dontCheck super.liquidhaskell;

Does the comment above need adjustment with this change?
