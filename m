From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: improve forceImportRoot docs
Date: Thu, 26 Nov 2026 14:32:49 +0000
Message-ID: <590151.rc4709796885@nixpkgs.nixlore.dev>
In-Reply-To: <590151.rc4708831134@nixpkgs.nixlore.dev>
References: <590151@nixpkgs.nixlore.dev> <590151.rc4708831134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590151#discussion_r4709796885
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -359,13 +359,24 @@ in
> [...]
> +          This option disables that by passing `-f` to `zpool import` on boot, see
> +          https://openzfs.github.io/openzfs-docs/Basic%20Concepts/Operations/Boot%20Process.html#hostid-and-importing-on-the-wrong-machine
> +
> +          You should only need a force import if the pool was last imported
> +          by another system (e.g. a live ISO, or plugged into a different computer)
> +          without being `zpool export`ed from it.
> +
> +          Thus it is recommended to keep this option disabled, keeping the protection.

> definitely prominently document to always do ZFS export in an ISO

Export is documented in every install guide I reviewed recently. There is no official NixOS documentation on setting up zfs root so nothing to update. 

Regarding auto export, amarshall already has a PR for that.

No, I don’t think it’s appropriate to call this controversial. I’m sorry if Sandro doesn’t like the way zfs works but I think following upstream and other distros is appropriate here.
