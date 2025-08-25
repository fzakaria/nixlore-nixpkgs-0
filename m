From: "ulysses4ever" <ulysses4ever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{liquidhaskell, liquidhaskell-boot, liquid-fixpoint, smtlib-backends-process, smtlib-backends-tests}: unbreak
Date: Mon, 25 Aug 2025 00:54:59 +0000
Message-ID: <433722.rc2296887221@nixpkgs.nixlore.dev>
In-Reply-To: <433722.rc2279756197@nixpkgs.nixlore.dev>
References: <433722@nixpkgs.nixlore.dev> <433722.rc2279756197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433722#discussion_r2296887221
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

@wolfgangwalther it works without the jailbreaks now, here's the commit I tried: https://github.com/ulysses4ever/nixpkgs/commit/67dba26a99fc67a33ac51feb9850cefdbb04e112 should I submit a PR?
