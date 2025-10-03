From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 18:07:02 +0000
Message-ID: <437723.rc2402872135@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.1b88b73416fc@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.1b88b73416fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2402872135
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cuda_cudart.nix b/pkgs/development/cuda-modules/packages/cuda_cudart.nix
> @@ -0,0 +1,99 @@
> [...]
> +    ++ lib.optionals (cudaAtLeast "13.0") [ (lib.getOutput "include" cuda_crt) ]
> +    # Add the dependency on CCCL's include directory.
> +    # - nv/target
> +    # TODO(@connorbaker): Check that the dependency offset for this is correct.
> +    ++ [ (lib.getOutput "include" cuda_cccl) ]
> +    ++
> +      lib.optionals
> +        (backendStdenv.hasJetsonCudaCapability && cuda_compat != null && cuda_compat.meta.available)

Is it not enough to just check for non-null and available?
