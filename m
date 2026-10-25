From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fuse2: drop
Date: Sun, 25 Oct 2026 16:30:56 +0000
Message-ID: <578828.rc4371525392@nixpkgs.nixlore.dev>
In-Reply-To: <578828.rc4371495434@nixpkgs.nixlore.dev>
References: <578828@nixpkgs.nixlore.dev> <578828.rc4371495434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578828#discussion_r4371525392
X-GitHub-Login: mweinelt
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

Dropped the commit. Someone who cares can deal with that. The wrapper it patches has mount.fuse3, so this is outdated already.
