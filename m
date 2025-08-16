From: "ulysses4ever" <ulysses4ever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{liquidhaskell, liquidhaskell-boot, liquid-fixpoint, smtlib-backends-process, smtlib-backends-tests}: unbreak
Date: Sat, 16 Aug 2025 11:07:40 +0000
Message-ID: <433722.rc2280381848@nixpkgs.nixlore.dev>
In-Reply-To: <433722.rc2279756197@nixpkgs.nixlore.dev>
References: <433722@nixpkgs.nixlore.dev> <433722.rc2279756197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433722#discussion_r2280381848
X-GitHub-Login: ulysses4ever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3196,6 +3196,25 @@ with haskellLib;
>        }
>        + "/libssh2";
>    } super.libssh2;
> +
> +  # 2025-8-13: Too strict bound on tasty <1.15; relaxed on Hackage as of today
> +  smtlib-backends-tests = doJailbreak super.smtlib-backends-tests;

Sorry, I forgot that I ended up fixing only liquid-fixpoint (and its dependencies). This is a compiler-agnostic part of liquidhaskell. I plan to work on the actual liquidhaskell package in the near future. That one is attached to a version of GHC.
