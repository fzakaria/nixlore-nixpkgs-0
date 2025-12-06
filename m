From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Sat, 06 Dec 2025 16:14:27 +0000
Message-ID: <445672.rc2595084661@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2581456706@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2581456706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2595084661
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -342,7 +342,7 @@ let
>        "*.*.ghc.c.opts += -optc-std=gnu99"
>      ]
>      # Inform GHC that we can't load dynamic libraries which forces iserv-proxy to load static libraries.
> -    ++ lib.optionals targetPlatform.isStatic [
> +    ++ lib.optionals (targetPlatform.isAndroid || targetPlatform.isStatic) [

> IIRC it made TH work for `pkgsCross.aarch64-android-prebuilt.pkgsStatic` but that config is a strange creature, as stated in the PR description.

Yeah these things (pkgsCross + pkgsStatic) don't compose, so that is not a relevant result. See https://github.com/NixOS/nixpkgs/pull/380342 and related PRs.

> That happens with any android build that requires the dynamic linker, unless you run it on an android system

Right, so this means that iserv-proxy TH will only ever work this way, if we're building with `isStatic = true`. Which in turn means, that we don't need the `isAndroid` condition here anymore, because we already condition on `isStatic`.
