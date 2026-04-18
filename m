From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Sat, 18 Apr 2026 09:40:30 +0000
Message-ID: <498612.rc3104949955@nixpkgs.nixlore.dev>
In-Reply-To: <498612.rc3104937512@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.rc3104937512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3104949955
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix b/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
> @@ -5,21 +5,28 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "NVIDIA";
> -    repo = "open-gpu-kernel-modules";
> -    rev = nvidia_x11.version;
> -    inherit hash;
> -  };
> +  pname = "nvidia-${if open then "open" else "kernel-modules"}";
> +  inherit (nvidia_x11) version;

I'd prefer to keep it consistent with other kernel modules. Plus, I've already added enough helpers and hints in the NixOS module to ensure users configure the driver with the correct kernel version.
https://github.com/NixOS/nixpkgs/pull/498612/changes#diff-28ea4da3a9a595f8bd1a37a555c229f998f3a11b0715ebc5842ba266384eba73R342-R358
