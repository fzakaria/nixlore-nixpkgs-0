From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/prometheus-exporters/fail2ban: use socket group to access socket
Date: Wed, 26 Aug 2026 11:50:03 +0000
Message-ID: <556710.patch.5eb437789ff2@nixpkgs.nixlore.dev>
In-Reply-To: <556710@nixpkgs.nixlore.dev>
References: <556710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556710/commits/5eb437789ff26bf020a7c6894a5c26f96bd93169
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 .../monitoring/prometheus/exporters.nix       | 25 -------------------
 .../prometheus/exporters/fail2ban.nix         |  5 ++--
 nixos/tests/prometheus-exporters.nix          |  1 -
 4 files changed, 5 insertions(+), 28 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index bf43480d00dd..e9fac40696a9 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -282,6 +282,8 @@
 
 - `services.fail2ban` now supports systemd socket activation via `fail2ban.socket`. The socket is owned by a system group `fail2ban` with mode `0660` (previously owned by the `root` group and had mode `0600`).
 
+- `services.prometheus.exporters.fail2ban` now runs as `DynamicUser` instead of the `fail2ban-exporter` user.
+
 - Enabling [`services.userborn`](#opt-services.userborn.enable) on a system that was previously managed by the default `update-users-groups.pl` script now imports the legacy state from `/var/lib/nixos/` on the first switch. Locked stub entries are added to `/etc/passwd` and `/etc/group` for every name recorded in `uid-map`/`gid-map` that no longer has a live entry, so a previously-used UID/GID cannot be reassigned to a different user. Subordinate id ranges recorded in `auto-subuid-map` are seeded into the subid files as well. If the import fails, userborn does not start and the user database is left untouched. Inspect `journalctl -u userborn-import-legacy.service`, fix or remove the legacy state, and switch again. The import can be skipped entirely with [`services.userborn.importLegacyState`](#opt-services.userborn.importLegacyState)` = false`.
 
 - The `newuidmap` and `newgidmap` security wrappers are now installed with `cap_setuid`/`cap_setgid` file capabilities instead of the setuid-root bit, matching shadow's `--with-fcaps` install mode and other major distributions. Rootless containers (podman, docker-rootless, unprivileged user namespaces) are unaffected. The only behavioural change is that mapping host uid 0 via `/etc/subuid` (which NixOS never configures by default) additionally requires `cap_setfcap`; users who explicitly grant uid 0 in a subuid range can restore the previous behaviour with `security.wrappers.newuidmap.capabilities = lib.mkForce "cap_setuid,cap_setfcap+ep";`.
diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 8748745256e1..60322a3f6b70 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -345,31 +345,6 @@ let
       services.udev.extraRules = mkIf (name == "smartctl") ''
         ACTION=="add", SUBSYSTEM=="nvme", KERNEL=="nvme[0-9]*", RUN+="${pkgs.acl}/bin/setfacl -m g:smartctl-exporter-access:rw /dev/$kernel"
       '';
-      systemd.services.prometheus-fail2ban-exporter-setup =
-        mkIf (config.services.fail2ban.enable && name == "fail2ban")
-          {
-            description = "Set fail2ban socket ACLs";
-            after = [ "fail2ban.service" ];
-            requires = [ "fail2ban.service" ];
-            before = [ "prometheus-fail2ban-exporter.service" ];
-            wantedBy = [ "prometheus-fail2ban-exporter.service" ];
-            path = [
-              pkgs.acl
-              pkgs.coreutils
-            ];
-            script = ''
-              while [ ! -S ${conf.fail2banSocket} ]; do
-                sleep 0.1
-              done
-
-              setfacl -m u:${conf.user}:x $(dirname ${conf.fail2banSocket})
-              setfacl -m u:${conf.user}:rwx ${conf.fail2banSocket}
-            '';
-            serviceConfig = {
-              Type = "oneshot";
-              User = "root";
-            };
-          };
       networking.firewall.extraCommands = mkIf (conf.openFirewall && !nftables) (concatStrings [
         "ip46tables -A nixos-fw ${conf.firewallFilter} "
         "-m comment --comment ${name}-exporter -j nixos-fw-accept"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/fail2ban.nix b/nixos/modules/services/monitoring/prometheus/exporters/fail2ban.nix
index 8e86ccb79605..60bc25f88e2f 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/fail2ban.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/fail2ban.nix
@@ -59,9 +59,10 @@ in
   ];
 
   serviceOpts = {
-    requires = mkIf config.services.fail2ban.enable [ "prometheus-fail2ban-exporter-setup.service" ];
     serviceConfig = {
-      DynamicUser = false;
+      SupplementaryGroups = [
+        config.systemd.sockets.fail2ban.socketConfig.SocketGroup
+      ];
       ExecStart = ''
         ${getExe pkgs.prometheus-fail2ban-exporter} \
           ${optionalString cfg.exitOnError ''--collector.f2b.exit-on-socket-connection-error \''}
diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index e6d47c45ccc9..075ec023b109 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -474,7 +474,6 @@ let
     fail2ban =
       { ... }:
       {
-        testBackend = "nodes"; # setfacl
         exporterConfig = {
           enable = true;
           exitOnError = true;
