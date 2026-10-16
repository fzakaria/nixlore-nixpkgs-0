From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonshine: modernize package
Date: Fri, 16 Oct 2026 12:09:42 +0000
Message-ID: <560431.rc4294493807@nixpkgs.nixlore.dev>
In-Reply-To: <560431.r5547547372@nixpkgs.nixlore.dev>
References: <560431@nixpkgs.nixlore.dev> <560431.r5547547372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560431#discussion_r4294493807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -519,6 +519,8 @@ The above example can be migrated via the following structured code block:
> 
>  - Enabling [`services.userborn`](#opt-services.userborn.enable) on a system that was previously managed by the default `update-users-groups.pl` script now imports the legacy state from `/var/lib/nixos/` on the first switch. Locked stub entries are added to `/etc/passwd` and `/etc/group` for every name recorded in `uid-map`/`gid-map` that no longer has a live entry, so a previously-used UID/GID cannot be reassigned to a different user. Subordinate id ranges recorded in `auto-subuid-map` are seeded into the subid files as well. If the import fails, userborn does not start and the user database is left untouched. Inspect `journalctl -u userborn-import-legacy.service`, fix or remove the legacy state, and switch again. The import can be skipped entirely with [`services.userborn.importLegacyState`](#opt-services.userborn.importLegacyState)` = false`.
> 
> +- `services.moonshine` now requires a fixed UID for the service user so it can connect to that user's systemd manager. If `users.users.<name>.uid` is not set, configure `services.moonshine.uid` with the same numeric UID used by that account.

This is nonsense. If we configure the same UID, then it is effectively the same user with a different name. This is effectively the same we have right now, just more confusing.
