From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Sun, 30 Nov 2025 14:55:15 +0000
Message-ID: <459416.rc2573830880@nixpkgs.nixlore.dev>
In-Reply-To: <459416.patch.413abbfe75a7@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.patch.413abbfe75a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2573830880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/buildRedist/default.nix b/pkgs/development/cuda-modules/buildRedist/default.nix
> @@ -332,6 +341,16 @@ extendMkDerivation {
> [...]
> +      inherit includeRemoveStubsFromRunpathHook;
> +
> +      postFixup =
> +        postFixup
> +        + optionalString finalAttrs.includeRemoveStubsFromRunpathHook ''
> +          nixLog "installing stub removal runpath hook"
> +          mkdir -p "''${!outputStubs:?}/nix-support"
> +          printWords >>"''${!outputStubs:?}/nix-support/propagated-build-inputs" \

Do we really need to propagate this to runtime? Why no dev output?
