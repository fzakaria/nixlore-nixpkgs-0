From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: less footguns
Date: Sun, 03 May 2026 20:10:27 +0000
Message-ID: <495581.rc3178693559@nixpkgs.nixlore.dev>
In-Reply-To: <495581.patch.17fd12ce9c20@nixpkgs.nixlore.dev>
References: <495581@nixpkgs.nixlore.dev> <495581.patch.17fd12ce9c20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495581#discussion_r3178693559
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -358,19 +362,18 @@ in
> [...]
> +        defaultText = lib.literalExpression ''lib.versionOlder config.system.stateVersion "26.11"'';
>          description = ''
>            Forcibly import the ZFS root pool(s) during early boot.
>  
> -          This is enabled by default for backwards compatibility purposes, but it is highly
> -          recommended to disable this option, as it bypasses some of the safeguards ZFS uses
> -          to protect your ZFS pools.
> +          It is highly recommended to keep this option disabled as it bypasses ZFS

The highly should be removed here. In fact for swapping data disks doing this might be a sane option where data loss is not possible unless you pull the disk from a running server.
