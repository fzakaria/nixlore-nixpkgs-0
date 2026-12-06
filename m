From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: Add the ability to cross-compile a stage3 bindist
Date: Sun, 06 Dec 2026 18:28:05 +0000
Message-ID: <597366.rc4818150334@nixpkgs.nixlore.dev>
In-Reply-To: <597366.patch.890eabfe0ffc@nixpkgs.nixlore.dev>
References: <597366@nixpkgs.nixlore.dev> <597366.patch.890eabfe0ffc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597366#discussion_r4818150334
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -389,6 +393,10 @@ assert stdenv.buildPlatform == stdenv.hostPlatform || stdenv.hostPlatform == std
>  assert lib.assertMsg (stdenv.buildPlatform.canExecute stdenv.hostPlatform)
>    "GHC >= 9.6 can't be cross-compiled. If you meant to build a GHC cross-compiler, use `buildPackages`.";
>  
> +assert
> +  enableStage3
> +  -> lib.versionAtLeast version "10.1.20261114" && stdenv.hostPlatform != stdenv.targetPlatform;
> +

Doesn't this essentially mean that the above assert ("can't be cross-compiled") is now wrong? Shouldn't we rather try to hook this up in a way that allows us to build this stage3 via something like `pkgsCross.xxx.haskell.compiler.ghcHEAD` or so?
