From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5.out: remove reference to gcc wrapper
Date: Mon, 07 Dec 2026 08:48:45 +0000
Message-ID: <598639.rc4822843671@nixpkgs.nixlore.dev>
In-Reply-To: <598639.rc4822813482@nixpkgs.nixlore.dev>
References: <598639@nixpkgs.nixlore.dev> <598639.rc4822813482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598639#discussion_r4822843671
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hdf5/package.nix b/pkgs/by-name/hd/hdf5/package.nix
> @@ -194,12 +196,23 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "HDF5_ENABLE_NONSTANDARD_FEATURE_FLOAT16" (
>        with stdenv.hostPlatform; !(isDarwin && isx86_64)
>      ))
> +
> +    (lib.cmakeFeature "HDF5_H5CC_CXX_COMPILER" "c++")
> +    (lib.cmakeFeature "HDF5_H5CC_C_COMPILER" "cc")

Maybe we should file an upstream issue that will tell it to use the values of these cmake arguments in the `.settings` file etc. This way we'd need only to maintain these `cmakeFlags`.
