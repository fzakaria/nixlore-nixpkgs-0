From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/fail2ban: add `fail2ban` group for socket access
Date: Wed, 26 Aug 2026 11:50:02 +0000
Message-ID: <556710.patch.6960e2c3acd8@nixpkgs.nixlore.dev>
In-Reply-To: <556710@nixpkgs.nixlore.dev>
References: <556710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556710/commits/6960e2c3acd89725a11eadfde7bfeaf603eb888d
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 +-
 nixos/modules/services/security/fail2ban.nix      | 8 +++++++-
 nixos/tests/fail2ban.nix                          | 3 +++
 3 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index c70887a5514a..bf43480d00dd 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -280,7 +280,7 @@
 
 - `services.gitlab.registry` now uses PostgreSQL as database storage for new installations and supports old installations that use the filesystem as metadata storage. It creates the required PostgreSQL database and user. Users can manually migrate their filesystem based metadata storage. See [GitLab Container Registry Migration to database metadata store](#module-services-gitlab-registry-database-migration).
 
-- `services.fail2ban` now supports systemd socket activation via `fail2ban.socket`
+- `services.fail2ban` now supports systemd socket activation via `fail2ban.socket`. The socket is owned by a system group `fail2ban` with mode `0660` (previously owned by the `root` group and had mode `0600`).
 
 - Enabling [`services.userborn`](#opt-services.userborn.enable) on a system that was previously managed by the default `update-users-groups.pl` script now imports the legacy state from `/var/lib/nixos/` on the first switch. Locked stub entries are added to `/etc/passwd` and `/etc/group` for every name recorded in `uid-map`/`gid-map` that no longer has a live entry, so a previously-used UID/GID cannot be reassigned to a different user. Subordinate id ranges recorded in `auto-subuid-map` are seeded into the subid files as well. If the import fails, userborn does not start and the user database is left untouched. Inspect `journalctl -u userborn-import-legacy.service`, fix or remove the legacy state, and switch again. The import can be skipped entirely with [`services.userborn.importLegacyState`](#opt-services.userborn.importLegacyState)` = false`.
 
diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
index 7ab1f4fa49e1..0d4ebc3dd956 100644
--- a/nixos/modules/services/security/fail2ban.nix
+++ b/nixos/modules/services/security/fail2ban.nix
@@ -400,7 +400,7 @@ in
         # Security
         NoNewPrivileges = true;
         # Directory
-        RuntimeDirectoryMode = "0750";
+        RuntimeDirectoryMode = "0755";
         StateDirectoryMode = "0750";
         # Sandboxing
         ProtectSystem = "strict";
@@ -423,8 +423,14 @@ in
         ""
         cfg.daemonSettings.Definition.socket
       ];
+      socketConfig = {
+        SocketGroup = "fail2ban";
+        SocketMode = "0660";
+      };
     };
 
+    users.groups.fail2ban = { };
+
     # Defaults for the daemon settings
     services.fail2ban.daemonSettings.Definition = {
       logtarget = lib.mkDefault "SYSLOG";
diff --git a/nixos/tests/fail2ban.nix b/nixos/tests/fail2ban.nix
index 934319a3939a..2e2accb04e88 100644
--- a/nixos/tests/fail2ban.nix
+++ b/nixos/tests/fail2ban.nix
@@ -37,6 +37,9 @@
     serverVersion = machine.succeed("fail2ban-server -V").rstrip()
     t.assertEqual(serverVersion, "${pkgs.fail2ban.version}")
 
+    # Verify that the socket is reachable via the fail2ban group
+    machine.succeed("sudo -u nobody -g fail2ban fail2ban-client ping")
+
     # Verify that fail2ban-client can communicate with the server
     machine.succeed("fail2ban-client ping")
 
