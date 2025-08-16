From: "ulysses4ever" <ulysses4ever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{liquidhaskell, liquidhaskell-boot, liquid-fixpoint, smtlib-backends-process, smtlib-backends-tests}: unbreak
Date: Sat, 16 Aug 2025 00:39:13 +0000
Message-ID: <433722.rc2280070144@nixpkgs.nixlore.dev>
In-Reply-To: <433722.rc2279756974@nixpkgs.nixlore.dev>
References: <433722@nixpkgs.nixlore.dev> <433722.rc2279756974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433722#discussion_r2280070144
X-GitHub-Login: ulysses4ever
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

Good question. Not essentially. I made it shorter using an analogous comment (about `ogma-cli`) below. The ticket has since been closed but an analogous one popped up, so I now reference it.
