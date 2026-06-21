From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal-install: patch for compatibility with semaphore-compat-2.0.0
Date: Sun, 21 Jun 2026 00:32:49 +0000
Message-ID: <531658.rc3447709062@nixpkgs.nixlore.dev>
In-Reply-To: <531658.rc3409813480@nixpkgs.nixlore.dev>
References: <531658@nixpkgs.nixlore.dev> <531658.rc3409813480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531658#discussion_r3447709062
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -88,11 +88,28 @@ with haskellLib;
> [...]
>      (
>        let
> +        haveSemaphoreCompat200 =
> +          # ATTN: we assume that semaphore-compat isn't changed in cabalInstallOverlay!
> +          lib.versionAtLeast (self.semaphore-compat.version or "0") "2.0.0"
> +          || (
> +            lib.versionAtLeast self.ghc.version "9.12.4.20260606" # 9.12.5-rc1
> +            && lib.versionOlder self.ghc.version "9.14"

Speculative overrides do usually not quite pan out, so I'd say we just re-evaluate when this stuff happens (given that it's a hard failure in those cases anyways).
