From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal-install: patch for compatibility with semaphore-compat-2.0.0
Date: Sun, 14 Jun 2026 15:50:51 +0000
Message-ID: <531658.rc3409813480@nixpkgs.nixlore.dev>
In-Reply-To: <531658.patch.f394a62a653f@nixpkgs.nixlore.dev>
References: <531658@nixpkgs.nixlore.dev> <531658.patch.f394a62a653f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531658#discussion_r3409813480
X-GitHub-Login: MangoIV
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

we'll also need this for 9.10.4 and 9.14.2, but maybe those will come after cabal-install 3.18.
