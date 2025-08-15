From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{liquidhaskell, liquidhaskell-boot, liquid-fixpoint, smtlib-backends-process, smtlib-backends-tests}: unbreak
Date: Fri, 15 Aug 2025 20:34:59 +0000
Message-ID: <433722.rc2279840656@nixpkgs.nixlore.dev>
In-Reply-To: <433722.rc2279756197@nixpkgs.nixlore.dev>
References: <433722@nixpkgs.nixlore.dev> <433722.rc2279756197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433722#discussion_r2279840656
X-GitHub-Login: wolfgangwalther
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

Well, since this merges into `haskell-updates`, you'll ultimately want the `haskell-updates` branch with this change to be merged. Since we're in the middle of updating to stackage 24 with GHC 9.10, the current iteration on that branch takes longer than usual. And that might result in another hackage bump *before merge*.

So, as long as this goes in before we merge `haskell-updates` it shouldn't make a difference for you?
