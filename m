From: "LRFLEW" <LRFLEW@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/restic: Add noCache option to backups
Date: Wed, 26 Aug 2026 02:10:56 +0000
Message-ID: <556595.patch.2495df39437e@nixpkgs.nixlore.dev>
In-Reply-To: <556595@nixpkgs.nixlore.dev>
References: <556595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556595/commits/2495df39437eca502cfb0853f5f9198c4cd45b26
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/restic.nix | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index 8344fc84246a..e95102044520 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -318,6 +318,14 @@ in
               '';
               example = 0.1;
             };
+
+            noCache = lib.mkOption {
+              type = lib.types.bool;
+              default = false;
+              description = ''
+                Disables local caching of repository data. May improve performance for local repositories.
+              '';
+            };
           };
         }
       )
@@ -398,7 +406,8 @@ in
           "--what='sleep'"
           "--why=${lib.escapeShellArg "Scheduled backup ${name}"} "
         ];
-        resticCmd = "${lib.optionalString backup.inhibitsSleep inhibitCmd}${lib.getExe backup.package}${extraOptions}";
+        cacheFlag = lib.optionalString backup.noCache " --no-cache";
+        resticCmd = "${lib.optionalString backup.inhibitsSleep inhibitCmd}${lib.getExe backup.package}${extraOptions}${cacheFlag}";
         excludeFlags = lib.optional (
           backup.exclude != [ ]
         ) "--exclude-file=${pkgs.writeText "exclude-patterns" (lib.concatStringsSep "\n" backup.exclude)}";
@@ -422,12 +431,14 @@ in
       lib.nameValuePair "restic-backups-${name}" (
         {
           environment = {
-            # not %C, because that wouldn't work in the wrapper script
-            RESTIC_CACHE_DIR = "/var/cache/restic-backups-${name}";
             RESTIC_PASSWORD_FILE = backup.passwordFile;
             RESTIC_REPOSITORY = backup.repository;
             RESTIC_REPOSITORY_FILE = backup.repositoryFile;
           }
+          // lib.optionalAttrs (!backup.noCache) {
+            # not %C, because that wouldn't work in the wrapper script
+            RESTIC_CACHE_DIR = "/var/cache/restic-backups-${name}";
+          }
           // lib.optionalAttrs (backup.rcloneOptions != null) (
             lib.mapAttrs' (
               name: value: lib.nameValuePair (rcloneAttrToOpt name) (toRcloneVal value)
@@ -464,9 +475,11 @@ in
               ++ checkCmd;
             User = backup.user;
             RuntimeDirectory = "restic-backups-${name}";
+            PrivateTmp = true;
+          }
+          // lib.optionalAttrs (!backup.noCache) {
             CacheDirectory = "restic-backups-${name}";
             CacheDirectoryMode = "0700";
-            PrivateTmp = true;
           }
           // lib.optionalAttrs (backup.environmentFile != null) {
             EnvironmentFile = backup.environmentFile;
@@ -514,7 +527,8 @@ in
       name: backup:
       let
         extraOptions = lib.concatMapStrings (arg: " -o ${arg}") backup.extraOptions;
-        resticCmd = "${lib.getExe backup.package}${extraOptions}";
+        cacheFlag = lib.optionalString backup.noCache " --no-cache";
+        resticCmd = "${lib.getExe backup.package}${extraOptions}${cacheFlag}";
       in
       pkgs.writeShellScriptBin "restic-${name}" ''
         set -a  # automatically export variables
