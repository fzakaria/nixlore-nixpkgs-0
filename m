From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: less footguns
Date: Wed, 18 Nov 2026 19:18:42 +0000
Message-ID: <495581.rc4619492828@nixpkgs.nixlore.dev>
In-Reply-To: <495581.rc4619421528@nixpkgs.nixlore.dev>
References: <495581@nixpkgs.nixlore.dev> <495581.rc4619421528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495581#discussion_r4619492828
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -358,19 +362,18 @@ in
> [...]
> -          boot because it cannot import the root pool, you should boot with the
> -          `zfs_force=1` option as a kernel parameter (e.g. by manually
> -          editing the kernel params in grub during boot). You should only need to do this
> -          once.
> +          If NixOS fails to boot because it cannot import the root pool, you should boot
> +          with the `zfs_force=1` option as a kernel parameter (e.g. by manually
> +          editing the kernel params via your bootloader).
> +          You should only need to do this after unclean shutdowns.

It might also make sense to briefly point out what this protection is _for_.

Seems to be to ensure that not more than 1 system is writing to the same system at the same time. That seems impossible with normal computers, except:

* shared VM images / network-attached drives
* hibernation
