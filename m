From: "kinnrai" <kinnrai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mlx{,-bin,-metal}: add Darwin wheel packaging
Date: Wed, 23 Sep 2026 03:58:16 +0000
Message-ID: <524484.rc4078898824@nixpkgs.nixlore.dev>
In-Reply-To: <524484.rc3771552898@nixpkgs.nixlore.dev>
References: <524484@nixpkgs.nixlore.dev> <524484.rc3771552898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484#discussion_r4078898824
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx-metal/default.nix b/pkgs/development/python-modules/mlx-metal/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchPypi {
> +    pname = "mlx_metal";
> +    inherit version;
> +    format = "wheel";
> +    dist = "py3";
> +    python = "py3";
> +    abi = "none";
> +    platform = "macosx_14_0_arm64";

I think exposing these makes sense. [oMLX v0.2.8](https://github.com/jundot/omlx/releases/tag/v0.2.8) also introduced separate macOS 15 and 26 builds to make M5 acceleration available, so there's already a downstream use case.
I've added mlx-metal-macos15 and mlx-metal-macos26 in [053ac17](https://github.com/NixOS/nixpkgs/commit/053ac1708470993794cb01e4f2866530f45261dc), selectable through `mlx-bin.override { mlx-metal = …; }`. Keeping macOS 14 as the default preserves broader compatibility while allowing downstream packages to choose a newer runtime.
