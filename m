From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: more pkgsCross.ucrt64 fixes
Date: Mon, 06 Oct 2025 02:33:00 +0000
Message-ID: <449004.rc2404821701@nixpkgs.nixlore.dev>
In-Reply-To: <449004.patch.b4de5e37147e@nixpkgs.nixlore.dev>
References: <449004@nixpkgs.nixlore.dev> <449004.patch.b4de5e37147e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449004#discussion_r2404821701
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -355,7 +355,9 @@ let
>      # documentation) makes the GHC RTS able to load static libraries, which may
>      # be needed for TemplateHaskell. This solution was described in
>      # https://www.tweag.io/blog/2020-09-30-bazel-static-haskell
> -    lib.optionals enableRelocatedStaticLibs [
> +    #
> +    # Note `-fexternal-dynamic-refs` causes `undefined reference` errors when building GHC cross compiler for windows
> +    lib.optionals (enableRelocatedStaticLibs && !targetPlatform.isWindows) [

Taken from https://github.com/input-output-hk/haskell.nix/commit/16361e60723028f2e9c9839521ccab3f95f4a9cb#diff-46e7446cb5d647c0a0019e76d3a22acc891d1137e19ac7cd88c41fac6c6e39a5R316

I'm not sure what the x86_64 part there is about, should I cargo-cult?
