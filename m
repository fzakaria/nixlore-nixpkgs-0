From: "1sixth" <1sixth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: add services.btrfs.autoReclaim option
Date: Fri, 25 Sep 2026 03:07:47 +0000
Message-ID: <527555.rc4100659650@nixpkgs.nixlore.dev>
In-Reply-To: <527555.patch.1b54df330b75@nixpkgs.nixlore.dev>
References: <527555@nixpkgs.nixlore.dev> <527555.patch.1b54df330b75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527555#discussion_r4100659650
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
> @@ -76,6 +78,71 @@ in
> [...]
> +          the configured usage threshold.
> +
> +          For a more detailed explanation of btrfs balance and reclaim see
> +          https://wiki.tnonline.net/w/Btrfs/Balance.
> +        '';
> +      };
> +
> +      dataThreshold = mkOption {

Have you considered adding support for `dynamic_reclaim`?

See https://btrfs.readthedocs.io/en/latest/Administration.html#uuid-allocations-data-metadata-system
