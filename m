From: "1sixth" <1sixth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: add services.btrfs.autoReclaim option
Date: Fri, 25 Sep 2026 03:03:16 +0000
Message-ID: <527555.rc4100636037@nixpkgs.nixlore.dev>
In-Reply-To: <527555.patch.1b54df330b75@nixpkgs.nixlore.dev>
References: <527555@nixpkgs.nixlore.dev> <527555.patch.1b54df330b75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527555#discussion_r4100636037
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
> @@ -76,6 +78,71 @@ in
> [...]
> +      enable = mkEnableOption "automatic background reclaim threshold for btrfs filesystems" // {
> +        description = ''
> +          Whether to enable automatic background reclaim for btrfs filesystems.
> +
> +          When enabled, a udev rule is installed that sets the
> +          {file}`bg_reclaim_threshold` sysfs attribute on every btrfs
> +          filesystem as it becomes available. This instructs the kernel to
> +          automatically start a balance operation on block groups that exceed

Reclaim is considered when a block group’s used percentage falls **below** the threshold, not when it exceeds it.

See https://github.com/torvalds/linux/blob/v6.18/fs/btrfs/block-group.c#L1829-L1833
