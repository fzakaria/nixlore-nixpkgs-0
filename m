From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Fri, 10 Apr 2026 17:31:45 +0000
Message-ID: <498612.rc3065809356@nixpkgs.nixlore.dev>
In-Reply-To: <498612.rc3065375975@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.rc3065375975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3065809356
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/bumblebee.nix b/nixos/modules/hardware/video/bumblebee.nix
> @@ -93,7 +93,10 @@ in
>      ];
>      boot.kernelModules = lib.optional useBbswitch "bbswitch";
>      boot.extraModulePackages =
> -      lib.optional useBbswitch kernel.bbswitch ++ lib.optional useNvidia kernel.nvidia_x11.bin;
> +      lib.optional useBbswitch kernel.bbswitch
> +      ++ lib.optional useNvidia (
> +        if config.hardware.nvidia.open == true then kernel.nvidia_x11.open else kernel.nvidia_x11.mod
> +      );

Look ahead: I don't think we need to create entirely separate top-level packages for every "open" version (e.g., nvidia_x11_open vs nvidia_x11_proprietary). A better approach might be to keep them under the same major version scope—meaning a specific driver version scope would contain both the proprietary module and the open kernel modules as its attributes, similar to how they are grouped now but structurally cleaner.

At the module level, an option similar to `hardware.nvidia.kernelModulePackage` might be better.
