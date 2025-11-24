From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Mon, 24 Nov 2025 05:11:33 +0000
Message-ID: <459416.rc2554659887@nixpkgs.nixlore.dev>
In-Reply-To: <459416.patch.413abbfe75a7@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.patch.413abbfe75a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2554659887
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/buildRedist/default.nix b/pkgs/development/cuda-modules/buildRedist/default.nix
> @@ -332,6 +341,44 @@ extendMkDerivation {
> [...]
> +        #
> +        #   Likewise, if `cuda_cudart` was in `buildInputs`, our hook should have been sourced from
> +        #   propagated-build-build-deps:
> +        #
> +        #   cuda12.8-cuda-samples> source: sourcing removeStubsFromRunpathHook.bash (hostOffset=-1) (targetOffset=-1)
> +        #
> +        #   This ensures that our hook is always running on the build platform and that the patchelf used is able to
> +        #   execute on the build platform -- we cannot trust that useres will always put packages in the correct

Need to spellcheck this (`useres`) when my brain is back.
