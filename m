From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{liquidhaskell, liquidhaskell-boot, liquid-fixpoint, smtlib-backends-process, smtlib-backends-tests}: unbreak
Date: Wed, 20 Aug 2025 11:22:08 +0000
Message-ID: <433722.rc2287852281@nixpkgs.nixlore.dev>
In-Reply-To: <433722.patch.c36dbedd95db@nixpkgs.nixlore.dev>
References: <433722@nixpkgs.nixlore.dev> <433722.patch.c36dbedd95db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433722#discussion_r2287852281
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3196,6 +3196,41 @@ with haskellLib;
> [...]
> +
> +  # 2025-8-13: Too strict bound on tasty <1.15; relaxed on Hackage as of today
> +  smtlib-backends-tests = doJailbreak super.smtlib-backends-tests;
> +
> +  # 2025-8-13: the test suite depends on Z3 being available at run time
> +  smtlib-backends-process = overrideCabal (drv: {
> +    testSystemDepends = (drv.testSystemDepends or [ ]) ++ [ pkgs.z3 ];
> +  }) super.smtlib-backends-process;

The overrides for testSystemDepends/libraryToolDepends technically belong in configuration-nix.nix (concerns three overrides)
