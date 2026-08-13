From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mlx{,-bin,-metal}: add Darwin wheel packaging
Date: Thu, 13 Aug 2026 01:00:47 +0000
Message-ID: <524484.rc3771552898@nixpkgs.nixlore.dev>
In-Reply-To: <524484.patch.f9273e0e9e1e@nixpkgs.nixlore.dev>
References: <524484@nixpkgs.nixlore.dev> <524484.patch.f9273e0e9e1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484#discussion_r3771552898
X-GitHub-Login: booxter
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

Question, curious: I see a few variants of the wheel: 14, 15, 26. The first two seem functionally identical, but 26 ships with additional kernels optimized for M5. Should we consider, perhaps later, to expose newer flavors of `mlx-metal` in nixpkgs, and let the user swap them with a supported argument to `mlx-bin` package?

Interested to hear what you think.
