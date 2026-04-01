From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.libnvshmem: make the build customizable
Date: Wed, 01 Apr 2026 22:27:31 +0000
Message-ID: <504961.rc3024970562@nixpkgs.nixlore.dev>
In-Reply-To: <504961.rc3024822235@nixpkgs.nixlore.dev>
References: <504961@nixpkgs.nixlore.dev> <504961.rc3024822235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504961#discussion_r3024970562
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/libnvshmem.nix b/pkgs/development/cuda-modules/packages/libnvshmem.nix
> @@ -113,49 +134,51 @@ backendStdenv.mkDerivation (finalAttrs: {
> [...]
> +      # NOTE: unsupported because it requires Clang
> +      (cmakeBool "NVSHMEM_BUILD_BITCODE_LIBRARY" false)
> +    ]
>  
> -    (cmakeBool "NVSHMEM_LIBFABRIC_SUPPORT" true)
> -    (cmakeFeature "LIBFABRIC_HOME" (getDev libfabric).outPath)
> +    [ (cmakeBool "NVSHMEM_USE_NCCL" withNccl) ]
> +    (optional withNccl (cmakeFeature "NCCL_HOME" (getDev nccl).outPath))

> The `.outPath` here is a tautology

I've seen some derivations in `cudaPackages` using it, so I thought I would use it too. It avoids having to use `toString`.
