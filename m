From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{liquidhaskell, liquidhaskell-boot, liquid-fixpoint, smtlib-backends-process, smtlib-backends-tests}: unbreak
Date: Tue, 19 Aug 2025 16:02:41 +0000
Message-ID: <433722.rc2285710453@nixpkgs.nixlore.dev>
In-Reply-To: <433722.rc2285682984@nixpkgs.nixlore.dev>
References: <433722@nixpkgs.nixlore.dev> <433722.rc2285682984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433722#discussion_r2285710453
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

Ah, I see what you mean. In that case the `dontCheck` stuff is *temporary* until upstream fixes it, so I'd argue it belongs in `configuration-common.nix`, while the `preCheck` stuff is here to stay and is good in `configuration-nix.nix`.
