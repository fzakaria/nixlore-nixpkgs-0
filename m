From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cuda-modules: surface capability-category helpers into _cuda.db and _cuda.lib
Date: Tue, 27 Oct 2026 03:40:34 +0000
Message-ID: <532065.rc4384859728@nixpkgs.nixlore.dev>
In-Reply-To: <532065.patch.ef84f974a5d7@nixpkgs.nixlore.dev>
References: <532065@nixpkgs.nixlore.dev> <532065.patch.ef84f974a5d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532065#discussion_r4384859728
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/default.nix b/pkgs/development/cuda-modules/_cuda/db/default.nix
> @@ -62,4 +62,61 @@ bootstrapData
> [...]
> +
> +    ```
> +    cudaArchNameToJetsonCapabilities :: AttrSet NonEmptyStr (NonEmptyListOf CudaCapability)
> +    ```
> +  */
> +  cudaArchNameToJetsonCapabilities = lib.groupBy (
> +    cudaCapability: db.cudaCapabilityToInfo.${cudaCapability}.archName
> +  ) db.jetsonCudaCapabilities;

[nit] unused. YAGNI
