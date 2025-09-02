From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/boot.loader.efi: rename `boot.loader.systemd-boot.installDeviceTree` to `boot.loader.efi.installDeviceTree`
Date: Tue, 02 Sep 2025 19:51:33 +0000
Message-ID: <439700.patch.416c26d8b6f4@nixpkgs.nixlore.dev>
In-Reply-To: <439700@nixpkgs.nixlore.dev>
References: <439700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439700/commits/416c26d8b6f4fcb6ba80b3b2bc2375f4907c7074
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is in preparation for updating
`nixos/modules/installer/cd-dvd/iso-image.nix` to also honor
`installDeviceTree`. That code currently uses grub, so looking at a
value in the systemd-boot namespace doesn't really make sense.
---
 nixos/modules/system/boot/loader/efi.nix      | 11 +++++++-
 .../boot/loader/systemd-boot/systemd-boot.nix | 27 +++++++++++--------
 nixos/tests/systemd-boot.nix                  |  2 +-
 3 files changed, 27 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/system/boot/loader/efi.nix b/nixos/modules/system/boot/loader/efi.nix
index 2725d3678d52..65bb572789f8 100644
--- a/nixos/modules/system/boot/loader/efi.nix
+++ b/nixos/modules/system/boot/loader/efi.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ config, lib, ... }:
 {
   options.boot.loader.efi = {
 
@@ -13,5 +13,14 @@
       type = lib.types.str;
       description = "Where the EFI System Partition is mounted.";
     };
+
+    installDeviceTree = lib.mkOption {
+      default = with config.hardware.deviceTree; enable && name != null;
+      defaultText = ''with config.hardware.deviceTree; enable && name != null'';
+      description = ''
+        Install the devicetree blob specified by `config.hardware.deviceTree.name`
+        to the ESP and instruct the bootloader to pass this DTB to linux.
+      '';
+    };
   };
 }
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 035462d10402..161534da00aa 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -161,6 +161,20 @@ in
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
+        "efi"
+        "installDeviceTree"
+      ]
+    )
   ];
 
   options.boot.loader.systemd-boot = {
@@ -244,15 +258,6 @@ in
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
@@ -537,7 +542,7 @@ in
       }
       {
         assertion =
-          cfg.installDeviceTree
+          efi.installDeviceTree
           -> config.hardware.deviceTree.enable
           -> config.hardware.deviceTree.name != null;
         message = "Cannot install devicetree without 'config.hardware.deviceTree.enable' enabled and 'config.hardware.deviceTree.name' set";
@@ -626,7 +631,7 @@ in
 
     boot.bootspec.extensions."org.nixos.systemd-boot" = {
       inherit (config.boot.loader.systemd-boot) sortKey;
-      devicetree = lib.mkIf cfg.installDeviceTree "${config.hardware.deviceTree.package}/${config.hardware.deviceTree.name}";
+      devicetree = lib.mkIf efi.installDeviceTree "${config.hardware.deviceTree.package}/${config.hardware.deviceTree.name}";
     };
 
     system = {
diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index 570cd6b93409..53848be641e9 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -197,7 +197,7 @@ in
           # (we would then be able to use `dumpdtb`). Thus, the following config
           # will not boot, but it does allow us to assert that the boot entry has
           # the correct contents.
-          boot.loader.systemd-boot.installDeviceTree = pkgs.stdenv.hostPlatform.isAarch64;
+          boot.loader.efi.installDeviceTree = pkgs.stdenv.hostPlatform.isAarch64;
           hardware.deviceTree.name = "dummy.dtb";
           hardware.deviceTree.package = lib.mkForce (
             pkgs.runCommand "dummy-devicetree-package" { } ''
