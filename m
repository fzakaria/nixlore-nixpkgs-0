From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {cudaPackages.nccl, onnxruntime}: remove reference to nvcc in binary
Date: Mon, 03 Nov 2025 21:39:05 +0000
Message-ID: <457803.rc2487925374@nixpkgs.nixlore.dev>
In-Reply-To: <457803.patch.4a807ebfd7f4@nixpkgs.nixlore.dev>
References: <457803@nixpkgs.nixlore.dev> <457803.patch.4a807ebfd7f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457803#discussion_r2487925374
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/nccl.nix b/pkgs/development/cuda-modules/packages/nccl.nix
> @@ -114,10 +116,17 @@ backendStdenv.mkDerivation (finalAttrs: {
> [...]
>    enableParallelBuilding = true;
>  
> -  postFixup = ''
> -    _overrideFirst outputStatic "static" "lib" "out"
> -    moveToOutput lib/libnccl_static.a "''${!outputStatic:?}"
> -  '';
> +  postFixup =
> +    # Since CUDA 12.8, the cuda_nvcc path leaks in the libnccl.so's `.nv_fatbin` section:

Let's link https://github.com/NixOS/nixpkgs/pull/457424?notifications_query=is%3Aunread#issuecomment-3477820902 and the commit id?
