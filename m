From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/facter: better NVIDIA defaults
Date: Thu, 12 Mar 2026 07:54:58 +0000
Message-ID: <498195.rc2922892202@nixpkgs.nixlore.dev>
In-Reply-To: <498195.patch.39923dccb3b4@nixpkgs.nixlore.dev>
References: <498195@nixpkgs.nixlore.dev> <498195.patch.39923dccb3b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498195#discussion_r2922892202
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/graphics/nvidia.nix b/nixos/modules/hardware/facter/graphics/nvidia.nix
> @@ -0,0 +1,24 @@
> [...]
> +    services.xserver.videoDrivers = [ "nvidia" ];
> +
> +    # Companion modules that make all work smoothly
> +    boot.initrd.kernelModules = [
> +      "nvidia_drm"
> +      "nvidia_modeset"
> +      "nvidia_uvm"
> +    ];

I have some doubts about this... should I add it here, or should nixos-facter add the modules to the report? I guess the 2nd option would be better, but this seemed like a more direct fix.

Related: https://github.com/nix-community/nixos-facter/issues/186
