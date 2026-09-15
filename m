From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transformer-engine: 2.18 -> 2.19.0
Date: Tue, 15 Sep 2026 23:10:31 +0000
Message-ID: <563156.rc4021015099@nixpkgs.nixlore.dev>
In-Reply-To: <563156.patch.13535fa1a35f@nixpkgs.nixlore.dev>
References: <563156@nixpkgs.nixlore.dev> <563156.patch.13535fa1a35f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563156#discussion_r4021015099
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/transformer-engine/default.nix b/pkgs/development/python-modules/transformer-engine/default.nix
> @@ -169,6 +166,9 @@ buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {
>      CUDA_HOME = optionalString withNcclEp (getBin cudaPackages.cuda_nvcc).outPath;
>      CUDA_INC = optionalString withNcclEp "${getInclude cudaPackages.cuda_cudart}/include";
>      CUDA_LIB = optionalString withNcclEp "${getLib cudaPackages.cuda_cudart}/lib";
> +    # `libnccl_ep.so` is linked with `-lcuda`, which is only provided by the GPU driver at run
> +    # time. Link against the cudart stub instead.
> +    LDFLAGS = optionalString withNcclEp "-L${getLib cudaPackages.cuda_cudart}/lib/stubs";

We should probably generate these variables with pkg-config?

```
❯ cat result/share/pkgconfig/cuda-12.9.pc

libdir=/nix/store/xax85s2ng8zfdq09jy3zfkp14yj86kiz-cuda12.9-cuda_cudart-12.9.79/lib/stubs
includedir=/nix/store/xax85s2ng8zfdq09jy3zfkp14yj86kiz-cuda12.9-cuda_cudart-12.9.79/include

Name: cuda
Description: CUDA Driver Library
Version: 12.9
Libs:  -L${libdir} -lcuda -Wl,-rpath,/run/opengl-driver/lib
Cflags: -I${includedir}
```
