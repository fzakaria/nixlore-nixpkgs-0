From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envfs: fix compatibility with systemd in initrd
Date: Sun, 08 Mar 2026 01:06:16 +0000
Message-ID: <494001.rc2900984560@nixpkgs.nixlore.dev>
In-Reply-To: <494001.rc2900887544@nixpkgs.nixlore.dev>
References: <494001@nixpkgs.nixlore.dev> <494001.rc2900887544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494001#discussion_r2900984560
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/envfs.nix b/nixos/modules/tasks/filesystems/envfs.nix
> @@ -36,6 +36,17 @@ let
> [...]
> +      #
> +      # Then systemd-fstab-generator canonicalizes (see
> +      # systemd-fstab-generator(8)) the symlink, resulting in a duplicate
> +      # usr-bin.mount unit.
> +      #
> +      # Since envfs already handles /bin via its bind-mount=/bin option,
> +      # disabling this fstab entry is safe.
> +      enable = !config.boot.initrd.systemd.enable;

> To prevent this from happening, we should just also make /sysroot/bin in the tmpfiles config below.

Yeah, after reading the systemd code you linked, I've reached the same conclusion.

Alternatively we can also just not bind-mount over `/bin` and rely on the symlink to handle `/bin` and have `envfs` just deal with `/usr/bin`; however it looks like `envfs` require at least a bind mount point to exist, so unfortunately this approach is not doable.
