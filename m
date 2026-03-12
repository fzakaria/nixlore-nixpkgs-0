From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/facter: better NVIDIA defaults
Date: Thu, 12 Mar 2026 07:52:38 +0000
Message-ID: <498195.rc2922883151@nixpkgs.nixlore.dev>
In-Reply-To: <498195.rc2922649177@nixpkgs.nixlore.dev>
References: <498195@nixpkgs.nixlore.dev> <498195.rc2922649177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498195#discussion_r2922883151
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/graphics/nvidia.nix b/nixos/modules/hardware/facter/graphics/nvidia.nix
> @@ -0,0 +1,24 @@
> [...]
> +    # Companion modules that make all work smoothly
> +    boot.initrd.kernelModules = [
> +      "nvidia_drm"
> +      "nvidia_modeset"
> +      "nvidia_uvm"
> +    ];
> +
> +    hardware.nvidia.open = lib.versionAtLeast config.hardware.nvidia.package.version "560";

I added this because I was getting this assertion: https://github.com/NixOS/nixpkgs/blob/28468fd96b9807a6b3d4606f7c13276e2aa5b2aa/nixos/modules/hardware/video/nvidia.nix#L359
