From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: add autoBalance option
Date: Mon, 14 Sep 2026 17:59:57 +0000
Message-ID: <540675.rc4008047775@nixpkgs.nixlore.dev>
In-Reply-To: <540675.rc4002609932@nixpkgs.nixlore.dev>
References: <540675@nixpkgs.nixlore.dev> <540675.rc4002609932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540675#discussion_r4008047775
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
> @@ -26,16 +26,65 @@ let
> [...]
> +          Relocate data block groups with usage under this percentage.
> +          Lower values mean cheaper, faster balances that only touch
> +          near-empty chunks; higher values reclaim more space but take longer.
> +        '';
> +      };
> +
> +      musage = mkOption {
> +        default = 20;

yes I second not defaulting to balancing metadata
