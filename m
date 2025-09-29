From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: use btrfs mkswapfile if possible
Date: Mon, 29 Sep 2025 06:45:02 +0000
Message-ID: <447030.rc2386865028@nixpkgs.nixlore.dev>
In-Reply-To: <447030.patch.b9fd04eb4d56@nixpkgs.nixlore.dev>
References: <447030@nixpkgs.nixlore.dev> <447030.patch.b9fd04eb4d56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447030#discussion_r2386865028
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -295,13 +297,19 @@ in
> [...]
> -                  dd if=/dev/zero of="$DEVICE" bs=1M count=${toString sw.size} status=progress
> -                  ${lib.optionalString (!sw.randomEncryption.enable) "mkswap ${sw.realDevice}"}
> +                  if [[ $(stat -f -c %T $(dirname "${sw.device}")) == "btrfs" ]]; then
> +                    # Use btrfs mkswapfile to speed up the creation of swapfile.
> +                    rm -f "${sw.device}"
> +                    btrfs filesystem mkswapfile --size "${toString sw.size}M" --uuid clear "${sw.device}"
> +                  else
> +                    # Disable CoW for CoW based filesystems like BTRFS.

This comment should be updated, since there is now a special case for btrfs. Change looks good otherwise.
