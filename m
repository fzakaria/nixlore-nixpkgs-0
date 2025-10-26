From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unified-memory-framework: init at 1.0.3
Date: Sun, 26 Oct 2025 21:28:50 +0000
Message-ID: <447643.rc2464119017@nixpkgs.nixlore.dev>
In-Reply-To: <447643.rc2443462200@nixpkgs.nixlore.dev>
References: <447643@nixpkgs.nixlore.dev> <447643.rc2443462200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447643#discussion_r2464119017
X-GitHub-Login: SuperSandro2000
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

> Given that level-zero is a relatively small dependency (assuming you don't have to build from source, `intel-compute-runtime` takes ages...), I'd be happy to make it non-conditional if you think that's best

level-zero is a zero dependency library and intel-compute-runtime is another consumer implementing opencl.

A flag for the intel compiler, I don't think we need one for level-zero as it is only 6 MB big.
