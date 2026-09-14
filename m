From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: add autoBalance option
Date: Mon, 14 Sep 2026 06:12:39 +0000
Message-ID: <540675.rc4002609932@nixpkgs.nixlore.dev>
In-Reply-To: <540675.patch.f7a0dd40cb56@nixpkgs.nixlore.dev>
References: <540675@nixpkgs.nixlore.dev> <540675.patch.f7a0dd40cb56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540675#discussion_r4002609932
X-GitHub-Login: Deric-W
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

I am not experienced enough to judge the default values, but it the script included in the well known btrfsmaintainance repository uses [different default values](https://github.com/kdave/btrfsmaintenance/blob/beb9e2d166cbd856297fe8d28e89e8b36961a723/sysconfig.btrfsmaintenance#L66), maybe it makes sense to use them, especially since [some](https://wiki.tnonline.net/w/Btrfs/Balance#WARNING!) [sources](https://www.spinics.net/lists/linux-btrfs/msg90536.html) recommend not balancing metadata block groups at all.
