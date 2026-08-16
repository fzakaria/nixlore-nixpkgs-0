From: "AhmedAmrNabil" <ahmedamr24680@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/gpu-screen-recorder: add UI option with UI and notification package
Date: Sun, 16 Aug 2026 11:29:47 +0000
Message-ID: <553293.patch.ea2cc05cf573@nixpkgs.nixlore.dev>
In-Reply-To: <553293@nixpkgs.nixlore.dev>
References: <553293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553293/commits/ea2cc05cf573a5693741a6ff26763fe0d7ca9503
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add option for ui.enable to install gsr-ui package and setup correct set_cap for hotkeys

(cherry picked from commit 790b03919754fa477a5b7e842326572e48db79f0)
---
 .../modules/programs/gpu-screen-recorder.nix  | 53 +++++++++++++++----
 1 file changed, 43 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
index 21ecabdc7dfa..2778d6258641 100644
--- a/nixos/modules/programs/gpu-screen-recorder.nix
+++ b/nixos/modules/programs/gpu-screen-recorder.nix
@@ -10,6 +10,11 @@ let
   package = cfg.package.override {
     inherit (config.security) wrapperDir;
   };
+
+  uiPackage = cfg.ui.package.override {
+    gpu-screen-recorder = package;
+    inherit (config.security) wrapperDir;
+  };
 in
 {
   options = {
@@ -24,19 +29,47 @@ in
           wrappers for promptless recording.
         '';
       };
+
+      ui = {
+        enable = lib.mkEnableOption "the GPU Screen Recorder overlay UI";
+        package = lib.mkPackageOption pkgs "gpu-screen-recorder-ui" { };
+        notifPackage = lib.mkPackageOption pkgs "gpu-screen-recorder-notification" { };
+      };
     };
   };
 
-  config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ cfg.package ];
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        environment.systemPackages = [ cfg.package ];
 
-    security.wrappers."gsr-kms-server" = {
-      owner = "root";
-      group = "root";
-      capabilities = "cap_sys_admin+ep";
-      source = lib.getExe' package "gsr-kms-server";
-    };
-  };
+        security.wrappers."gsr-kms-server" = {
+          owner = "root";
+          group = "root";
+          capabilities = "cap_sys_admin+ep";
+          source = lib.getExe' package "gsr-kms-server";
+        };
+      }
+
+      (lib.mkIf cfg.ui.enable {
+        environment.systemPackages = [
+          cfg.ui.package
+          cfg.ui.notifPackage
+        ];
+
+        security.wrappers."gsr-global-hotkeys" = {
+          owner = "root";
+          group = "root";
+          capabilities = "cap_setuid+ep";
+          source = lib.getExe' uiPackage "gsr-global-hotkeys";
+        };
+      })
+    ]
+  );
 
-  meta.maintainers = with lib.maintainers; [ timschumi ];
+  meta.maintainers = with lib.maintainers; [
+    timschumi
+    AhmedAmr
+    keenanweaver
+  ];
 }
