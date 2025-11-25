From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Tue, 25 Nov 2025 01:31:45 +0000
Message-ID: <459416.rc2558235110@nixpkgs.nixlore.dev>
In-Reply-To: <459416.rc2557869972@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.rc2557869972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2558235110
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

Better safe than sorry -- this is how `stdenv.mkDerivation` handles it, so I'd prefer to do it the same way.
