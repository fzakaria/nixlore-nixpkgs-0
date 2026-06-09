From: "mowmdown" <mowmdown@git.plexraid.stream>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] module: update gpu-screen-recorder.nix to support gsr-ui
Date: Tue, 09 Jun 2026 17:30:06 +0000
Message-ID: <530018.patch.2c9bfd0725ea@nixpkgs.nixlore.dev>
In-Reply-To: <530018@nixpkgs.nixlore.dev>
References: <530018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530018/commits/2c9bfd0725ea61a20f3eece256af13cd936f390a
X-GitHub-Login: MowMdown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/programs/gpu-screen-recorder.nix  | 53 ++++++++++++++-----
 1 file changed, 39 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
index 21ecabdc7dfa..815e10e57f26 100644
--- a/nixos/modules/programs/gpu-screen-recorder.nix
+++ b/nixos/modules/programs/gpu-screen-recorder.nix
@@ -4,18 +4,20 @@
   pkgs,
   ...
 }:
-
 let
   cfg = config.programs.gpu-screen-recorder;
+  uiCfg = config.programs.gpu-screen-recorder-ui;
   package = cfg.package.override {
     inherit (config.security) wrapperDir;
   };
+  uiPackage = uiCfg.package.override {
+    inherit (config.security) wrapperDir;
+  };
 in
 {
   options = {
     programs.gpu-screen-recorder = {
       package = lib.mkPackageOption pkgs "gpu-screen-recorder" { };
-
       enable = lib.mkOption {
         type = lib.types.bool;
         default = false;
@@ -25,18 +27,41 @@ in
         '';
       };
     };
-  };
-
-  config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ cfg.package ];
-
-    security.wrappers."gsr-kms-server" = {
-      owner = "root";
-      group = "root";
-      capabilities = "cap_sys_admin+ep";
-      source = lib.getExe' package "gsr-kms-server";
+    programs.gpu-screen-recorder-ui = {
+      package = lib.mkPackageOption pkgs "gpu-screen-recorder-ui" { };
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to install gpu-screen-recorder-ui and generate setcap
+          wrappers for global hotkeys. Enabling this also installs
+          gpu-screen-recorder and its wrappers automatically.
+        '';
+      };
     };
   };
-
-  meta.maintainers = with lib.maintainers; [ timschumi ];
+  config = lib.mkMerge [
+    (lib.mkIf (cfg.enable || uiCfg.enable) {
+      environment.systemPackages = [ cfg.package ];
+      security.wrappers."gsr-kms-server" = {
+        owner = "root";
+        group = "root";
+        capabilities = "cap_sys_admin+ep";
+        source = lib.getExe' package "gsr-kms-server";
+      };
+    })
+    (lib.mkIf uiCfg.enable {
+      environment.systemPackages = [ uiPackage ];
+      security.wrappers."gsr-global-hotkeys" = {
+        owner = "root";
+        group = "root";
+        capabilities = "cap_setuid+ep";
+        source = lib.getExe' uiPackage "gsr-global-hotkeys";
+      };
+    })
+  ];
+  meta.maintainers = with lib.maintainers; [
+    timschumi
+    mowmdown
+  ];
 }
