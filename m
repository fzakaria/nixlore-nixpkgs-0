From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: use available bootstrap binaries on aarch64-musl
Date: Mon, 13 Oct 2025 17:48:21 +0000
Message-ID: <451420.rc2426972318@nixpkgs.nixlore.dev>
In-Reply-To: <451420.rc2424769373@nixpkgs.nixlore.dev>
References: <451420@nixpkgs.nixlore.dev> <451420.rc2424769373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451420#discussion_r2426972318
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -123,7 +123,9 @@ in
>        ghc98 = compiler.ghc984;
>        ghc9101 = callPackage ../development/compilers/ghc/9.10.1.nix {
>          bootPkgs =
> -          if stdenv.buildPlatform.isDarwin then
> +          if stdenv.buildPlatform.isAarch64 && stdenv.buildPlatform.isMusl then
> +            bb.packages.ghc984Binary
> +          else if stdenv.buildPlatform.isDarwin then

The other PR is merged into staging. If you're OK with waiting for that, that should be enough. If you'd rather want to fix this on master in the meantime as well, we can do this PR as well.
