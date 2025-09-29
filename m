From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: use btrfs mkswapfile if possible
Date: Mon, 29 Sep 2025 11:00:22 +0000
Message-ID: <447030.rc2387533138@nixpkgs.nixlore.dev>
In-Reply-To: <447030.patch.b9fd04eb4d56@nixpkgs.nixlore.dev>
References: <447030@nixpkgs.nixlore.dev> <447030.patch.b9fd04eb4d56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447030#discussion_r2387533138
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -295,13 +297,19 @@ in
> [...]
> -
> -                  echo "Creating swap file using dd and mkswap."
> -                  dd if=/dev/zero of="$DEVICE" bs=1M count=${toString sw.size} status=progress
> -                  ${lib.optionalString (!sw.randomEncryption.enable) "mkswap ${sw.realDevice}"}
> +                  if [[ $(stat -f -c %T $(dirname "${sw.device}")) == "btrfs" ]]; then
> +                    # Use btrfs mkswapfile to speed up the creation of swapfile.
> +                    rm -f "${sw.device}"
> +                    btrfs filesystem mkswapfile --size "${toString sw.size}M" --uuid clear "${sw.device}"

```suggestion
                  if [[ $(stat -f -c %T $(dirname "$DEVICE")) == "btrfs" ]]; then
                    # Use btrfs mkswapfile to speed up the creation of swapfile.
                    rm -f "$DEVICE"
                    btrfs filesystem mkswapfile --size "${toString sw.size}M" --uuid clear "$DEVICE"
```
For consistency with the else branch. LGTM otherwise :)
