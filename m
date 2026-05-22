From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/gnome-remote-desktop: add `openFirewall` option
Date: Fri, 22 May 2026 19:17:08 +0000
Message-ID: <523122.patch.e8230586e43e@nixpkgs.nixlore.dev>
In-Reply-To: <523122@nixpkgs.nixlore.dev>
References: <523122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523122/commits/e8230586e43edb939ed693fa152ff181a6802f82
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/desktops/gnome/gnome-remote-desktop.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/desktops/gnome/gnome-remote-desktop.nix b/nixos/modules/services/desktops/gnome/gnome-remote-desktop.nix
index 958fbb546dc3..69267c6c0e0c 100644
--- a/nixos/modules/services/desktops/gnome/gnome-remote-desktop.nix
+++ b/nixos/modules/services/desktops/gnome/gnome-remote-desktop.nix
@@ -5,7 +5,9 @@
   pkgs,
   ...
 }:
-
+let
+  cfg = config.services.gnome.gnome-remote-desktop;
+in
 {
   meta = {
     teams = [ lib.teams.gnome ];
@@ -15,11 +17,12 @@
   options = {
     services.gnome.gnome-remote-desktop = {
       enable = lib.mkEnableOption "Remote Desktop support using Pipewire";
+      openFirewall = lib.mkEnableOption "opening the default RDP port (3389) in the firewall";
     };
   };
 
   ###### implementation
-  config = lib.mkIf config.services.gnome.gnome-remote-desktop.enable {
+  config = lib.mkIf cfg.enable {
     services.pipewire.enable = true;
     services.dbus.packages = [ pkgs.gnome-remote-desktop ];
 
@@ -37,5 +40,10 @@
       };
       groups.gnome-remote-desktop = { };
     };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ 3389 ];
+      allowedUDPPorts = [ 3389 ];
+    };
   };
 }
