From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.nvidia: add options for 4th gen NVSwitch config
Date: Wed, 07 Oct 2026 16:25:10 +0000
Message-ID: <570795.rc4209324330@nixpkgs.nixlore.dev>
In-Reply-To: <570795.patch.3d16c4beecef@nixpkgs.nixlore.dev>
References: <570795@nixpkgs.nixlore.dev> <570795.patch.3d16c4beecef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570795#discussion_r4209324330
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -855,63 +940,180 @@ in
> [...]
> +                message = ''
> +                  The libnvidia_nscq version (${cfg.datacenter.nvswitch.cudaPackages.libnvidia_nscq.version}) and libnvsdm version (${cfg.datacenter.nvswitch.cudaPackages.libnvsdm.version}) from hardware.nvidia.datacenter.nvswitch.cudaPackages do not
> +                  match the NVIDIA driver version (${nvidia_x11.version}).
> +                  The NSCQ and NVSDM libraries must share the driver's major
> +                  version branch. Set hardware.nvidia.datacenter.nvswitch.cudaPackages
> +                  to the cudaPackages version that matches your driver. For example,
> +                  use pkgs.cudaPackages_13_1 for DC 590 drivers.
> +                '';

Complicating matters, the CUDA team seems to be able to cut their own driver releases and releases them elsewhere (previously https://developer.download.nvidia.com/compute/cuda/redist/, now at https://developer.download.nvidia.com/compute/nvidia-driver/redist/).
How big a problem is that?
