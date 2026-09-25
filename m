From: "1sixth" <1sixth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: add services.btrfs.autoReclaim option
Date: Fri, 25 Sep 2026 03:04:02 +0000
Message-ID: <527555.rc4100640150@nixpkgs.nixlore.dev>
In-Reply-To: <527555.patch.1b54df330b75@nixpkgs.nixlore.dev>
References: <527555@nixpkgs.nixlore.dev> <527555.patch.1b54df330b75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527555#discussion_r4100640150
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
> @@ -206,5 +273,20 @@ in
> [...]
> +          message = ''
> +            services.btrfs.autoReclaim requires Linux kernel 5.19 or later.
> +          '';
> +        }
> +      ];
> +
> +      services.udev.extraRules = ''
> +        SUBSYSTEM=="btrfs", ACTION=="add", ATTR{allocation/data/bg_reclaim_threshold}="${toString cfgReclaim.dataThreshold}", ATTR{allocation/metadata/bg_reclaim_threshold}="${toString cfgReclaim.metadataThreshold}"

This rule doesn't seem to apply. I tested on a NixOS machine with btrfs:

- `udevadm info --attribute-walk --path=/sys/fs/btrfs/<UUID>` reports `SUBSYSTEM==""`.
- `udevadm trigger --dry-run --verbose --action=add --subsystem-match=btrfs` returns nothing.

Have you considered using `systemd-tmpfiles` to set those attributes instead?
