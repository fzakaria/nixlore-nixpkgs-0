From: "Michael Buckley" <michaelcbuckley@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xserver: remove default enabling of LightDM and instead warn users
Date: Sat, 19 Jul 2025 14:27:10 +0000
Message-ID: <426678.patch.17a2a4da4b72@nixpkgs.nixlore.dev>
In-Reply-To: <426678@nixpkgs.nixlore.dev>
References: <426678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426678/commits/17a2a4da4b720b674c734b3097dedd54c2ccb19a
X-GitHub-Login: Michael-C-Buckley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed behavior of this module to warn users with a Desktop Environment
(but not a Window Manager) but no Display Manager.  This overrides the
default behavior of silently installing LightDM when xserver and
hardware graphics are enabled.
---
 nixos/modules/services/x11/xserver.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index bd41f343eb6f..357c7ec5f636 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -754,12 +754,10 @@ in
   ###### implementation
 
   config = mkIf cfg.enable {
-    services.displayManager.enable = true;
-
-    services.xserver.displayManager.lightdm.enable =
+    services.displayManager.enable =
       let
         dmConf = cfg.displayManager;
-        default =
+        noDisplayManager =
           !(
             config.services.displayManager.gdm.enable
             || config.services.displayManager.sddm.enable
@@ -769,9 +767,22 @@ in
             || config.services.greetd.enable
             || config.services.displayManager.ly.enable
             || config.services.displayManager.lemurs.enable
+            || config.services.displayManager.cosmic-greeter.enable
           );
+        hasDesktopEnvironment = (
+          config.services.desktopManager.gnome.enable
+          || config.services.desktopManager.plasma6.enable
+          || config.services.xserver.desktopManager.plasma5.enable
+          || config.services.desktopManager.cosmic.enable
+          || config.services.xserver.desktopManager.xfce.enable
+        );
       in
-      mkIf (default) (mkDefault true);
+      lib.mkIf (noDisplayManager && hasDesktopEnvironment) (
+        lib.warn ''
+          Xserver and a desktop environment is configured but no diplay manager (aka login manager) is enabled.
+          This will boot into a TTY and all Desktop sessions will need to be manually launched.
+        '' true
+      );
 
     services.xserver.videoDrivers = mkIf (cfg.videoDriver != null) [ cfg.videoDriver ];
 
