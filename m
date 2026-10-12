From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.nvidia: add options for 4th gen NVSwitch config
Date: Mon, 12 Oct 2026 08:26:15 +0000
Message-ID: <570795.rc4245999539@nixpkgs.nixlore.dev>
In-Reply-To: <570795.rc4209310113@nixpkgs.nixlore.dev>
References: <570795@nixpkgs.nixlore.dev> <570795.rc4209310113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570795#discussion_r4245999539
X-GitHub-Login: sheepforce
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

Yeah that is a fair concern. I think it would also be fine to keep this generic and remove the actual numbers here. The assertion will trigger anyways.
