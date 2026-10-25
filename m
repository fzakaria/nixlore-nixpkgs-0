From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fuse2: drop
Date: Sun, 25 Oct 2026 16:36:57 +0000
Message-ID: <578828.rc4371542635@nixpkgs.nixlore.dev>
In-Reply-To: <578828.rc4371495434@nixpkgs.nixlore.dev>
References: <578828@nixpkgs.nixlore.dev> <578828.rc4371495434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578828#discussion_r4371542635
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

~~> The wrapper it patches has mount.fuse3~~

~~It still requires mount.fuse: https://github.com/rpodgorny/unionfs-fuse/blob/7fc80b57b1b140fc4609bf8ca8c8cffee1c78924/mount.unionfs#L27~~

[nvm](https://github.com/NixOS/nixpkgs/blob/4449452e2e78173b320227c1ad297dcc426b8dc9/pkgs/by-name/un/unionfs-fuse/package.nix#L50)
