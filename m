From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linuxPackages.nvidiaPackages: move the driver derivation into binaries.nix, find nvidia-settings data via XDG
Date: Wed, 03 Jun 2026 15:39:57 +0000
Message-ID: <519313.rc3349878972@nixpkgs.nixlore.dev>
In-Reply-To: <519313.rc3325834752@nixpkgs.nixlore.dev>
References: <519313@nixpkgs.nixlore.dev> <519313.rc3325834752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519313#discussion_r3349878972
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
> @@ -8,23 +6,26 @@ nvidia_x11: sha256:
>    zlib,
>    glibc,
>    versionCheckHook,
> +  nvidia_x11,

> its hard-coded path is replaced with the output path of nvidia_x11, and this isn't just for metadata.

This honestly sounds like something that should be fixed instead. Especially since it means nvidia-settings gets its data from 1 source while the nvidia userspace libraries get it from another source.
