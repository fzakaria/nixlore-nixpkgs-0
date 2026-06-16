From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zfs: add option exportAllByShutdown
Date: Tue, 16 Jun 2026 11:08:16 +0000
Message-ID: <532284.patch.5dae8b52a73a@nixpkgs.nixlore.dev>
In-Reply-To: <532284@nixpkgs.nixlore.dev>
References: <532284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532284/commits/5dae8b52a73a02df44cca40333f10faa488ad35e
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Haiku 4.5: GitHub Copilot (for review suggestions)
---
 nixos/modules/tasks/filesystems/zfs.nix | 47 ++++++++++++++++++++++++-
 1 file changed, 46 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 91df1388a191..0f6bb293c54f 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -382,6 +382,18 @@ in
         '';
       };
 
+      exportAllByShutdown = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Export all ZFS pool(s) before shutting down.
+
+          This allows other systems OS to import the ZFS pools
+          after NixOS's clean shutdown.
+          It requires all datasets to be unmounted before shutdown.
+        '';
+      };
+
       requestEncryptionCredentials = lib.mkOption {
         type = lib.types.either lib.types.bool (lib.types.listOf lib.types.str);
         default = true;
@@ -917,7 +929,10 @@ in
             lib.nameValuePair "zfs-sync-${pool}" {
               description = "Sync ZFS pool \"${pool}\"";
               wantedBy = [ "shutdown.target" ];
-              before = [ "final.target" ];
+              before = [
+                "zfs-export-${pool}.service"
+                "final.target"
+              ];
               unitConfig = {
                 DefaultDependencies = false;
               };
@@ -930,6 +945,35 @@ in
               '';
             };
 
+          # Export ZFS pools prior to poweroff
+          createExportService =
+            pool:
+            lib.nameValuePair "zfs-export-${pool}" {
+              description = "Export ZFS pool \"${pool}\"";
+              wantedBy = [ "shutdown.target" ];
+              before = [
+                "final.target"
+              ];
+              after = [
+                "zfs-sync-${pool}.service"
+              ];
+              unitConfig = {
+                DefaultDependencies = false;
+              };
+              serviceConfig = {
+                Type = "oneshot";
+                RemainAfterExit = true;
+                StandardOutput = "journal";
+                StandardError = "journal";
+              };
+              script = ''
+                ${cfgZfs.package}/sbin/zfs export "${pool}" || {
+                  # Tolerate and inform failed `zfs export`
+                  echo "Warning: Failed to export pool ${pool}. Some datasets may still be mounted." >&2
+                }
+              '';
+            };
+
           createZfsService =
             serv:
             lib.nameValuePair serv {
@@ -941,6 +985,7 @@ in
         lib.listToAttrs (
           map createImportService' dataPools
           ++ map createSyncService allPools
+          ++ lib.optionals cfgZfs.exportAllByShutdown (map createExportService allPools)
           ++ map createZfsService [
             "zfs-mount"
             "zfs-share"
