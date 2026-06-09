From: =?utf-8?q?Bruno_Adel=C3=A9?= <brunoadele@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] nixos/facter: skip hostPlatform when the option is read-only v8
Date: Tue, 09 Jun 2026 16:49:49 +0000
Message-ID: <530006.patch.12b1c7c2866f@nixpkgs.nixlore.dev>
In-Reply-To: <530006@nixpkgs.nixlore.dev>
References: <530006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006/commits/12b1c7c2866fcd8d5af125c53098c8e62919f9fe
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/facter/debug.nix  | 78 ++++++++++++------------
 nixos/modules/hardware/facter/system.nix | 26 ++------
 2 files changed, 44 insertions(+), 60 deletions(-)

diff --git a/nixos/modules/hardware/facter/debug.nix b/nixos/modules/hardware/facter/debug.nix
index 078dd7de3539..ba726c336f2c 100644
--- a/nixos/modules/hardware/facter/debug.nix
+++ b/nixos/modules/hardware/facter/debug.nix
@@ -39,57 +39,55 @@
 
   };
 
-  config.system.build = {
-    noFacter = extendModules {
+  config = lib.mkIf config.hardware.facter.enable {
+    system.build.noFacter = extendModules {
       modules = [
         {
-          # we 'disable' facter by overriding the report and setting it to empty with one caveat: hostPlatform
+          # We 'disable' facter by overriding the report and setting it to empty with one caveat: hostPlatform.
           config.hardware.facter.report = lib.mkForce {
-            system = config.nixpkgs.hostPlatform;
+            system = config.hardware.facter.report.system or config.nixpkgs.hostPlatform;
           };
         }
       ];
     };
-  };
-
-  config.hardware.facter.debug = {
 
-    nvd = pkgs.writeShellApplication {
-      name = "facter-nvd-diff";
-      runtimeInputs = [
-        config.nix.package
-        pkgs.nvd
-      ];
-      text = ''
-        nvd diff \
-          ${config.system.build.noFacter.config.system.build.toplevel} \
-          ${config.system.build.toplevel} \
-          "$@"
-      '';
-    };
+    hardware.facter.debug = {
+      nvd = pkgs.writeShellApplication {
+        name = "facter-nvd-diff";
+        runtimeInputs = [
+          config.nix.package
+          pkgs.nvd
+        ];
+        text = ''
+          nvd diff \
+            ${config.system.build.noFacter.config.system.build.toplevel} \
+            ${config.system.build.toplevel} \
+            "$@"
+        '';
+      };
 
-    nix-diff = pkgs.writeShellApplication {
-      name = "facter-nix-diff";
-      runtimeInputs = [
-        config.nix.package
-        pkgs.nix-diff
-      ];
-      text = ''
-        nix-diff \
-          ${config.system.build.noFacter.config.system.build.toplevel} \
-          ${config.system.build.toplevel} \
-          "$@"
-      '';
-    };
+      nix-diff = pkgs.writeShellApplication {
+        name = "facter-nix-diff";
+        runtimeInputs = [
+          config.nix.package
+          pkgs.nix-diff
+        ];
+        text = ''
+          nix-diff \
+            ${config.system.build.noFacter.config.system.build.toplevel} \
+            ${config.system.build.toplevel} \
+            "$@"
+        '';
+      };
 
-    changes = pkgs.writeShellApplication {
-      name = "facter-changes";
-      runtimeInputs = [ config.nix.package ];
-      text = ''
-        exec ${pkgs.python3}/bin/python ${./facter-changes.py} "$@"
-      '';
+      changes = pkgs.writeShellApplication {
+        name = "facter-changes";
+        runtimeInputs = [ config.nix.package ];
+        text = ''
+          exec ${pkgs.python3}/bin/python ${./facter-changes.py} "$@"
+        '';
+      };
     };
-
   };
 
 }
diff --git a/nixos/modules/hardware/facter/system.nix b/nixos/modules/hardware/facter/system.nix
index 2e6097211a6a..f60305713b07 100644
--- a/nixos/modules/hardware/facter/system.nix
+++ b/nixos/modules/hardware/facter/system.nix
@@ -1,20 +1,3 @@
-# {
-#   config,
-#   options,
-#   lib,
-#   ...
-# }:
-# {
-#   config =
-#     let
-#       detectedSystem = config.hardware.facter.report.system or null;
-#       hasExternalPkgs = options.nixpkgs.pkgs.isDefined || (config.nixpkgs ? pkgs);
-#       canSetHostPlatform = detectedSystem != null && !config.boot.isContainer && !hasExternalPkgs;
-#     in
-#     lib.mkIf canSetHostPlatform {
-#       nixpkgs.hostPlatform = lib.mkDefault detectedSystem;
-#     };
-# }
 {
   config,
   options,
@@ -24,10 +7,13 @@
 {
   config.nixpkgs =
     let
-      detectedSystem = config.hardware.facter.report.system or null;
-      canSetHostPlatform = detectedSystem != null && !(options.nixpkgs.hostPlatform.readOnly or false);
+      hasExplicitReport =
+        options.hardware.facter.report.isDefined || options.hardware.facter.reportPath.isDefined;
+      detectedSystem = if hasExplicitReport then config.hardware.facter.report.system or null else null;
+      canSetHostPlatform =
+        hasExplicitReport && detectedSystem != null && !(options.nixpkgs.hostPlatform.readOnly or false);
     in
-    lib.mkIf canSetHostPlatform {
+    lib.optionalAttrs canSetHostPlatform {
       hostPlatform = lib.mkDefault detectedSystem;
     };
 }
