From: "Sapi" <144389458+tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/sway: Added an option and passed values to wayland-session.nix
Date: Tue, 31 Mar 2026 15:03:40 +0000
Message-ID: <505372.patch.f4674266cd2a@nixpkgs.nixlore.dev>
In-Reply-To: <505372@nixpkgs.nixlore.dev>
References: <505372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505372/commits/f4674266cd2abfe446b67d8bf368d509f7ffa2cf
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/sway.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
index f8aa03a25e9d..ac362bf9ba82 100644
--- a/nixos/modules/programs/wayland/sway.nix
+++ b/nixos/modules/programs/wayland/sway.nix
@@ -96,6 +96,9 @@ in
       '';
     };
 
+    enablePortals = lib.mkEnableOption "Enabled GTK and WLR xdg portals";
+
+
     xwayland.enable = lib.mkEnableOption "XWayland" // {
       default = true;
     };
@@ -185,10 +188,6 @@ in
         # https://github.com/emersion/xdg-desktop-portal-wlr/blob/master/contrib/wlroots-portals.conf
         # https://github.com/emersion/xdg-desktop-portal-wlr/pull/315
         xdg.portal = {
-          # Include the portal as a actuall package if its not already installed
-          extraPortals = [
-            pkgs.xdg-desktop-portal-gtk
-          ];
           config.sway = {
             # Use xdg-desktop-portal-gtk for every portal interface...
             default = [ "gtk" ];
@@ -206,6 +205,8 @@ in
       (import ./wayland-session.nix {
         inherit lib pkgs;
         enableXWayland = cfg.xwayland.enable;
+        enableWlrPortal = cfg.enablePortals;
+        enableGtkPortal = cfg.enablePortals;
       })
     ]
   );
