From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.virtualbox: move to pkgs/by-name/vi/virtualbox/kernel.nix and fix override
Date: Sun, 29 Nov 2026 16:21:00 +0000
Message-ID: <594659.rc4732174383@nixpkgs.nixlore.dev>
In-Reply-To: <594659.rc4731956621@nixpkgs.nixlore.dev>
References: <594659@nixpkgs.nixlore.dev> <594659.rc4731956621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594659#discussion_r4732174383
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -527,7 +527,7 @@ in
>  
>          virtio_vmmci = callPackage ../os-specific/linux/virtio_vmmci { };
>  
> -        virtualbox = callPackage ../os-specific/linux/virtualbox { };
> +        virtualbox = callPackage ../by-name/vi/virtualbox/kernel.nix { };

https://github.com/NixOS/nixpkgs/pull/458540 `linuxPackages.vhba` / `cdemu-daemon` follows that same pattern, grouping the kernel module derivation under the package directory and pointing pkgs/top-level/linux-kernels.nix to it so VirtualBox's files aren't split across pkgs/by-name/vi/virtualbox/ and pkgs/os-specific/linux/virtualbox. Happy to split the linux-kernels.nix move into its own commit or PR if you prefer keeping this one strictly scoped.
