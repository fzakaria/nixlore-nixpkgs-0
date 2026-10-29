From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/gpu-screen-recorder: add gtk option
Date: Thu, 29 Oct 2026 00:51:17 +0000
Message-ID: <580322.patch.0f09f4b06942@nixpkgs.nixlore.dev>
In-Reply-To: <580322@nixpkgs.nixlore.dev>
References: <580322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580322/commits/0f09f4b06942f0d2f9bdf50ef57883f436d1eac4
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/gpu-screen-recorder.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
index 860423548b27..728022062ad5 100644
--- a/nixos/modules/programs/gpu-screen-recorder.nix
+++ b/nixos/modules/programs/gpu-screen-recorder.nix
@@ -17,6 +17,11 @@ let
     gpu-screen-recorder-notification = notifPackage;
     inherit (config.security) wrapperDir;
   };
+
+  gtkPackage = cfg.gtk.package.override {
+    gpu-screen-recorder = package;
+    inherit (config.security) wrapperDir;
+  };
 in
 {
   options = {
@@ -30,10 +35,20 @@ in
         package = lib.mkPackageOption pkgs "gpu-screen-recorder-ui" { };
         notifPackage = lib.mkPackageOption pkgs "gpu-screen-recorder-notification" { };
       };
+
+      gtk = {
+        enable = lib.mkEnableOption "the GPU Screen Recorder GTK frontend";
+        package = lib.mkPackageOption pkgs "gpu-screen-recorder-gtk" { };
+      };
     };
   };
 
   config = lib.mkMerge [
+    (lib.mkIf cfg.gtk.enable {
+      programs.gpu-screen-recorder.enable = true;
+      environment.systemPackages = [ gtkPackage ];
+    })
+
     (lib.mkIf cfg.ui.enable {
       programs.gpu-screen-recorder.enable = true;
 
