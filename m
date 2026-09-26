From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/iwd: don't set DefaultInterface by default
Date: Sat, 26 Sep 2026 16:06:57 +0000
Message-ID: <567200.patch.f98c43888449@nixpkgs.nixlore.dev>
In-Reply-To: <567200@nixpkgs.nixlore.dev>
References: <567200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567200/commits/f98c43888449748503529d4055b64380dc540c3f
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting DriverQuirks.DefaultInterface was previously set based on
an ancient bug report, but should not be generally necessary anymore.
---
 nixos/doc/manual/release-notes/rl-2611.section.md |  2 ++
 nixos/modules/services/networking/iwd.nix         | 12 +-----------
 2 files changed, 3 insertions(+), 11 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index e7b31bc1d418..8e22965a3b18 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -339,6 +339,8 @@
 
 - `services.prometheus.exporters.fail2ban` now runs as `DynamicUser` instead of the `fail2ban-exporter` user.
 
+- iwd ([`networking.wireless.iwd`](options.html#opt-networking.wireless.iwd.enable)) no longer sets `DriverQuirks.DefaultInterface` by default. The setting was previously added becaues of reported race conditions, but these should generally not occur with newer iwd versions anymore. In the unlikely case that your wireless adapter is still affected, use `networking.wireless.iwd.settings.DriverQuirks.DefaultInterface = "?*";` to restore the previous default.
+
 - Enabling [`services.userborn`](#opt-services.userborn.enable) on a system that was previously managed by the default `update-users-groups.pl` script now imports the legacy state from `/var/lib/nixos/` on the first switch. Locked stub entries are added to `/etc/passwd` and `/etc/group` for every name recorded in `uid-map`/`gid-map` that no longer has a live entry, so a previously-used UID/GID cannot be reassigned to a different user. Subordinate id ranges recorded in `auto-subuid-map` are seeded into the subid files as well. If the import fails, userborn does not start and the user database is left untouched. Inspect `journalctl -u userborn-import-legacy.service`, fix or remove the legacy state, and switch again. The import can be skipped entirely with [`services.userborn.importLegacyState`](#opt-services.userborn.importLegacyState)` = false`.
 
 - The `newuidmap` and `newgidmap` security wrappers are now installed with `cap_setuid`/`cap_setgid` file capabilities instead of the setuid-root bit, matching shadow's `--with-fcaps` install mode and other major distributions. Rootless containers (podman, docker-rootless, unprivileged user namespaces) are unaffected. The only behavioural change is that mapping host uid 0 via `/etc/subuid` (which NixOS never configures by default) additionally requires `cap_setfcap`; users who explicitly grant uid 0 in a subuid range can restore the previous behaviour with `security.wrappers.newuidmap.capabilities = lib.mkForce "cap_setuid,cap_setfcap+ep";`.
diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
index 6da0c2ae424c..83c0e6c24515 100644
--- a/nixos/modules/services/networking/iwd.nix
+++ b/nixos/modules/services/networking/iwd.nix
@@ -11,21 +11,11 @@ let
     mkPackageOption
     mkIf
     mkOption
-    recursiveUpdate
-    optionalAttrs
     ;
 
   cfg = config.networking.wireless.iwd;
   ini = pkgs.formats.ini { };
-  defaults =
-    with config.networking.networkmanager;
-    optionalAttrs (enable && (wifi.backend == "iwd")) {
-      # without DefaultInterface, sometimes wlan0 simply goes AWOL with NetworkManager
-      # https://iwd.wiki.kernel.org/interface_lifecycle#interface_management_in_iwd
-      DriverQuirks.DefaultInterface = "?*";
-    };
-  configFile = ini.generate "main.conf" (recursiveUpdate defaults cfg.settings);
-
+  configFile = ini.generate "main.conf" cfg.settings;
 in
 {
   options.networking.wireless.iwd = {
