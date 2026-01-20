From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] various: move packages from `environment.systemPackages` to `security.polkit.packages`
Date: Tue, 20 Jan 2026 07:27:20 +0000
Message-ID: <481862.patch.0cba9669ef94@nixpkgs.nixlore.dev>
In-Reply-To: <481862@nixpkgs.nixlore.dev>
References: <481862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481862/commits/0cba9669ef9420235d4ca9f87d0319c5aad7f01f
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/rtkit.nix                       | 3 +--
 nixos/modules/services/display-managers/gdm.nix        | 4 +++-
 nixos/modules/services/networking/sing-box.nix         | 3 +--
 nixos/modules/services/security/timekpr.nix            | 4 +++-
 nixos/modules/services/video/mirakurun.nix             | 4 +++-
 nixos/modules/virtualisation/spice-usb-redirection.nix | 2 +-
 6 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/security/rtkit.nix b/nixos/modules/security/rtkit.nix
index 61e4f8666fe7..6cb7b32cfb09 100644
--- a/nixos/modules/security/rtkit.nix
+++ b/nixos/modules/security/rtkit.nix
@@ -39,8 +39,7 @@ in
   config = lib.mkIf cfg.enable {
     security.polkit.enable = true;
 
-    # To make polkit pickup rtkit policies
-    environment.systemPackages = [ cfg.package ];
+    security.polkit.packages = [ cfg.package ];
 
     services.dbus.packages = [ cfg.package ];
 
diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
index ea912d70b0af..06feb3ff8435 100644
--- a/nixos/modules/services/display-managers/gdm.nix
+++ b/nixos/modules/services/display-managers/gdm.nix
@@ -276,7 +276,9 @@ in
     ];
     environment.systemPackages = [
       pkgs.adwaita-icon-theme
-      pkgs.gdm # For polkit rules
+    ];
+    security.polkit.packages = [
+      pkgs.gdm
     ];
 
     # We dont use the upstream gdm service
diff --git a/nixos/modules/services/networking/sing-box.nix b/nixos/modules/services/networking/sing-box.nix
index 3076d94e83b9..6d9be213f358 100644
--- a/nixos/modules/services/networking/sing-box.nix
+++ b/nixos/modules/services/networking/sing-box.nix
@@ -41,8 +41,7 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    # for polkit rules
-    environment.systemPackages = [ cfg.package ];
+    security.polkit.packages = [ cfg.package ];
     services.dbus.packages = [ cfg.package ];
     systemd.packages = [ cfg.package ];
 
diff --git a/nixos/modules/services/security/timekpr.nix b/nixos/modules/services/security/timekpr.nix
index cbf7866ea2b9..447d4f4ab055 100644
--- a/nixos/modules/services/security/timekpr.nix
+++ b/nixos/modules/services/security/timekpr.nix
@@ -36,7 +36,9 @@ in
     };
 
     environment.systemPackages = [
-      # Add timekpr to system packages so that polkit can find it
+      cfg.package
+    ];
+    security.polkit.packages = [
       cfg.package
     ];
     services.dbus.enable = true;
diff --git a/nixos/modules/services/video/mirakurun.nix b/nixos/modules/services/video/mirakurun.nix
index aca5a5726a61..33025239d71b 100644
--- a/nixos/modules/services/video/mirakurun.nix
+++ b/nixos/modules/services/video/mirakurun.nix
@@ -134,7 +134,7 @@ in
   };
 
   config = mkIf cfg.enable {
-    environment.systemPackages = [ mirakurun ] ++ optional cfg.allowSmartCardAccess polkitRule;
+    environment.systemPackages = [ mirakurun ];
     environment.etc = {
       "mirakurun/server.yml".source = settingsFmt.generate "server.yml" cfg.serverSettings;
       "mirakurun/tuners.yml" = mkIf (cfg.tunerSettings != null) {
@@ -151,6 +151,8 @@ in
       };
     };
 
+    security.polkit.packages = lib.mkIf cfg.allowSmartCardAccess [ polkitRule ];
+
     networking.firewall = mkIf cfg.openFirewall {
       allowedTCPPorts = mkIf (cfg.port != null) [ cfg.port ];
     };
diff --git a/nixos/modules/virtualisation/spice-usb-redirection.nix b/nixos/modules/virtualisation/spice-usb-redirection.nix
index d6ea49be69fd..d3c32c42b063 100644
--- a/nixos/modules/virtualisation/spice-usb-redirection.nix
+++ b/nixos/modules/virtualisation/spice-usb-redirection.nix
@@ -18,7 +18,7 @@
   };
 
   config = lib.mkIf config.virtualisation.spiceUSBRedirection.enable {
-    environment.systemPackages = [ pkgs.spice-gtk ]; # For polkit actions
+    security.polkit.packages = [ pkgs.spice-gtk ];
     security.wrappers.spice-client-glib-usb-acl-helper = {
       owner = "root";
       group = "root";
