From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] nixos/dm-verity: guard boot.initrd.services.lvm.enable with optionalAttrs
Date: Tue, 07 Apr 2026 19:24:20 +0000
Message-ID: <507695.patch.395797c6ac8b@nixpkgs.nixlore.dev>
In-Reply-To: <507695@nixpkgs.nixlore.dev>
References: <507695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507695/commits/395797c6ac8b253d7c89868cb05d6a312f763a27
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dm-verity.nix sets boot.initrd.services.lvm.enable for device-mapper
udev rules, but the option is defined in tasks/lvm.nix which may not
be loaded. Use optionalAttrs via mkMerge to omit when lvm.nix is absent.

When lvm.nix IS loaded, behavior is unchanged.
---
 .../modules/system/boot/systemd/dm-verity.nix | 75 +++++++++++--------
 1 file changed, 43 insertions(+), 32 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/dm-verity.nix b/nixos/modules/system/boot/systemd/dm-verity.nix
index d80077755801..314a289f8d28 100644
--- a/nixos/modules/system/boot/systemd/dm-verity.nix
+++ b/nixos/modules/system/boot/systemd/dm-verity.nix
@@ -1,4 +1,9 @@
-{ config, lib, ... }:
+{
+  config,
+  lib,
+  options,
+  ...
+}:
 
 let
   cfg = config.boot.initrd.systemd.dmVerity;
@@ -17,41 +22,47 @@ in
     };
   };
 
-  config = lib.mkIf cfg.enable {
-    assertions = [
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
       {
-        assertion = config.boot.initrd.systemd.enable;
-        message = ''
-          'boot.initrd.systemd.dmVerity.enable' requires 'boot.initrd.systemd.enable' to be enabled.
-        '';
-      }
-    ];
+        assertions = [
+          {
+            assertion = config.boot.initrd.systemd.enable;
+            message = ''
+              'boot.initrd.systemd.dmVerity.enable' requires 'boot.initrd.systemd.enable' to be enabled.
+            '';
+          }
+        ];
 
-    boot.initrd = {
-      availableKernelModules = [
-        "dm_mod"
-        "dm_verity"
-      ];
+        boot.initrd = {
+          availableKernelModules = [
+            "dm_mod"
+            "dm_verity"
+          ];
 
-      # dm-verity needs additional udev rules from LVM to work.
-      services.lvm.enable = true;
-
-      # The additional targets and store paths allow users to integrate verity-protected devices
-      # through the systemd tooling.
-      systemd = {
-        additionalUpstreamUnits = [
-          "veritysetup-pre.target"
-          "veritysetup.target"
-          "remote-veritysetup.target"
-        ];
+          # The additional targets and store paths allow users to integrate verity-protected devices
+          # through the systemd tooling.
+          systemd = {
+            additionalUpstreamUnits = [
+              "veritysetup-pre.target"
+              "veritysetup.target"
+              "remote-veritysetup.target"
+            ];
 
-        storePaths = [
-          "${config.boot.initrd.systemd.package}/lib/systemd/systemd-veritysetup"
-          "${config.boot.initrd.systemd.package}/lib/systemd/system-generators/systemd-veritysetup-generator"
-        ];
-      };
-    };
-  };
+            storePaths = [
+              "${config.boot.initrd.systemd.package}/lib/systemd/systemd-veritysetup"
+              "${config.boot.initrd.systemd.package}/lib/systemd/system-generators/systemd-veritysetup-generator"
+            ];
+          };
+        };
+      }
+
+      # dm-verity needs additional udev rules from LVM to work.
+      (lib.optionalAttrs (options ? boot.initrd.services.lvm) {
+        boot.initrd.services.lvm.enable = true;
+      })
+    ]
+  );
 
   meta.maintainers = with lib.maintainers; [
     msanft
