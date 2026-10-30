From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/doc: note IPMI in-band monitoring support
Date: Fri, 30 Oct 2026 01:57:56 +0000
Message-ID: <580774.patch.f96f3e6f149d@nixpkgs.nixlore.dev>
In-Reply-To: <580774@nixpkgs.nixlore.dev>
References: <580774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580774/commits/f96f3e6f149da066d076c8e76f590e5c0536167f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GPT-6.1-Sol medium
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index fbc2e5129f6c..d503e2d2dff5 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -654,6 +654,8 @@ The above example can be migrated via the following structured code block:
 
 - `services.prometheus.exporters.fail2ban` now runs as `DynamicUser` instead of the `fail2ban-exporter` user.
 
+- The Prometheus IPMI exporter now supports local (in-band) monitoring through [`services.prometheus.exporters.ipmi.inBandDevices`](#opt-services.prometheus.exporters.ipmi.inBandDevices).
+
 - Enabling [`services.userborn`](#opt-services.userborn.enable) on a system that was previously managed by the default `update-users-groups.pl` script now imports the legacy state from `/var/lib/nixos/` on the first switch. Locked stub entries are added to `/etc/passwd` and `/etc/group` for every name recorded in `uid-map`/`gid-map` that no longer has a live entry, so a previously-used UID/GID cannot be reassigned to a different user. Subordinate id ranges recorded in `auto-subuid-map` are seeded into the subid files as well. If the import fails, userborn does not start and the user database is left untouched. Inspect `journalctl -u userborn-import-legacy.service`, fix or remove the legacy state, and switch again. The import can be skipped entirely with [`services.userborn.importLegacyState`](#opt-services.userborn.importLegacyState)` = false`.
 
 - `services.xserver.desktopManager.phosh` has been renamed to [`services.desktopManager.phosh`](#opt-services.desktopManager.phosh.enable). The old option path continues to work via a compatibility alias.
