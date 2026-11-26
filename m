From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: improve forceImportRoot docs
Date: Thu, 26 Nov 2026 13:53:19 +0000
Message-ID: <590151.rc4709321526@nixpkgs.nixlore.dev>
In-Reply-To: <590151.rc4708831134@nixpkgs.nixlore.dev>
References: <590151@nixpkgs.nixlore.dev> <590151.rc4708831134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590151#discussion_r4709321526
X-GitHub-Login: nh2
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

This is also my opinion (see https://github.com/NixOS/nixpkgs/pull/590151#discussion_r4622876067).

@amarshall @adamcstephens @ThinkChaos Would you be OK with

```diff
-Thus it is recommended to keep this option disabled, keeping the protection.
+This option is controversial, see https://github.com/NixOS/nixpkgs/pull/590151?
```
?

My main interest in this PR is to fix current wording which is just misleading.
