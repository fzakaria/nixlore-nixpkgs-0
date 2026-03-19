From: "ak2k" <19240940+ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/litestream: fix permissions for v0.5.x
Date: Thu, 19 Mar 2026 05:37:22 +0000
Message-ID: <501224.patch.1c6212e7d4c1@nixpkgs.nixlore.dev>
In-Reply-To: <501224@nixpkgs.nixlore.dev>
References: <501224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501224/commits/1c6212e7d4c112fbbc36f14d414b52f37cd6b68c
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Litestream 0.5.x needs write access to the database (for the
_litestream_seq table). Replace the ExecStartPost chmod script with:

- tmpfiles rules to pre-create directories with correct group access
- ExecStartPre on grafana to pre-create the database in WAL mode
- UMask override so grafana creates group-writable files
- ExecStartPre on litestream to chmod the database files

Also add journalctl sync wait before disaster recovery to ensure
replication has completed, and secret_key (required in NixOS 26.05).
---
 nixos/tests/litestream.nix | 61 ++++++++++++++++++++------------------
 1 file changed, 32 insertions(+), 29 deletions(-)

diff --git a/nixos/tests/litestream.nix b/nixos/tests/litestream.nix
index b610c334ec01..bf471f1881fa 100644
--- a/nixos/tests/litestream.nix
+++ b/nixos/tests/litestream.nix
@@ -1,4 +1,7 @@
-{ pkgs, ... }:
+{ pkgs, lib, ... }:
+let
+  dbPath = "/var/lib/grafana/data/grafana.db";
+in
 {
   name = "litestream";
   meta = with pkgs.lib.maintainers; {
@@ -13,7 +16,7 @@
         settings = {
           dbs = [
             {
-              path = "/var/lib/grafana/data/grafana.db";
+              path = dbPath;
               replicas = [
                 {
                   url = "sftp://foo:bar@127.0.0.1:22/home/foo/grafana";
@@ -23,26 +26,22 @@
           ];
         };
       };
-      systemd.services.grafana.serviceConfig.ExecStartPost =
-        "+"
-        + pkgs.writeShellScript "grant-grafana-permissions" ''
-          timeout=10
-
-          while [ ! -f /var/lib/grafana/data/grafana.db ];
-          do
-            if [ "$timeout" == 0 ]; then
-              echo "ERROR: Timeout while waiting for /var/lib/grafana/data/grafana.db."
-              exit 1
-            fi
-
-            sleep 1
-
-            ((timeout--))
-          done
-
-          find /var/lib/grafana -type d -exec chmod -v 775 {} \;
-          find /var/lib/grafana -type f -exec chmod -v 660 {} \;
-        '';
+      # Allow grafana group to traverse home dir and access data dir
+      systemd.tmpfiles.rules = [
+        "d /var/lib/grafana 0750 grafana grafana -"
+        "d /var/lib/grafana/data 2770 grafana grafana -"
+      ];
+      systemd.services.grafana.serviceConfig = {
+        # Pre-create the database in WAL mode (idempotent)
+        ExecStartPre = lib.mkAfter "+${pkgs.sqlite}/bin/sqlite3 ${dbPath} 'PRAGMA journal_mode=WAL;'";
+        # Make grafana create files as group-writable (litestream needs write access)
+        UMask = lib.mkForce "0007";
+      };
+      systemd.services.litestream = {
+        after = [ "grafana.service" ];
+        requires = [ "grafana.service" ];
+        serviceConfig.ExecStartPre = "+/bin/sh -c 'chmod g+rw ${dbPath}*'";
+      };
       services.openssh = {
         enable = true;
         allowSFTP = true;
@@ -69,7 +68,7 @@
 
           database = {
             type = "sqlite3";
-            path = "/var/lib/grafana/data/grafana.db";
+            path = dbPath;
             wal = true;
           };
         };
@@ -92,17 +91,21 @@
           "confirmNew": "newpass"
         }' http://admin:admin@127.0.0.1:3000/api/user/password
     """)
+    # Wait for litestream to sync the password change to the replica
+    machine.wait_until_succeeds(
+        "journalctl -u litestream -o cat | grep -q 'compaction complete'"
+    )
     # https://litestream.io/guides/systemd/#simulating-a-disaster
     machine.systemctl("stop litestream.service")
     machine.succeed(
-        "rm -f /var/lib/grafana/data/grafana.db "
-        "/var/lib/grafana/data/grafana.db-shm "
-        "/var/lib/grafana/data/grafana.db-wal"
+        "rm -f ${dbPath} "
+        "${dbPath}-shm "
+        "${dbPath}-wal"
     )
     machine.succeed(
-        "litestream restore /var/lib/grafana/data/grafana.db "
-        "&& chown grafana:grafana /var/lib/grafana/data/grafana.db "
-        "&& chmod 660 /var/lib/grafana/data/grafana.db"
+        "litestream restore ${dbPath} "
+        "&& chown grafana:grafana ${dbPath} "
+        "&& chmod 660 ${dbPath}"
     )
     machine.systemctl("restart grafana.service")
     machine.wait_for_open_port(3000)
