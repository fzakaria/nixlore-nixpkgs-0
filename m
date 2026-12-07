From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5.out: remove reference to gcc wrapper
Date: Mon, 07 Dec 2026 21:32:20 +0000
Message-ID: <598639.rc4832342984@nixpkgs.nixlore.dev>
In-Reply-To: <598639.rc4822813482@nixpkgs.nixlore.dev>
References: <598639@nixpkgs.nixlore.dev> <598639.rc4822813482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598639#discussion_r4832342984
X-GitHub-Login: markuskowa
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

Shouldn't we prefer the default compiler to be the same that `hdf5` was compiled with? What is the 
motivation for using a generic compiler here per default? 

Edit: is it the absolute path to the compiler that breaks the openvino build? If so, wouldn't be setting`HDF_CC=cc` and `HDF_CXX=c++` in the openvino build less invasive?
