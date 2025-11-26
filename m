From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Wed, 26 Nov 2025 01:31:18 +0000
Message-ID: <459416.rc2562368331@nixpkgs.nixlore.dev>
In-Reply-To: <459416.rc2561522733@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.rc2561522733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2562368331
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/buildRedist/default.nix b/pkgs/development/cuda-modules/buildRedist/default.nix
> @@ -332,6 +341,16 @@ extendMkDerivation {
> [...]
> +      inherit includeRemoveStubsFromRunpathHook;
> +
> +      postFixup = postFixup + ''
> +        if [[ -n "''${includeRemoveStubsFromRunpathHook:-}" ]] ; then
> +          nixLog "installing stub removal runpath hook"
> +          mkdir -p "''${!outputStubs:?}/nix-support"
> +          printWords >>"''${!outputStubs:?}/nix-support/propagated-build-inputs" \
> +            "${getDev removeStubsFromRunpathHook}"

Fixed in 413abbfe75a776b3db48510dab358766486ea800.
