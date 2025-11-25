From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Tue, 25 Nov 2025 21:37:07 +0000
Message-ID: <459416.rc2561522733@nixpkgs.nixlore.dev>
In-Reply-To: <459416.patch.413abbfe75a7@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.patch.413abbfe75a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2561522733
X-GitHub-Login: SomeoneSerge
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

Ah damn now I understand what you meant by "all packages depending on the hook". I guess more generally we want both setup-time and eval-time, but I feel pure evil to torture you with nits any longer
