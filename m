From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transformer-engine: 2.18 -> 2.19.0
Date: Thu, 17 Sep 2026 14:26:14 +0000
Message-ID: <563156.rc4037986245@nixpkgs.nixlore.dev>
In-Reply-To: <563156.rc4021015099@nixpkgs.nixlore.dev>
References: <563156@nixpkgs.nixlore.dev> <563156.rc4021015099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563156#discussion_r4037986245
X-GitHub-Login: GaetanLepage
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

Ideally yes, but that's out of scope for this PR. I'll add it to my list though.
