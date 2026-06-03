From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linuxPackages.nvidiaPackages: move the driver derivation into binaries.nix, find nvidia-settings data via XDG
Date: Wed, 03 Jun 2026 16:21:11 +0000
Message-ID: <519313.rc3350182866@nixpkgs.nixlore.dev>
In-Reply-To: <519313.rc3325834752@nixpkgs.nixlore.dev>
References: <519313@nixpkgs.nixlore.dev> <519313.rc3325834752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519313#discussion_r3350182866
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
> @@ -8,23 +6,26 @@ nvidia_x11: sha256:
>    zlib,
>    glibc,
>    versionCheckHook,
> +  nvidia_x11,

I took another look at the build process for nvidia-settings, and it appears that it does indeed use nvidia_x11 as a build dependency, rather than just modifying the hard-coded path.
