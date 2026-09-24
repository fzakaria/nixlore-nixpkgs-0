From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{22,23,git}.compiler-rt: fix no-libc build on aarch64-linux
Date: Thu, 24 Sep 2026 08:14:07 +0000
Message-ID: <566346.rc4091361921@nixpkgs.nixlore.dev>
In-Reply-To: <566346.patch.8c59070cfe9e@nixpkgs.nixlore.dev>
References: <566346@nixpkgs.nixlore.dev> <566346.patch.8c59070cfe9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566346#discussion_r4091361921
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -247,6 +247,17 @@ stdenv.mkDerivation (finalAttrs: {
>          substituteInPlace lib/builtins/int_util.c \
>            --replace-fail "#include <stdlib.h>" ""
>        ''
> +      +
> +        lib.optionalString (stdenv.hostPlatform.isAarch64 && lib.versionAtLeast release_version "22")

PR says:
> Only compiler-rt-no-libc and what is built on top of it change

... but this doesn't have a condition for compiler-rt-no-libc; is there an opportunity to confine the drv change so that compiler-rt-libc stays unmodified?
