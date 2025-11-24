From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Mon, 24 Nov 2025 05:10:57 +0000
Message-ID: <459416.rc2554659295@nixpkgs.nixlore.dev>
In-Reply-To: <459416.rc2554074124@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.rc2554074124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2554659295
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/buildRedist/default.nix b/pkgs/development/cuda-modules/buildRedist/default.nix
> @@ -325,6 +333,37 @@ extendMkDerivation {
> [...]
> +        #
> +        #   We must add the hook to both the propagated-host-host-deps and propagated-build-build-deps to ensure the
> +        #   the hook is used regardless of whether the CUDA dependency is in nativeBuildInputs or buildInputs,
> +        #   respectively. We use the same selection logic with `__spliced` that `make-derivation.nix` uses for
> +        #   `stdenv`.
> +        #
> +        #   As an example, if `cuda_cudart` (which has stubs) was in `nativeBuildInputs`, our hook should have been
> +        #   sourced from propagated-host-host-deps:

I did a full matrix of the propagated output file I wrote to and the different dependency arrays I could put the resulting output in; I'll post the results here when I get a chance.
IIRC the reason I chose `propagated-build-build-deps` and `propagated-host-host-deps` was because it was the only reliable way I could get the hook to run on the build platform. I recall something wonky happening when trying to get the hook to run as if it were included in `nativeBuildInputs` -- I think the only way to make that happen was to install it as `nix-support/setup-hook`.
