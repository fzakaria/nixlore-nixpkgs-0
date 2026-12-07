From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zfs: restrict import restart policy to stage 2
Date: Mon, 07 Dec 2026 15:28:47 +0000
Message-ID: <598802.patch.6f43dcf62672@nixpkgs.nixlore.dev>
In-Reply-To: <598802@nixpkgs.nixlore.dev>
References: <598802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598802/commits/6f43dcf626721129f4bce34984981472bc3e624c
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenAI GPT-6.2 Sol in omp/19.4.6
---
 nixos/modules/tasks/filesystems/zfs.nix | 28 ++++++++++++++-----------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 60408e81fe47..f2ecde738499 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -156,7 +156,7 @@ let
       force,
       prefix ? "",
     }:
-    lib.nameValuePair "zfs-import-${pool}" {
+    {
       description = "Import ZFS pool \"${pool}\"";
       wants = lib.optional (config.boot.initrd.clevis.useTang) "network-online.target";
       after = [
@@ -175,10 +175,6 @@ let
         "zfs-import.target"
       ];
       conflicts = [ "shutdown.target" ];
-      # restarting has no effect, but tears down .mount units needlessly, which
-      # can propagate into .scope units which subsequently logs out users and
-      # disrupts desktop session
-      restartIfChanged = false;
       unitConfig = {
         DefaultDependencies = "no";
       };
@@ -745,12 +741,12 @@ in
           services = lib.listToAttrs (
             map (
               pool:
-              createImportService {
+              lib.nameValuePair "zfs-import-${pool}" (createImportService {
                 inherit pool;
                 systemd = config.boot.initrd.systemd.package;
                 force = cfgZfs.forceImportRoot;
                 prefix = "/sysroot";
-              }
+              })
             ) rootPools
           );
           targets.zfs-import.wantedBy = [ "zfs.target" ];
@@ -858,11 +854,19 @@ in
         let
           createImportService' =
             pool:
-            createImportService {
-              inherit pool;
-              systemd = config.systemd.package;
-              force = cfgZfs.forceImportAll;
-            };
+            lib.nameValuePair "zfs-import-${pool}" (
+              createImportService {
+                inherit pool;
+                systemd = config.systemd.package;
+                force = cfgZfs.forceImportAll;
+              }
+              // {
+                # restarting has no effect, but tears down .mount units needlessly, which
+                # can propagate into .scope units which subsequently logs out users and
+                # disrupts desktop session
+                restartIfChanged = false;
+              }
+            );
 
           # This forces a sync of any ZFS pools prior to poweroff, even if they're set
           # to sync=disabled.
