From: "ulysses4ever" <ulysses4ever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{liquidhaskell, liquidhaskell-boot, liquid-fixpoint, smtlib-backends-process, smtlib-backends-tests}: unbreak
Date: Tue, 19 Aug 2025 15:59:03 +0000
Message-ID: <433722.rc2285701912@nixpkgs.nixlore.dev>
In-Reply-To: <433722.rc2285682984@nixpkgs.nixlore.dev>
References: <433722@nixpkgs.nixlore.dev> <433722.rc2285682984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433722#discussion_r2285701912
X-GitHub-Login: ulysses4ever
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

ah, good point. Well, one could argue that in the glorious future, when https://github.com/ucsd-progsys/liquid-fixpoint/issues/760 is solved, it will be only the matter of removing `dontCheck` to enable tests. Whereas if I remove the preCheck someone in that future will have to figure out the exact preCheck incantation. For this reason, I'd prefer to leave preCheck here. But I can see how it may look confusing. So, if you're certain that it'd be better to remove preCheck, I can do that.
