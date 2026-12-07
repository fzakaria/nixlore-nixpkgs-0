From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] Nixos/boot: make tmpfiles generation backend switchable
Date: Mon, 07 Dec 2026 12:51:03 +0000
Message-ID: <598753.patch.b0c356057ca5@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/b0c356057ca554047a81fe1b3a0d605261cca2eb
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/system/boot/systemd/tmpfiles.nix  | 124 ++++++++++--------
 nixos/modules/system/boot/systemd/user.nix    |   2 +-
 .../modules/system/boot/tmpfiles/tmpfiles.md  |  19 +++
 3 files changed, 88 insertions(+), 57 deletions(-)
 create mode 100644 nixos/modules/system/boot/tmpfiles/tmpfiles.md

diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
index 20c3fc23a9f1..8be0474e2496 100644
--- a/nixos/modules/system/boot/systemd/tmpfiles.nix
+++ b/nixos/modules/system/boot/systemd/tmpfiles.nix
@@ -11,6 +11,7 @@ let
   cfg = config.systemd.tmpfiles;
   initrdCfg = config.boot.initrd.systemd.tmpfiles;
   systemd = config.systemd.package;
+  enabled = config.boot.tmpfiles.systemd.enable;
 
   attrsWith' =
     placeholder: elemType:
@@ -147,7 +148,17 @@ let
   mkRuleFileContent = paths: concatStrings (pathsToRules paths);
 in
 {
+  meta.doc = ../tmpfiles/tmpfiles.md;
   options = {
+    boot.tmpfiles.systemd.enable = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether to enable systemd-tmpfiles for managing volatile and temporary
+        files and directories.
+      '';
+    };
+
     systemd.tmpfiles.rules = mkOption {
       type = types.listOf types.str;
       default = [ ];
@@ -229,7 +240,7 @@ in
         ) cfg.settings
       ));
 
