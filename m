From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Tue, 28 Apr 2026 15:39:54 +0000
Message-ID: <498612.rc3155391046@nixpkgs.nixlore.dev>
In-Reply-To: <498612.rc3155029985@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.rc3155029985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3155391046
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -331,6 +331,14 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
> 
> +- [`hardware.nvidia.branch`](#opt-hardware.nvidia.branch) was added to select the NVIDIA driver branch; setting [`hardware.nvidia.package`](#opt-hardware.nvidia.package) overrides this.

This avoids picking a module that doesn’t match the kernel version, so `.branch` makes the default safer and simpler without breaking existing configs or manual driver selection.  
And it’s not tightly coupled: `.branch` is only used one-way to derive the default for `.package`, and users can still override `.package` directly.
