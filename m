From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/gpu-screen-recorder: modernize
Date: Thu, 29 Oct 2026 00:51:15 +0000
Message-ID: <580322.patch.ec52f2dfddf3@nixpkgs.nixlore.dev>
In-Reply-To: <580322@nixpkgs.nixlore.dev>
References: <580322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580322/commits/ec52f2dfddf3398af71ffba7d491a4c689a83652
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/programs/gpu-screen-recorder.nix  | 61 ++++++++-----------
 1 file changed, 27 insertions(+), 34 deletions(-)

diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
index 2b813b74228a..0ef8c135792e 100644
--- a/nixos/modules/programs/gpu-screen-recorder.nix
+++ b/nixos/modules/programs/gpu-screen-recorder.nix
@@ -21,16 +21,9 @@ in
 {
   options = {
     programs.gpu-screen-recorder = {
-      package = lib.mkPackageOption pkgs "gpu-screen-recorder" { };
+      enable = lib.mkEnableOption "gpu-screen-recorder and setcap wrappers for promptless recording";
 
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = ''
-          Whether to install gpu-screen-recorder and generate setcap
-          wrappers for promptless recording.
-        '';
-      };
+      package = lib.mkPackageOption pkgs "gpu-screen-recorder" { };
 
       ui = {
         enable = lib.mkEnableOption "the GPU Screen Recorder overlay UI";
@@ -40,34 +33,34 @@ in
     };
   };
 
-  config = lib.mkIf cfg.enable (
-    lib.mkMerge [
-      {
-        environment.systemPackages = [ package ];
+  config = lib.mkMerge [
+    (lib.mkIf cfg.ui.enable {
+      programs.gpu-screen-recorder.enable = true;
 
-        security.wrappers."gsr-kms-server" = {
-          owner = "root";
-          group = "root";
-          capabilities = "cap_sys_admin+ep";
-          source = lib.getExe' package "gsr-kms-server";
-        };
-      }
+      environment.systemPackages = [
+        uiPackage
+        notifPackage
+      ];
 
-      (lib.mkIf cfg.ui.enable {
-        environment.systemPackages = [
-          uiPackage
-          notifPackage
-        ];
+      security.wrappers."gsr-global-hotkeys" = {
+        owner = "root";
+        group = "root";
+        capabilities = "cap_setuid+ep";
+        source = lib.getExe' uiPackage "gsr-global-hotkeys";
+      };
+    })
 
-        security.wrappers."gsr-global-hotkeys" = {
-          owner = "root";
-          group = "root";
-          capabilities = "cap_setuid+ep";
-          source = lib.getExe' uiPackage "gsr-global-hotkeys";
-        };
-      })
-    ]
-  );
+    (lib.mkIf cfg.enable {
+      environment.systemPackages = [ package ];
+
+      security.wrappers."gsr-kms-server" = {
+        owner = "root";
+        group = "root";
+        capabilities = "cap_sys_admin+ep";
+        source = lib.getExe' package "gsr-kms-server";
+      };
+    })
+  ];
 
   meta.maintainers = with lib.maintainers; [
     timschumi
