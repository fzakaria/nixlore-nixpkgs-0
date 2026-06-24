From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cuda-modules: Allow SBSA Orin to use CUDA 13+
Date: Wed, 24 Jun 2026 00:56:26 +0000
Message-ID: <528562.rc3463862353@nixpkgs.nixlore.dev>
In-Reply-To: <528562.patch.e4d4b7fa7058@nixpkgs.nixlore.dev>
References: <528562@nixpkgs.nixlore.dev> <528562.patch.e4d4b7fa7058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528562#discussion_r3463862353
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/lib/redist.nix b/pkgs/development/cuda-modules/_cuda/lib/redist.nix
> @@ -108,13 +108,35 @@
> [...]
> +    # Inputs
> +
> +    `cudaMajorMinorVersion`
> +
> +    : The major and minor version of CUDA (e.g. "12.6")
> +  */
> +  _getJetsonMinSbsaCapability =
> +    cudaMajorMinorVersion: if lib.versionAtLeast cudaMajorMinorVersion "13.0" then "8.7" else "10.1";

This is the only point of concern I have; my understanding was that Orin was only supported from CUDA 13.2/JetPack 7.2, not CUDA 13.0. But it should be fine to YOLO this for now :)
