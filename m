From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: less footguns
Date: Mon, 04 May 2026 21:46:16 +0000
Message-ID: <495581.rc3184718510@nixpkgs.nixlore.dev>
In-Reply-To: <495581.rc3178691717@nixpkgs.nixlore.dev>
References: <495581@nixpkgs.nixlore.dev> <495581.rc3178691717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495581#discussion_r3184718510
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -698,12 +701,25 @@ in
> [...]
> +            options.boot.zfs.forceImportRoot.definitionsWithLocations == [
> +              {
> +                inherit (__curPos) file;
> +                value = true;
> +              }
> +            ]
> +          )
> +          "`boot.zfs.forceImportRoot` is using the default value of `true`. It is highly recommended to set it to `false`, the new default from 26.11 on, to reduce the risk of data loss. Alternatively, you can silence this warning by explicitly setting it to `true`.";

Using `-f` is indeed a tradeoff but I don't think it's responsible for a distro to stray from ZFS' defaults given it can lead to, at worse, data loss. IMO, such risk should be opt-in so the user takes responsability, as ZFS intended, and as we already did for hibernation.

If you boot a live ISO and use `zpool import -f` (`-f` actually required), and then `zpool export` (as is good practice), the next `zpool import` (i.e. your next NixOS boot), doesn't need `-f`.
I just verified this to be 100% sure: w/o `zpool export` -> boot timeout, w/ `export`, boot ok.

Edit: fixed `zfs {im,ex}port` typos
