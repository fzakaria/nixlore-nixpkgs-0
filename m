From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dolphin: init
Date: Sun, 31 Aug 2025 14:03:42 +0000
Message-ID: <438914.patch.bf1c4288f8c3@nixpkgs.nixlore.dev>
In-Reply-To: <438914@nixpkgs.nixlore.dev>
References: <438914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438914/commits/bf1c4288f8c3312ae8396a040d5b39e0fd539015
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/dolphin.nix            | 41 +++++++++++++++++++
 .../services/desktop-managers/plasma6.nix     |  4 +-
 3 files changed, 43 insertions(+), 3 deletions(-)
 create mode 100644 nixos/modules/programs/dolphin.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d65241265b31..e06be92741ce 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -197,6 +197,7 @@
   ./programs/digitalbitbox/default.nix
   ./programs/direnv.nix
   ./programs/dmrconfig.nix
+  ./programs/dolphin.nix
   ./programs/droidcam.nix
   ./programs/dublin-traceroute.nix
   ./programs/ecryptfs.nix
diff --git a/nixos/modules/programs/dolphin.nix b/nixos/modules/programs/dolphin.nix
new file mode 100644
index 000000000000..b86edd4800a1
--- /dev/null
+++ b/nixos/modules/programs/dolphin.nix
@@ -0,0 +1,41 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.dolphin;
+in
+{
+  meta = {
+    maintainers = lib.teams.kde.members;
+  };
+
+  options = {
+    programs.dolphin = {
+      enable = lib.mkEnableOption "Dolphin, the Plasma file manager";
+
+      package = lib.mkPackageOption pkgs "kdePackages.dolphin" {
+        default = [
+          "kdePackages"
+          "dolphin"
+        ];
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment = {
+      etc."xdg/menus/applications.menu".source =
+        "${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";
+
+      systemPackages = with pkgs; [
+        cfg.package
+        baloo-widgets # baloo information in Dolphin
+        dolphin-plugins
+      ];
+    };
+  };
+}
diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index 529734bd503f..6a627b0587cf 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -160,9 +160,6 @@ in
           kate
           ktexteditor # provides elevated actions for kate
           khelpcenter
-          dolphin
-          baloo-widgets # baloo information in Dolphin
-          dolphin-plugins
           spectacle
           ffmpegthumbs
           krdp
@@ -253,6 +250,7 @@ in
       serif = [ "Noto Serif" ];
     };
 
+    programs.dolphin.enable = mkDefault true;
     programs.gnupg.agent.pinentryPackage = mkDefault pkgs.pinentry-qt;
     programs.kde-pim.enable = mkDefault true;
     programs.ssh.askPassword = mkDefault "${kdePackages.ksshaskpass.out}/bin/ksshaskpass";
