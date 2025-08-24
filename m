From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{liquidhaskell, liquidhaskell-boot, liquid-fixpoint, smtlib-backends-process, smtlib-backends-tests}: unbreak
Date: Sun, 24 Aug 2025 16:16:17 +0000
Message-ID: <433722.rc2296723539@nixpkgs.nixlore.dev>
In-Reply-To: <433722.rc2279756197@nixpkgs.nixlore.dev>
References: <433722@nixpkgs.nixlore.dev> <433722.rc2279756197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433722#discussion_r2296723539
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

> Depending on when we do another hackage bump, we might not need the two jailbreaks.

The jailbreaks in here mentioned that they'd already been on hackage. After the bump in #433139, I think these are not needed anymore now. @ulysses4ever can you have a look?
