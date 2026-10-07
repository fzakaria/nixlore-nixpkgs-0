From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.nvidia: add options for 4th gen NVSwitch config
Date: Wed, 07 Oct 2026 16:23:39 +0000
Message-ID: <570795.rc4209310113@nixpkgs.nixlore.dev>
In-Reply-To: <570795.patch.3d16c4beecef@nixpkgs.nixlore.dev>
References: <570795@nixpkgs.nixlore.dev> <570795.patch.3d16c4beecef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570795#discussion_r4209310113
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -85,6 +88,88 @@ in
> [...]
> +          package set whose NSCQ/NVSDM version matches your driver:
> +
> +          - `pkgs.cudaPackages_13_1` for DC 590 drivers (NSCQ/NVSDM 590.x)
> +          - `pkgs.cudaPackages_13_0` for DC 580 drivers (NSCQ/NVSDM 580.x)
> +          - `pkgs.cudaPackages_12_9` for DC 575 drivers (NSCQ/NVSDM 575.x)
> +
> +          If left at the default (`pkgs.cudaPackages`, currently CUDA 12.9),
> +          ensure it matches your driver, or override it explicitly.

How exhaustive should this be? And we can generate these values from the package sets, I think, though that does require evaluating each package set.

My main concern is the rate at which these will rot.
