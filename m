From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Wed, 03 Dec 2025 11:07:44 +0000
Message-ID: <459416.rc2584677970@nixpkgs.nixlore.dev>
In-Reply-To: <459416.rc2573830880@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.rc2573830880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2584677970
X-GitHub-Login: SomeoneSerge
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

Damn github email integration broke again, I had replied to this days ago but the message doesn't appear. TLDR: `stubs` is a dev output
