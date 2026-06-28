From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cuda-modules: surface capability-category helpers into _cuda.db and _cuda.lib
Date: Sun, 28 Jun 2026 02:01:36 +0000
Message-ID: <532065.rc3487176200@nixpkgs.nixlore.dev>
In-Reply-To: <532065.patch.ef84f974a5d7@nixpkgs.nixlore.dev>
References: <532065@nixpkgs.nixlore.dev> <532065.patch.ef84f974a5d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532065#discussion_r3487176200
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
> @@ -1,4 +1,11 @@
>  { _cuda, lib }:
> +let
> +  jetsonSubset =
> +    cudaCapabilities: lib.intersectLists _cuda.db.jetsonCudaCapabilities cudaCapabilities;
> +  jetsonArchSubset =
> +    archName: cudaCapabilities:
> +    lib.intersectLists (_cuda.db.cudaArchNameToJetsonCapabilities.${archName} or [ ]) cudaCapabilities;
> +in

Inline and indirect through `_cuda.lib` so overrides/extensions function as expected.
