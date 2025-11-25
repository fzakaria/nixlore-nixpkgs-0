From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Tue, 25 Nov 2025 19:37:07 +0000
Message-ID: <459416.rc2561179547@nixpkgs.nixlore.dev>
In-Reply-To: <459416.rc2557869972@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.rc2557869972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2561179547
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/buildRedist/default.nix b/pkgs/development/cuda-modules/buildRedist/default.nix
> @@ -332,6 +341,44 @@ extendMkDerivation {
> [...]
> +        #
> +        + optionalString finalAttrs.includeRemoveStubsFromRunpathHook ''
> +          nixLog "installing stub removal runpath hook"
> +          mkdir -p "''${!outputStubs:?}/nix-support"
> +          printWords >>"''${!outputStubs:?}/nix-support/propagated-native-build-inputs" \
> +            "${getDev removeStubsFromRunpathHook.__spliced.buildHost or removeStubsFromRunpathHook}"
> +          printWords >>"''${!outputStubs:?}/nix-support/propagated-build-inputs" \
> +            "${getDev removeStubsFromRunpathHook.__spliced.hostTarget or removeStubsFromRunpathHook}"

Fair enough (though `getRunpathEntries` does have a dependency on `patchelf`); done in 6d9255a8f266f01da399bc75ff79ed55f95834af.
