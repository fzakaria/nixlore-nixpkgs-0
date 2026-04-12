From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Sun, 12 Apr 2026 10:11:48 +0000
Message-ID: <498612.rc3069311729@nixpkgs.nixlore.dev>
In-Reply-To: <498612.rc3068175835@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.rc3068175835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3069311729
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix b/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
> @@ -5,21 +5,28 @@
> [...]
>  }:
>  
> +assert open -> hash != null;
> +
>  stdenv.mkDerivation {
> -  pname = "nvidia-open";
> +  pname = "nvidia-${if open then "open" else "kernel-modules"}";
>    version = "${kernel.version}-${nvidia_x11.version}";

It probably is a good idea to keep it for debuggability, mostly so if someone does uses `linuxPackages.*` instead of `config.boot.kernelPackages` to configure the driver and pulls in 2 linux versions.
