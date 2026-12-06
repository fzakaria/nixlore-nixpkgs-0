From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: Add the ability to cross-compile a stage3 bindist
Date: Sun, 06 Dec 2026 18:46:36 +0000
Message-ID: <597366.rc4818235974@nixpkgs.nixlore.dev>
In-Reply-To: <597366.rc4818150334@nixpkgs.nixlore.dev>
References: <597366@nixpkgs.nixlore.dev> <597366.rc4818150334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597366#discussion_r4818235974
X-GitHub-Login: smaeul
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

I've tried patching out the `configure.ac` check, which is when I got hung up at the end of stage1, because in my case `stdenv.buildPlatform.canExecute stdenv.hostPlatform` was false. It might be possible to build with `buildPlatform != hostPlatform == targetPlatform` on a system where that assertion passes. In that case, it would be faster to do that instead of building all the way to stage3, but then there would be two totally different ways of cross-compiling GHC.
