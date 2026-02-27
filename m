From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/27] nixos/kopia: switch policy management to declarative kopia policy import
Date: Fri, 27 Feb 2026 16:46:25 +0000
Message-ID: <494870.patch.df9b37ff3654@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870/commits/df9b37ff3654227fa8add5a9f6e2ed9289f33cfe
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactors the policy services to the structure discussed in PR comments
---
 .../modules/services/backup/kopia/helpers.nix |  28 --
 .../services/backup/kopia/policy-service.nix  | 263 +++++-------------
 .../backup/kopia/repository-service.nix       |   2 -
 .../backup/kopia/snapshot-service.nix         |   1 -
 .../services/backup/kopia/web-service.nix     |   1 -
 nixos/tests/kopia.nix                         |  22 +-
 6 files changed, 83 insertions(+), 234 deletions(-)
 delete mode 100644 nixos/modules/services/backup/kopia/helpers.nix

diff --git a/nixos/modules/services/backup/kopia/helpers.nix b/nixos/modules/services/backup/kopia/helpers.nix
deleted file mode 100644
index e3c92d89c91f..000000000000
--- a/nixos/modules/services/backup/kopia/helpers.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib }:
-{
-  hasPolicySet =
-    backup:
-    let
-      ret = backup.policy.retention;
-      files = backup.policy.files;
-      errors = backup.policy.errorHandling;
-    in
-    lib.any (v: v != null) [
-      ret.keep-latest
-      ret.keep-hourly
-      ret.keep-daily
-      ret.keep-weekly
-      ret.keep-monthly
-      ret.keep-annual
-      files.ignore-cache-dirs
-      files.max-file-size
-      files.one-file-system
-      errors.ignore-file-errors
-      errors.ignore-dir-errors
-      errors.ignore-unknown-types
-      backup.policy.compression
-      backup.policy.splitter
-    ]
-    || files.ignore != [ ]
-    || files.add-dot-ignore != [ ];
-}
diff --git a/nixos/modules/services/backup/kopia/policy-service.nix b/nixos/modules/services/backup/kopia/policy-service.nix
index 82c8f3b16a62..8d38a402766f 100644
--- a/nixos/modules/services/backup/kopia/policy-service.nix
+++ b/nixos/modules/services/backup/kopia/policy-service.nix
@@ -6,212 +6,91 @@
 }:
 let
   cfg = config.services.kopia;
