From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.nvidia: add options for 4th gen NVSwitch config
Date: Mon, 12 Oct 2026 08:28:11 +0000
Message-ID: <570795.rc4246013461@nixpkgs.nixlore.dev>
In-Reply-To: <570795.rc4209324330@nixpkgs.nixlore.dev>
References: <570795@nixpkgs.nixlore.dev> <570795.rc4209324330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570795#discussion_r4246013461
X-GitHub-Login: sheepforce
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

Hm, honestly I have no idea. I guess there are two ways this could go? Either CUDA releases will still be tied to a driver version (which would not change the current logic). Or CUDA stuff becomes more independent of the driver, which would allow us to relax such restrictions?
