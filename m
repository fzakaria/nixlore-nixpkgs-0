From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: respect cudaCapabilities
Date: Sun, 28 Jun 2026 17:16:34 +0000
Message-ID: <535873.rc3488253200@nixpkgs.nixlore.dev>
In-Reply-To: <535873.rc3487032059@nixpkgs.nixlore.dev>
References: <535873@nixpkgs.nixlore.dev> <535873.rc3487032059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535873#discussion_r3488253200
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -203,6 +204,7 @@ stdenv'.mkDerivation (finalAttrs: {
>    ++ lib.optionals cudaSupport [
>      (lib.cmakeFeature "OPTIX_ROOT_DIR" "${optix}")
>      (lib.cmakeBool "WITH_CYCLES_CUDA_BINARIES" true)
> +    (lib.cmakeFeature "CYCLES_CUDA_BINARIES_ARCH" (lib.concatStringsSep ";" cudaArches))

However attempting to compile with this fails build with:

> nvcc fatal   : Unsupported gpu architecture '75'
