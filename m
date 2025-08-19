From: "ulysses4ever" <ulysses4ever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{liquidhaskell, liquidhaskell-boot, liquid-fixpoint, smtlib-backends-process, smtlib-backends-tests}: unbreak
Date: Tue, 19 Aug 2025 15:46:52 +0000
Message-ID: <433722.rc2285672584@nixpkgs.nixlore.dev>
In-Reply-To: <433722.rc2285489827@nixpkgs.nixlore.dev>
References: <433722@nixpkgs.nixlore.dev> <433722.rc2285489827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433722#discussion_r2285672584
X-GitHub-Login: ulysses4ever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -791,11 +791,17 @@ builtins.intersectAttrs super {
> [...]
> +    overrideCabal (drv: {
> +      preCheck = ''
> +        export PATH=$PWD/dist/build/fixpoint:$PATH
> +      ''
> +      + (drv.preCheck or "");
> +    }) super.liquid-fixpoint
> +  );
> +  liquidhaskell = dontCheck super.liquidhaskell;

I added the summary of the issue and re-distributed comments.
