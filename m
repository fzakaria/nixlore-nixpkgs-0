From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: improve forceImportRoot docs
Date: Thu, 26 Nov 2026 13:12:06 +0000
Message-ID: <590151.rc4708831134@nixpkgs.nixlore.dev>
In-Reply-To: <590151.patch.f3cc4daf80e7@nixpkgs.nixlore.dev>
References: <590151@nixpkgs.nixlore.dev> <590151.patch.f3cc4daf80e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590151#discussion_r4708831134
X-GitHub-Login: SuperSandro2000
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

I would vouche against keeping this option disabled with the current form of things.
No one I know does zpool export by hand after debugging a boot failure or something else in a live ISO and afterwards the machine silently no longer boots. Nothing in console hints at this and after debugging for an hour and getting helpful hints like install Debian, eventually someone thinks about this.

If this should be kept, then we should definitely prominently document to always do ZFS export in an ISO and definitely add a shutdown unit that does that automatically, because why would you want to do an unlcean shutdown?

Also why is this import failure silent in the console? Can't we print an informative message when the pool failed to import because of that?