-  helpers = import ./helpers.nix { inherit lib; };
 in
 {
   options.services.kopia.backups = lib.mkOption {
     type = lib.types.attrsOf (
       lib.types.submodule {
-        options.policy = {
-          retention = {
-            keep-latest = lib.mkOption {
-              type = with lib.types; nullOr ints.unsigned;
-              default = null;
-              description = "Number of latest snapshots to keep.";
-            };
-            keep-hourly = lib.mkOption {
-              type = with lib.types; nullOr ints.unsigned;
-              default = null;
-              description = "Number of hourly snapshots to keep.";
-            };
-            keep-daily = lib.mkOption {
-              type = with lib.types; nullOr ints.unsigned;
-              default = null;
-              description = "Number of daily snapshots to keep.";
-            };
-            keep-weekly = lib.mkOption {
-              type = with lib.types; nullOr ints.unsigned;
-              default = null;
-              description = "Number of weekly snapshots to keep.";
-            };
-            keep-monthly = lib.mkOption {
-              type = with lib.types; nullOr ints.unsigned;
-              default = null;
-              description = "Number of monthly snapshots to keep.";
-            };
-            keep-annual = lib.mkOption {
-              type = with lib.types; nullOr ints.unsigned;
-              default = null;
-              description = "Number of annual snapshots to keep.";
-            };
-          };
-
-          compression = lib.mkOption {
-            type =
-              with lib.types;
-              nullOr (enum [
-                "none"
-                "deflate-best-compression"
-                "deflate-best-speed"
-                "deflate-default"
-                "gzip"
-                "gzip-best-compression"
-                "gzip-best-speed"
-                "pgzip"
-                "pgzip-best-compression"
-                "pgzip-best-speed"
-                "s2-better"
-                "s2-default"
-                "s2-parallel-4"
-                "s2-parallel-8"
-                "zstd"
-                "zstd-better-compression"
-                "zstd-fastest"
-              ]);
-            default = null;
+        options.policies = {
+          entries = lib.mkOption {
+            type = lib.types.attrsOf (lib.types.attrsOf lib.types.anything);
+            default = { };
             description = ''
-              Compression algorithm for snapshots.
-              Run `kopia policy set --help` for the list of supported algorithms.
-            '';
-            example = "zstd";
-          };
+              Policy entries for this backup, keyed by kopia target specifier.
 
-          files = {
-            ignore = lib.mkOption {
-              type = lib.types.listOf lib.types.str;
-              default = [ ];
-              description = "List of glob patterns to ignore.";
-              example = [
-                "*.tmp"
-                "*.log"
-              ];
-            };
-            add-dot-ignore = lib.mkOption {
-              type = lib.types.listOf lib.types.str;
-              default = [ ];
-              description = "List of dot-ignore files to source ignore patterns from.";
-              example = [
-                ".gitignore"
-                ".kopiaignore"
-              ];
-            };
-            ignore-cache-dirs = lib.mkOption {
-              type = with lib.types; nullOr bool;
-              default = null;
-              description = "Whether to ignore cache directories.";
-            };
-            max-file-size = lib.mkOption {
-              type = with lib.types; nullOr ints.positive;
-              default = null;
-              description = "Maximum file size (in bytes) to include in backup.";
-            };
-            one-file-system = lib.mkOption {
-              type = with lib.types; nullOr bool;
-              default = null;
-              description = "Whether to stay within one filesystem when finding files.";
-            };
-          };
+              Targets use kopia's string format:
+              - `"(global)"`: the repository-wide global policy
+              - `"user@host:/path"`: policy for a specific snapshot path
+              - `"*@host"`, `"user@*"`: wildcard host or user patterns
 
-          errorHandling = {
-            ignore-file-errors = lib.mkOption {
-              type = with lib.types; nullOr bool;
-              default = null;
-              description = "Whether to ignore errors reading files.";
-            };
-            ignore-dir-errors = lib.mkOption {
-              type = with lib.types; nullOr bool;
-              default = null;
-              description = "Whether to ignore errors reading directories.";
-            };
-            ignore-unknown-types = lib.mkOption {
-              type = with lib.types; nullOr bool;
-              default = null;
-              description = "Whether to ignore unknown file types.";
-            };
+              Values are kopia policy objects in JSON format (camelCase field
+              names), passed verbatim to `kopia policy import`. Use
+              `kopia policy export` to inspect the format.
+
+              The resulting JSON file is written to the world-readable Nix
+              store; do not put secrets in policy `actions`.
+            '';
+            example = lib.literalExpression ''
+              {
+                "(global)" = {
+                  retention.keepDaily = 30;
+                  compression.compressorName = "zstd";
+                };
+              }
+            '';
           };
 
-          splitter = lib.mkOption {
-            type = with lib.types; nullOr str;
-            default = null;
-            description = "Splitter algorithm to use.";
+          declarative = lib.mkOption {
+            type = lib.types.bool;
+            default = false;
+            description = ''
+              Whether to delete all policies not defined by this module.
+              Passes `--delete-other-policies` to `kopia policy import`.
+            '';
           };
         };
       }
-
     );
   };
 
-  config =
-    let
-      mkPolicyArgs =
-        backup:
-        let
-          p = backup.policy;
-
-          mkArg =
-            flag: value:
-            lib.optional (value != null)
-              "--${flag}=${if lib.isBool value then lib.boolToString value else toString value}";
-
-          mkListArgs = flag: values: map (v: "--${flag}=${lib.escapeShellArg v}") values;
-        in
-        lib.concatLists [
-          (mkArg "keep-latest" p.retention.keep-latest)
-          (mkArg "keep-hourly" p.retention.keep-hourly)
-          (mkArg "keep-daily" p.retention.keep-daily)
-          (mkArg "keep-weekly" p.retention.keep-weekly)
-          (mkArg "keep-monthly" p.retention.keep-monthly)
-          (mkArg "keep-annual" p.retention.keep-annual)
-          (mkArg "compression" p.compression)
-          (mkArg "ignore-cache-dirs" p.files.ignore-cache-dirs)
-          (mkArg "max-file-size" p.files.max-file-size)
-          (mkArg "one-file-system" p.files.one-file-system)
-          (mkArg "ignore-file-errors" p.errorHandling.ignore-file-errors)
-          (mkArg "ignore-dir-errors" p.errorHandling.ignore-dir-errors)
-          (mkArg "ignore-unknown-types" p.errorHandling.ignore-unknown-types)
-          (mkArg "splitter" p.splitter)
-          (mkListArgs "add-ignore" p.files.ignore)
-          (mkListArgs "add-dot-ignore" p.files.add-dot-ignore)
-        ];
-    in
-    lib.mkIf (cfg.backups != { }) {
-      systemd.services = lib.mapAttrs' (
-        name: backup:
-        let
-          policyArgs = lib.concatStringsSep " " (mkPolicyArgs backup);
-          policyScript = ''
-            set -euo pipefail
-            export KOPIA_PASSWORD="$(cat ${lib.escapeShellArg backup.passwordFile})"
-
-            ${lib.concatMapStringsSep "\n" (path: ''
-              ${lib.getExe cfg.package} policy set ${lib.escapeShellArg path} ${policyArgs}
-            '') backup.paths}
-          '';
-        in
-        lib.nameValuePair "kopia-policy-${name}" {
-          description = "Kopia policy for ${name}";
-          requires = [ "kopia-repository-${name}.service" ];
-          after = [ "kopia-repository-${name}.service" ];
-          before = lib.mkIf (backup.paths != [ ]) [ "kopia-snapshot-${name}.service" ];
-          wantedBy = lib.mkIf (backup.paths != [ ]) [ "kopia-snapshot-${name}.service" ];
-          environment = {
-            KOPIA_CONFIG_PATH = "/var/lib/kopia/${name}/repository.config";
-          };
-          restartIfChanged = false;
-          serviceConfig = {
-            Type = "oneshot";
-            User = backup.user;
-            StateDirectory = "kopia/${name}";
-            PrivateTmp = true;
-            NoNewPrivileges = true;
-            ProtectSystem = "strict";
-            ReadWritePaths = [
-              "/var/lib/kopia/${name}"
-            ]
-            ++ lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
-          };
-          script = policyScript;
-        }
-      ) (lib.filterAttrs (_: b: helpers.hasPolicySet b) cfg.backups);
-    };
+  config = lib.mkIf (cfg.backups != { }) {
+    systemd.services = lib.mapAttrs' (
+      name: backup:
+      let
+        kopiaExe = lib.getExe cfg.package;
+        policyFile = pkgs.writeText "kopia-policy-${name}.json" (
+          builtins.toJSON backup.policies.entries
+        );
+      in
+      lib.nameValuePair "kopia-policy-${name}" {
+        description = "Kopia policy import for ${name}";
+        requires = [ "kopia-repository-${name}.service" ];
+        after = [ "kopia-repository-${name}.service" ];
+        wantedBy = [ "multi-user.target" ];
+        environment = {
+          KOPIA_CONFIG_PATH = "/var/lib/kopia/${name}/repository.config";
+        };
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+          User = backup.user;
+          StateDirectory = "kopia/${name}";
+          PrivateTmp = true;
+          NoNewPrivileges = true;
+          ProtectSystem = "strict";
+          ReadWritePaths = [
+            "/var/lib/kopia/${name}"
+          ]
+          ++ lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
+        };
+        script = ''
+          set -euo pipefail
+          export KOPIA_PASSWORD="$(cat ${lib.escapeShellArg backup.passwordFile})"
+          ${kopiaExe} policy import \
+            ${lib.optionalString backup.policies.declarative "--delete-other-policies"} \
+            --from-file=${policyFile}
+        '';
+      }
+    ) (lib.filterAttrs (_: backup: backup.policies.entries != { }) cfg.backups);
+  };
 }
