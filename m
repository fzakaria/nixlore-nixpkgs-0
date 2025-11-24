From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Mon, 24 Nov 2025 22:10:32 +0000
Message-ID: <459416.rc2557869972@nixpkgs.nixlore.dev>
In-Reply-To: <459416.patch.413abbfe75a7@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.patch.413abbfe75a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2557869972
X-GitHub-Login: SomeoneSerge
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

`propagated-build-inputs` only and can drop the spliced bit for the hook not bringing in any platform-specific deps
