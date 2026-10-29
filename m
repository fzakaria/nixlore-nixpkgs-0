From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixos/gpu-screen-recorder: install the overridden packages
Date: Thu, 29 Oct 2026 00:51:14 +0000
Message-ID: <580322.patch.b0df96db3e57@nixpkgs.nixlore.dev>
In-Reply-To: <580322@nixpkgs.nixlore.dev>
References: <580322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580322/commits/b0df96db3e571c5db728e6e581a1c49e65672973
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module overrode the packages with the configured wrapperDir but
installed the unmodified ones, and the UI ignored ui.notifPackage.
---
 nixos/modules/programs/gpu-screen-recorder.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
index 2778d6258641..2b813b74228a 100644
--- a/nixos/modules/programs/gpu-screen-recorder.nix
+++ b/nixos/modules/programs/gpu-screen-recorder.nix
@@ -11,8 +11,10 @@ let
     inherit (config.security) wrapperDir;
   };
 
+  notifPackage = cfg.ui.notifPackage;
   uiPackage = cfg.ui.package.override {
     gpu-screen-recorder = package;
+    gpu-screen-recorder-notification = notifPackage;
     inherit (config.security) wrapperDir;
   };
 in
@@ -41,7 +43,7 @@ in
   config = lib.mkIf cfg.enable (
     lib.mkMerge [
       {
-        environment.systemPackages = [ cfg.package ];
+        environment.systemPackages = [ package ];
 
         security.wrappers."gsr-kms-server" = {
           owner = "root";
@@ -53,8 +55,8 @@ in
 
       (lib.mkIf cfg.ui.enable {
         environment.systemPackages = [
-          cfg.ui.package
-          cfg.ui.notifPackage
+          uiPackage
+          notifPackage
         ];
 
         security.wrappers."gsr-global-hotkeys" = {
