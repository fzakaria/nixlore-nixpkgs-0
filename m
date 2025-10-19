From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unified-memory-framework: init at 1.0.3
Date: Sun, 19 Oct 2025 21:56:33 +0000
Message-ID: <447643.rc2443512088@nixpkgs.nixlore.dev>
In-Reply-To: <447643.rc2443462200@nixpkgs.nixlore.dev>
References: <447643@nixpkgs.nixlore.dev> <447643.rc2443462200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447643#discussion_r2443512088
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unified-memory-framework/package.nix b/pkgs/by-name/un/unified-memory-framework/package.nix
> @@ -0,0 +1,165 @@
> [...]
> +  pkg-config,
> +  cudaPackages,
> +  useJemalloc ? true,
> +  config,
> +  cudaSupport ? config.cudaSupport,
> +  # TODO: Should a flag like config.levelZeroSupport be introduced, use that
> +  #       This flag is a bit of a bike-shedding name right now
> +  levelZeroSupport ? false,

We could always compile it in, yes. The reason I didn't is because it's only used if you're on Intel GPU and pulls in a dependency, so I crudely mirrored the existing `cudaSupport`/`rocmSupport` flags.

Given that level-zero is a relatively small dependency (assuming you don't have to build from source, `intel-compute-runtime` takes ages...), I'd be happy to make it non-conditional if you think that's best

That said, this package is a dependency of Intel's compiler (which I'll PR soon), which will be used for building Intel GPU specific programs, so we should probably find a flag at some point soon anyways, to mirror the ones for CUDA/ROCm.