-    systemd.additionalUpstreamSystemUnits = [
+    systemd.additionalUpstreamSystemUnits = optionals enabled [
       "systemd-tmpfiles-clean.service"
       "systemd-tmpfiles-clean.timer"
       "systemd-tmpfiles-setup-dev-early.service"
@@ -237,7 +248,7 @@ in
       "systemd-tmpfiles-setup.service"
     ];
 
-    systemd.additionalUpstreamUserUnits = [
+    systemd.additionalUpstreamUserUnits = optionals enabled [
       "systemd-tmpfiles-clean.service"
       "systemd-tmpfiles-clean.timer"
       "systemd-tmpfiles-setup.service"
@@ -252,7 +263,7 @@ in
     # once at boot time.
     #
     # Keep this aligned with the upstream `systemd-tmpfiles-setup.service` unit.
-    systemd.services."systemd-tmpfiles-resetup" = {
+    systemd.services."systemd-tmpfiles-resetup" = mkIf enabled {
       description = "Re-setup tmpfiles on a system that is already running.";
 
       requiredBy = [ "sysinit-reactivation.target" ];
@@ -273,7 +284,7 @@ in
       serviceConfig = {
         Type = "oneshot";
         RemainAfterExit = true;
-        ExecStart = "systemd-tmpfiles --create --remove --exclude-prefix=/dev";
+        ExecStart = "${systemd}/bin/systemd-tmpfiles --create --remove --exclude-prefix=/dev";
         SuccessExitStatus = "DATAERR CANTCREAT";
         ImportCredential = [
           "tmpfiles.*"
@@ -360,63 +371,64 @@ in
       "R! /etc/shadow.lock                   -    -    -    - -"
     ];
 
-    boot.initrd.systemd = {
-      additionalUpstreamUnits = [
-        "systemd-tmpfiles-setup-dev-early.service"
-        "systemd-tmpfiles-setup-dev.service"
-        "systemd-tmpfiles-setup.service"
-      ];
+    boot.initrd.systemd = mkMerge [
+      (mkIf (initrdCfg.settings != { }) {
+        contents."/etc/tmpfiles.d".source = pkgs.linkFarm "initrd-tmpfiles.d" (
+          mapAttrsToList (name: paths: {
+            name = "${name}.conf";
+            path = pkgs.writeText "${name}.conf" (mkRuleFileContent paths);
+          }) initrdCfg.settings
+        );
+      })
 
-      # override to exclude the prefix /sysroot, because it is not necessarily set up when the unit starts
-      services.systemd-tmpfiles-setup.serviceConfig = {
-        ExecStart = [
-          ""
-          "systemd-tmpfiles --create --remove --boot --exclude-prefix=/dev --exclude-prefix=/sysroot"
+      (mkIf enabled {
+        additionalUpstreamUnits = [
+          "systemd-tmpfiles-setup-dev-early.service"
+          "systemd-tmpfiles-setup-dev.service"
+          "systemd-tmpfiles-setup.service"
         ];
-      };
 
-      # sets up files under the prefix /sysroot, after the hierarchy is available and before nixos activation
-      services.systemd-tmpfiles-setup-sysroot = {
-        description = "Create Volatile Files and Directories in the Real Root";
-        after = [ "initrd-fs.target" ];
-        before = [
-          "initrd.target"
-          "shutdown.target"
-          "initrd-switch-root.target"
-        ];
-        conflicts = [
-          "shutdown.target"
-          "initrd-switch-root.target"
-        ];
-        wantedBy = [ "initrd.target" ];
-        serviceConfig = {
-          Type = "oneshot";
-          RemainAfterExit = true;
-          ExecStart = "systemd-tmpfiles --create --remove --boot --exclude-prefix=/dev --prefix=/sysroot";
-          SuccessExitStatus = [ "DATAERR CANTCREAT" ];
-          ImportCredential = [
-            "tmpfiles.*"
-            "login.motd"
-            "login.issue"
-            "network.hosts"
-            "ssh.authorized_keys.root"
+        # override to exclude the prefix /sysroot, because it is not necessarily set up when the unit starts
+        services.systemd-tmpfiles-setup.serviceConfig = {
+          ExecStart = [
+            ""
+            "${systemd}/bin/systemd-tmpfiles --create --remove --boot --exclude-prefix=/dev --exclude-prefix=/sysroot"
           ];
         };
-        unitConfig = {
-          DefaultDependencies = false;
-          RefuseManualStop = true;
-        };
 
-      };
-
-      contents."/etc/tmpfiles.d" = mkIf (initrdCfg.settings != { }) {
-        source = pkgs.linkFarm "initrd-tmpfiles.d" (
-          mapAttrsToList (name: paths: {
-            name = "${name}.conf";
-            path = pkgs.writeText "${name}.conf" (mkRuleFileContent paths);
-          }) initrdCfg.settings
-        );
-      };
-    };
+        # sets up files under the prefix /sysroot, after the hierarchy is available and before nixos activation
+        services.systemd-tmpfiles-setup-sysroot = {
+          description = "Create Volatile Files and Directories in the Real Root";
+          after = [ "initrd-fs.target" ];
+          before = [
+            "initrd.target"
+            "shutdown.target"
+            "initrd-switch-root.target"
+          ];
+          conflicts = [
+            "shutdown.target"
+            "initrd-switch-root.target"
+          ];
+          wantedBy = [ "initrd.target" ];
+          serviceConfig = {
+            Type = "oneshot";
+            RemainAfterExit = true;
+            ExecStart = "${systemd}/bin/systemd-tmpfiles --create --remove --boot --exclude-prefix=/dev --prefix=/sysroot";
+            SuccessExitStatus = [ "DATAERR CANTCREAT" ];
+            ImportCredential = [
+              "tmpfiles.*"
+              "login.motd"
+              "login.issue"
+              "network.hosts"
+              "ssh.authorized_keys.root"
+            ];
+          };
+          unitConfig = {
+            DefaultDependencies = false;
+            RefuseManualStop = true;
+          };
+        };
+      })
+    ];
   };
 }
diff --git a/nixos/modules/system/boot/systemd/user.nix b/nixos/modules/system/boot/systemd/user.nix
index 4f5706c911f1..9961c36a5301 100644
--- a/nixos/modules/system/boot/systemd/user.nix
+++ b/nixos/modules/system/boot/systemd/user.nix
@@ -299,7 +299,7 @@ in
       });
     }) cfg.tmpfiles.users;
 
-    system.userActivationScripts.tmpfiles = ''
+    system.userActivationScripts.tmpfiles = lib.mkIf cfg.tmpfiles.enable ''
       ${config.systemd.package}/bin/systemd-tmpfiles --user --create --remove
     '';
   };
diff --git a/nixos/modules/system/boot/tmpfiles/tmpfiles.md b/nixos/modules/system/boot/tmpfiles/tmpfiles.md
new file mode 100644
index 000000000000..7d460275d943
--- /dev/null
+++ b/nixos/modules/system/boot/tmpfiles/tmpfiles.md
@@ -0,0 +1,19 @@
+# Tmpfiles {#module-boot-tmpfiles-backends}
+
+The option
+
+```
+boot.tmpfiles.<name>.enable = true;
+```
+
+controls the used backend for tmpfile generation. This makes it possible to plug in and operate custom temporary file generators.
+
+## Examples {#module-boot-tmpfiles-backends-examples}
+
+```nix
+{
+  boot.tmpfiles.seedfiles.enable = true;
+}
+```
+
+As a result, the generation of temporary files would be handled by seed files.
