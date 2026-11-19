From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: add exportOnShutdown option, set in installer
Date: Thu, 19 Nov 2026 04:58:07 +0000
Message-ID: <590221.rc4624509381@nixpkgs.nixlore.dev>
In-Reply-To: <590221.rc4624464574@nixpkgs.nixlore.dev>
References: <590221@nixpkgs.nixlore.dev> <590221.rc4624464574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590221#discussion_r4624509381
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -362,10 +362,14 @@ in
> [...]
> +          If you regularly need to to force import, consider setting
> +          {option}`boot.zfs.exportOnShutdown` instead.
> +
> +          If NixOS fails to boot because it cannot import the root pool, you
> +          should boot with the `zfs_force=1` option as a kernel parameter (e.g.
> +          by manually editing the kernel params via your bootloader). You
> +          should only need to do this if the pool is being imported on a system
> +          with a different hostId without being exported.

I do think guiding to exportOnShutdown is good to add.
