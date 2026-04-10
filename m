From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Fri, 10 Apr 2026 16:23:59 +0000
Message-ID: <498612.rc3065501988@nixpkgs.nixlore.dev>
In-Reply-To: <498612.rc3065375975@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.rc3065375975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3065501988
X-GitHub-Login: SomeoneSerge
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

Ah, and RE: `if ... then ... else ...`, this is precisely the sort of thing I mean in https://github.com/NixOS/nixpkgs/pull/498612/changes#r3065371457. I'd start deprecating `hardware.nvidia.open`, making it read-only. Users would, instead, either set (something like) `package = nvidia_x11_open` or `package = nvidia_x11_proprietary`. Their passthru wouldn't contain any drvs, but just an `isOpen` bool
