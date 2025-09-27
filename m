From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/loader: introduce option loadDeviceTree
Date: Sat, 27 Sep 2025 07:44:07 +0000
Message-ID: <446563.patch.dffee5f0be06@nixpkgs.nixlore.dev>
In-Reply-To: <446563@nixpkgs.nixlore.dev>
References: <446563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446563/commits/dffee5f0be06d4fffaa67c4223165ceea1cb2cd0
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename `boot.loader.systemd-boot.installDeviceTree`
to `boot.loader.loadDeviceTree`. This option provides
generic support for loading device trees.
---
 .../generic-extlinux-compatible/default.nix   |  2 +-
 nixos/modules/system/boot/loader/loader.nix   | 36 +++++++++++++++----
 .../boot/loader/systemd-boot/systemd-boot.nix | 31 ++++++++--------
 nixos/tests/systemd-boot.nix                  |  2 +-
 4 files changed, 45 insertions(+), 26 deletions(-)

diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
index 41c4ba88996e..3b4f94b7829a 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
@@ -106,7 +106,7 @@ in
     let
       builderArgs =
         "-g ${toString cfg.configurationLimit} -t ${timeoutStr}"
-        + lib.optionalString (dtCfg.name != null) " -n ${dtCfg.name}"
+        + lib.optionalString config.boot.loader.loadDeviceTree " -n ${dtCfg.name}"
         + lib.optionalString (!cfg.useGenerationDeviceTree) " -r";
       installBootLoader = pkgs.writeScript "install-extlinux-conf.sh" (
         ''
diff --git a/nixos/modules/system/boot/loader/loader.nix b/nixos/modules/system/boot/loader/loader.nix
index bc876ff8f804..edd1b5dfcb21 100644
--- a/nixos/modules/system/boot/loader/loader.nix
+++ b/nixos/modules/system/boot/loader/loader.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ config, lib, ... }:
 
 with lib;
 
@@ -9,12 +9,34 @@ with lib;
   ];
 
   options = {
-    boot.loader.timeout = mkOption {
-      default = 5;
-      type = types.nullOr types.int;
-      description = ''
-        Timeout (in seconds) until loader boots the default menu item. Use null if the loader menu should be displayed indefinitely.
-      '';
+    boot.loader = {
+      timeout = mkOption {
+        default = 5;
+        type = types.nullOr types.int;
+        description = ''
+          Timeout (in seconds) until loader boots the default menu item. Use null if the loader menu should be displayed indefinitely.
+        '';
+      };
+      loadDeviceTree = mkOption {
+        default = with config.hardware.deviceTree; enable && name != null;
+        defaultText = ''with config.hardware.deviceTree; enable && name != null'';
+        description = ''
+          Load the devicetree blob specified by `config.hardware.deviceTree.name`
+          and instruct bootloader to pass this DTB to linux.
+        '';
+      };
     };
   };
+
+  config = {
+    assertions = [
+      {
+        assertion =
+          config.boot.loader.loadDeviceTree
+          -> config.hardware.deviceTree.enable
+          -> config.hardware.deviceTree.name != null;
+        message = "Cannot load devicetree without 'config.hardware.deviceTree.enable' enabled and 'config.hardware.deviceTree.name' set";
+      }
+    ];
+  };
 }
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 035462d10402..a00d11aaf2da 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -161,6 +161,19 @@ in
       ]
       (config: lib.strings.removeSuffix ".conf" config.boot.loader.systemd-boot.netbootxyz.entryFilename)
     )
+    (mkRenamedOptionModule
+      [
+        "boot"
+        "loader"
+        "systemd-boot"
+        "installDeviceTree"
+      ]
+      [
+        "boot"
+        "loader"
+        "loadDeviceTree"
+      ]
+    )
   ];
 
   options.boot.loader.systemd-boot = {
@@ -244,15 +257,6 @@ in
       '';
     };
 
-    installDeviceTree = mkOption {
-      default = with config.hardware.deviceTree; enable && name != null;
-      defaultText = ''with config.hardware.deviceTree; enable && name != null'';
-      description = ''
-        Install the devicetree blob specified by `config.hardware.deviceTree.name`
-        to the ESP and instruct systemd-boot to pass this DTB to linux.
-      '';
-    };
-
     extraInstallCommands = mkOption {
       default = "";
       example = ''
@@ -535,13 +539,6 @@ in
         assertion = (config.boot.kernelPackages.kernel.features or { efiBootStub = true; }) ? efiBootStub;
         message = "This kernel does not support the EFI boot stub";
       }
-      {
-        assertion =
-          cfg.installDeviceTree
-          -> config.hardware.deviceTree.enable
-          -> config.hardware.deviceTree.name != null;
-        message = "Cannot install devicetree without 'config.hardware.deviceTree.enable' enabled and 'config.hardware.deviceTree.name' set";
-      }
     ]
     ++ concatMap (filename: [
       {
@@ -626,7 +623,7 @@ in
 
     boot.bootspec.extensions."org.nixos.systemd-boot" = {
       inherit (config.boot.loader.systemd-boot) sortKey;
-      devicetree = lib.mkIf cfg.installDeviceTree "${config.hardware.deviceTree.package}/${config.hardware.deviceTree.name}";
+      devicetree = lib.mkIf config.boot.loader.loadDeviceTree "${config.hardware.deviceTree.package}/${config.hardware.deviceTree.name}";
     };
 
     system = {
diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index fe0bde317646..1c164315c205 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -212,7 +212,7 @@ in
             # (we would then be able to use `dumpdtb`). Thus, the following config
             # will not boot, but it does allow us to assert that the boot entry has
             # the correct contents.
-            boot.loader.systemd-boot.installDeviceTree = pkgs.stdenv.hostPlatform.isAarch64;
+            boot.loader.loadDeviceTree = pkgs.stdenv.hostPlatform.isAarch64;
             hardware.deviceTree.name = "dummy.dtb";
             hardware.deviceTree.package = lib.mkForce (
               pkgs.runCommand "dummy-devicetree-package" { } ''
