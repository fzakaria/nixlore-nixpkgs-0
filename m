From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: less footguns
Date: Sun, 03 May 2026 20:10:49 +0000
Message-ID: <495581.rc3178694120@nixpkgs.nixlore.dev>
In-Reply-To: <495581.patch.17fd12ce9c20@nixpkgs.nixlore.dev>
References: <495581@nixpkgs.nixlore.dev> <495581.patch.17fd12ce9c20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495581#discussion_r3178694120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -358,19 +362,18 @@ in
> [...]
> +          safeguard that protect your pools.
>  
> -          If you set this option to `false` and NixOS subsequently fails to
> -          boot because it cannot import the root pool, you should boot with the
> -          `zfs_force=1` option as a kernel parameter (e.g. by manually
> -          editing the kernel params in grub during boot). You should only need to do this
> -          once.
> +          If NixOS fails to boot because it cannot import the root pool, you should boot

This is missing a note that this might be disabled due to security concerns.

The options for that is `boot.loader.systemd-boot.editor` for systemd-boot.
