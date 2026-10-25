From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fuse2: drop
Date: Sun, 25 Oct 2026 16:20:14 +0000
Message-ID: <578828.rc4371495434@nixpkgs.nixlore.dev>
In-Reply-To: <578828.r5644104888@nixpkgs.nixlore.dev>
References: <578828@nixpkgs.nixlore.dev> <578828.r5644104888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578828#discussion_r4371495434
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/unionfs-fuse.nix b/nixos/modules/tasks/filesystems/unionfs-fuse.nix
> @@ -12,7 +12,7 @@
>        boot.initrd.kernelModules = [ "fuse" ];
>  
>        boot.initrd.systemd.extraBin = {
> -        "mount.fuse" = "${pkgs.fuse}/bin/mount.fuse";
> +        "mount.fuse" = "${lib.getBin pkgs.fuse}/bin/mount.fuse";

missed a spot

Edit: this should probably point to `"${lib.getBin pkgs.fuse3}/bin/mount.fuse3"`.
