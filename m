From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Tue, 25 Nov 2025 19:35:23 +0000
Message-ID: <459416.rc2561175442@nixpkgs.nixlore.dev>
In-Reply-To: <459416.rc2557856979@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.rc2557856979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2561175442
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/buildRedist/buildRedistHook.bash b/pkgs/development/cuda-modules/buildRedist/buildRedistHook.bash
> @@ -119,27 +125,88 @@ checkCudaFhsRefs() {
> [...]
> +      hasStubs=1
> +    fi
> +
> +    # The dependency should be recorded in both propagated-native-build-inputs and propagated-build-inputs, so the
> +    # hook is propagated regardless of which dependency array includes the output providing stubs.
> +    hasRemoveStubsFromRunpathHook=0
> +    if
> +      grep --silent --no-messages removeStubsFromRunpathHook "${!outputName:?}/nix-support/propagated-native-build-inputs" &&

Done in 6d9255a8f266f01da399bc75ff79ed55f95834af
