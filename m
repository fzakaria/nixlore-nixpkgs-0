From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Sat, 18 Apr 2026 09:56:31 +0000
Message-ID: <498612.rc3104966781@nixpkgs.nixlore.dev>
In-Reply-To: <498612.rc3104937512@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.rc3104937512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3104966781
X-GitHub-Login: Kiskae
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

Yes, but if we get a build failure for `nvidia-x11-590.xx-6.13.x` then we don't need to go back to ask for the exact nixos configuration.

And some other kernel modules include the version: https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/os-specific/linux/e1000e/default.nix#L11
