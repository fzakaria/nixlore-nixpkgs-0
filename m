From: "alextzulu" <alextzulu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Mon, 11 May 2026 19:39:52 +0000
Message-ID: <498612.rc3221649687@nixpkgs.nixlore.dev>
In-Reply-To: <498612.rc3155029985@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.rc3155029985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3221649687
X-GitHub-Login: alextzulu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -331,6 +331,14 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
> 
> +- [`hardware.nvidia.branch`](#opt-hardware.nvidia.branch) was added to select the NVIDIA driver branch; setting [`hardware.nvidia.package`](#opt-hardware.nvidia.package) overrides this.

> This avoids picking a module that doesn’t match the kernel version

Ok, but how is this done?

On NixOS stable the latest nvidia driver is usually older, but the latest kernel is actually the latest, which sometimes results in build failures that I have to fix with overrides.

Does .branch force an LTS kernel to make it compatible with the old driver, or will NixOS stable finally get the latest nvidia driver?
