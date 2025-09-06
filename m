From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sat, 06 Sep 2025 10:13:30 +0000
Message-ID: <440273.rc2326796346@nixpkgs.nixlore.dev>
In-Reply-To: <440273.patch.2dac87bbdecf@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.patch.2dac87bbdecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2326796346
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -41,10 +41,7 @@ let
>    # TODO: Make this account for GCC having libstdcxx, which will help
>    # use clean up the `cmakeFlags` rats nest below.
>    haveLibcxx = stdenv.cc.libcxx != null;
> -  isDarwinStatic =
> -    stdenv.hostPlatform.isDarwin
> -    && stdenv.hostPlatform.isStatic
> -    && lib.versionAtLeast release_version "16";
> +  isDarwinStatic = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic;

Maybe we should just inline this now?
