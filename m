From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc914.Cabal_3_14_2_0: jailbreak
Date: Tue, 01 Sep 2026 08:54:50 +0000
Message-ID: <558615.rc3902463170@nixpkgs.nixlore.dev>
In-Reply-To: <558615.patch.a4390c31f5f3@nixpkgs.nixlore.dev>
References: <558615@nixpkgs.nixlore.dev> <558615.patch.a4390c31f5f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558615#discussion_r3902463170
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
> @@ -96,6 +96,25 @@ with haskellLib;
>    primitive = doJailbreak (dontCheck super.primitive); # base <4.22 and a lot of dependencies on packages not yet working.
>    splitmix = doJailbreak super.splitmix; # base <4.22
> 
> +  Cabal_3_14_2_0 =
> +    overrideCabal
> +      (drv: {
> +        # avoid the GHC profiling compiler panic: GHC.StgToCmm.Env: variable not found
> +        enableLibraryProfiling = false;

Given that this will hopefully be fixed in 9.14.2, I don't think it's worth it working around this.
