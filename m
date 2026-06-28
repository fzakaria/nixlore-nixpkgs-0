From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cuda-modules: surface capability-category helpers into _cuda.db and _cuda.lib
Date: Sun, 28 Jun 2026 02:07:26 +0000
Message-ID: <532065.rc3487189452@nixpkgs.nixlore.dev>
In-Reply-To: <532065.patch.ef84f974a5d7@nixpkgs.nixlore.dev>
References: <532065@nixpkgs.nixlore.dev> <532065.patch.ef84f974a5d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532065#discussion_r3487189452
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
> @@ -102,6 +109,159 @@
> [...]
> +
> +    # Inputs
> +
> +    `cudaCapabilities`
> +
> +    : The list of CUDA capabilities to check
> +  */
> +  _cudaCapabilitiesAreArchitectureSpecific =

Name needs work -- does not reflect the fact that the function is the join (any satisfies), not the meet (all satisfy), which is implied from `Are` in the function name. This holds for all the other functions introduced here.
