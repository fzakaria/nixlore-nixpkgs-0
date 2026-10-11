From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: add tmpFs option
Date: Sun, 11 Oct 2026 14:12:53 +0000
Message-ID: <572731.rc4241882278@nixpkgs.nixlore.dev>
In-Reply-To: <572731.patch.6505abb2249d@nixpkgs.nixlore.dev>
References: <572731@nixpkgs.nixlore.dev> <572731.patch.6505abb2249d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572731#discussion_r4241882278
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -488,10 +477,10 @@ The above example can be migrated via the following structured code block:
> 
>  - Enabling [`services.userborn`](#opt-services.userborn.enable) on a system that was previously managed by the default `update-users-groups.pl` script now imports the legacy state from `/var/lib/nixos/` on the first switch. Locked stub entries are added to `/etc/passwd` and `/etc/group` for every name recorded in `uid-map`/`gid-map` that no longer has a live entry, so a previously-used UID/GID cannot be reassigned to a different user. Subordinate id ranges recorded in `auto-subuid-map` are seeded into the subid files as well. If the import fails, userborn does not start and the user database is left untouched. Inspect `journalctl -u userborn-import-legacy.service`, fix or remove the legacy state, and switch again. The import can be skipped entirely with [`services.userborn.importLegacyState`](#opt-services.userborn.importLegacyState)` = false`.
> 
> -- `services.xserver.desktopManager.phosh` has been renamed to [`services.desktopManager.phosh`](#opt-services.desktopManager.phosh.enable). The old option path continues to work via a compatibility alias.
> -
>  - The `newuidmap` and `newgidmap` security wrappers are now installed with `cap_setuid`/`cap_setgid` file capabilities instead of the setuid-root bit, matching shadow's `--with-fcaps` install mode and other major distributions. Rootless containers (podman, docker-rootless, unprivileged user namespaces) are unaffected. The only behavioural change is that mapping host uid 0 via `/etc/subuid` (which NixOS never configures by default) additionally requires `cap_setfcap`; users who explicitly grant uid 0 in a subuid range can restore the previous behaviour with `security.wrappers.newuidmap.capabilities = lib.mkForce "cap_setuid,cap_setfcap+ep";`.
> 
> +- `virtualisation.oci-containers.containers.<name>.tmpFs` added for congiuration of tmpfs mounts on oci containers. Refer to the [docker engine documentation](https://docs.docker.com/engine/storage/tmpfs/) for the full list of mount options.

```suggestion
- Added `virtualisation.oci-containers.containers.<name>.tmpFs` to configure `tmpfs` mounts on OCI containers. Refer to the [Docker engine documentation](https://docs.docker.com/engine/storage/tmpfs/) for the full list of mount options.
```
