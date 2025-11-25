From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Tue, 25 Nov 2025 19:36:14 +0000
Message-ID: <459416.rc2561177449@nixpkgs.nixlore.dev>
In-Reply-To: <459416.rc2557867962@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.rc2557867962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2561177449
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/buildRedist/default.nix b/pkgs/development/cuda-modules/buildRedist/default.nix
> @@ -332,6 +341,44 @@ extendMkDerivation {
> [...]
> +        #
> +        #   cuda12.8-cuda-samples> source: sourcing removeStubsFromRunpathHook.bash (hostOffset=-1) (targetOffset=0)
> +        #
> +        #   This ensures that our hook is always running on the build platform and that the patchelf used is able to
> +        #   execute on the build platform -- we cannot trust that users will always put packages in the correct
> +        #   dependency arrays.
> +        #
> +        + optionalString finalAttrs.includeRemoveStubsFromRunpathHook ''

`buildRedist`, not the resulting package. Changes to the hook now cause packages which don't have stubs to be rebuilt because `buildRedist` depends on the hook unconditionally.
Regardless, done in 6d9255a8f266f01da399bc75ff79ed55f95834af.
