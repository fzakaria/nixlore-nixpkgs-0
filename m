From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-graphics-compiler: 2.40.13 -> 2.41.15, intel-compute-runtime: 26.31.39395.13 -> 26.35.39758.17
Date: Sun, 25 Oct 2026 03:46:01 +0000
Message-ID: <575234.rc4369551241@nixpkgs.nixlore.dev>
In-Reply-To: <575234.rc4368055113@nixpkgs.nixlore.dev>
References: <575234@nixpkgs.nixlore.dev> <575234.rc4368055113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575234#discussion_r4369551241
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-graphics-compiler/package.nix b/pkgs/by-name/in/intel-graphics-compiler/package.nix
> @@ -15,11 +15,11 @@
> [...]
>  let
> -  llvmVersion = "17.0.6";
> +  llvmVersion = "22.1.8";
>  in
>  stdenv.mkDerivation rec {
>    pname = "intel-graphics-compiler";
> -  version = "2.40.13";
> +  version = "2.41.15";

I agree we should use the latest Release, v2.41.5, but that tag contains a bug. DEFAULT_IGC_LLVM_VERSION is still 17.0.6, so a source build selects the LLVM 17 patches. v2.41.6 fixes that.

https://github.com/intel/intel-graphics-compiler/compare/v2.41.5...v2.41.6

To handle this we either use v2.41.6 or add -DIGC_OPTION__LLVM_PREFERRED_VERSION=${llvmVersion} to cmakeFlags.

On v2.41.5 with LLVM 22.1.8 sources, configure without the flag tries to apply the LLVM 17 patches and fails. With the additional flag it applies the LLVM 22 patches and configure succeeds.

With IGC at v2.41.5, compute-runtime should move to Release 26.35.39758.10 too.

build_ubuntu.md is unchanged on v2.41.5, v2.41.6 and v2.41.15 and still documents LLVM 17.0.6 and ocl-open-170. IMO we should follow the v2.41.5 Release notes, which list LLVM 22.1.8.
