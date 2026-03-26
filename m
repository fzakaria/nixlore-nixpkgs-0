From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentxl: use generated code as src instead of repo
Date: Thu, 26 Mar 2026 15:55:06 +0000
Message-ID: <501157.rc2995995028@nixpkgs.nixlore.dev>
In-Reply-To: <501157.rc2995811393@nixpkgs.nixlore.dev>
References: <501157@nixpkgs.nixlore.dev> <501157.rc2995811393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501157#discussion_r2995995028
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentxl/package.nix b/pkgs/by-name/op/opentxl/package.nix
> @@ -2,44 +2,38 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "CordyJ";
> -    repo = "OpenTxl";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-Gh0OEZ5pGhbxDIKYuBLdzUV7Ezn+7elm146ccpJ5bn8=";
> +  # The code generation part of the upstream build system relies on an x86-only binary,
> +  # so the generated code is fetched from the GitHub release instead

The tool is `turingplus`, which I originally packaged for nixpkgs alongside `opentxl`. Currently, `opentxl` _does_ use that dependency to build. The issue is that the C code it generates can work on any Unix platform, while `turingplus` itself only works on x86.

I had thought about maybe separating the codegen step into its own x86-only derivation, and then having the main build use that derivation as its `src`, but I couldn't find a good way to set that up so that non-x86 systems would just be able to fetch the finished output of the codegen derivation instead of trying to build it themselves.

(Although maybe setting up a FOD for this would work? I don't fully know how the Hydra system works, so I don't know if it'd be able to understand that the x86_64 versions of the package need to be built before it's possible to build and cache the aarch64 ones)

If there isn't a reliable way to set up the codegen step that lets non-x86 systems use it, I'm not fully sure what the best tradeoff would be. I figured that supporting more platforms (most notably `aarch64-darwin`) would be worth sacrificing some of the source provenance, as opposed to requiring a build fully from source and then only supporting a couple of architectures.
