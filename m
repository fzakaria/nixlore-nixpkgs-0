From: "insipx" <insipx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: add iOS and iOS simulator cross-compilation
Date: Thu, 08 Oct 2026 20:41:47 +0000
Message-ID: <512100.rc4223922063@nixpkgs.nixlore.dev>
In-Reply-To: <512100.patch.6d4a6d8ed44a@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev> <512100.patch.6d4a6d8ed44a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100#discussion_r4223922063
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -129,9 +145,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    lib.optionals (!stdenv.hostPlatform.useLLVM) [
> -      python3 # FIXME: infinite recursion for pkgsLLVM
> -    ]
> +    lib.optionals
> +      (
> +        !stdenv.hostPlatform.useLLVM
> +        # avoid llvm when cross compiling from darwin
> +        && !(stdenv.hostPlatform.isDarwin && stdenv.buildPlatform != stdenv.hostPlatform)

I needed to add this to avoid the recursion