diff --git a/nixos/modules/services/backup/kopia/repository-service.nix b/nixos/modules/services/backup/kopia/repository-service.nix
index 92fc230c99cd..a60f9d8c1ca6 100644
--- a/nixos/modules/services/backup/kopia/repository-service.nix
+++ b/nixos/modules/services/backup/kopia/repository-service.nix
@@ -6,8 +6,6 @@
 }:
 let
   cfg = config.services.kopia;
-  helpers = import ./helpers.nix { inherit lib; };
-
   filesystemSubmodule = lib.types.submodule {
     options = {
       path = lib.mkOption {
diff --git a/nixos/modules/services/backup/kopia/snapshot-service.nix b/nixos/modules/services/backup/kopia/snapshot-service.nix
index 5c5d2cb70c00..6a11f395f294 100644
--- a/nixos/modules/services/backup/kopia/snapshot-service.nix
+++ b/nixos/modules/services/backup/kopia/snapshot-service.nix
@@ -8,7 +8,6 @@
 let
   inherit (utils.systemdUtils.unitOptions) unitOption;
   cfg = config.services.kopia;
-  helpers = import ./helpers.nix { inherit lib; };
 in
 {
   options.services.kopia.backups = lib.mkOption {
diff --git a/nixos/modules/services/backup/kopia/web-service.nix b/nixos/modules/services/backup/kopia/web-service.nix
index 6828097bf0f3..982218507a14 100644
--- a/nixos/modules/services/backup/kopia/web-service.nix
+++ b/nixos/modules/services/backup/kopia/web-service.nix
@@ -6,7 +6,6 @@
 }:
 let
   cfg = config.services.kopia;
-  helpers = import ./helpers.nix { inherit lib; };
 in
 {
   options.services.kopia.backups = lib.mkOption {
diff --git a/nixos/tests/kopia.nix b/nixos/tests/kopia.nix
index 361a76e77d0b..cee3e87374d7 100644
--- a/nixos/tests/kopia.nix
+++ b/nixos/tests/kopia.nix
@@ -113,8 +113,10 @@ in
           inherit passwordFile;
           paths = [ "/opt" ];
           timerConfig = null;
-          policy.retention.keep-daily = 3;
-          policy.compression = "zstd";
+          policies.entries."(global)" = {
+            retention.keepDaily = 3;
+            compression.compressorName = "zstd";
+          };
         };
 
         # Test: web UI
@@ -202,23 +204,23 @@ in
           inherit passwordFile;
           paths = [ "/opt" ];
           timerConfig = null;
-          policy = {
+          policies.entries."(global)" = {
             retention = {
-              keep-daily = 7;
-              keep-weekly = 4;
-              keep-monthly = 6;
+              keepDaily = 7;
+              keepWeekly = 4;
+              keepMonthly = 6;
             };
-            compression = "zstd";
+            compression.compressorName = "zstd";
             files = {
               ignore = [
                 "*.tmp"
                 "*.log"
               ];
-              ignore-cache-dirs = true;
+              ignoreCacheDirs = true;
             };
             errorHandling = {
-              ignore-file-errors = true;
-              ignore-dir-errors = true;
+              ignoreFileErrors = true;
+              ignoreDirectoryErrors = true;
             };
           };
         };
