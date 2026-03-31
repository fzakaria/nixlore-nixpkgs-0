From: "Sapi" <144389458+tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/sway: add xdg-desktop-portal-gtk
Date: Tue, 31 Mar 2026 15:03:39 +0000
Message-ID: <505372.patch.235e111c09b1@nixpkgs.nixlore.dev>
In-Reply-To: <505372@nixpkgs.nixlore.dev>
References: <505372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505372/commits/235e111c09b1c001768d4c2f06e1fb61df8eee81
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds xdg-desktop-portal-gtk to ensure Sway has the correct environment variables and portal interfaces available.
---
 nixos/modules/programs/wayland/sway.nix | 26 +++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
index c764ade90c8a..f8aa03a25e9d 100644
--- a/nixos/modules/programs/wayland/sway.nix
+++ b/nixos/modules/programs/wayland/sway.nix
@@ -184,16 +184,22 @@ in
         # https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1050913
         # https://github.com/emersion/xdg-desktop-portal-wlr/blob/master/contrib/wlroots-portals.conf
         # https://github.com/emersion/xdg-desktop-portal-wlr/pull/315
-        xdg.portal.config.sway = {
-          # Use xdg-desktop-portal-gtk for every portal interface...
-          default = [ "gtk" ];
-          # ... except for the ScreenCast, Screenshot and Secret
-          "org.freedesktop.impl.portal.ScreenCast" = "wlr";
-          "org.freedesktop.impl.portal.Screenshot" = "wlr";
-          # ignore inhibit bc gtk portal always returns as success,
-          # despite sway/the wlr portal not having an implementation,
-          # stopping firefox from using wayland idle-inhibit
-          "org.freedesktop.impl.portal.Inhibit" = "none";
+        xdg.portal = {
+          # Include the portal as a actuall package if its not already installed
+          extraPortals = [
+            pkgs.xdg-desktop-portal-gtk
+          ];
+          config.sway = {
+            # Use xdg-desktop-portal-gtk for every portal interface...
+            default = [ "gtk" ];
+            # ... except for the ScreenCast, Screenshot and Secret
+            "org.freedesktop.impl.portal.ScreenCast" = "wlr";
+            "org.freedesktop.impl.portal.Screenshot" = "wlr";
+            # ignore inhibit bc gtk portal always returns as success,
+            # despite sway/the wlr portal not having an implementation,
+            # stopping firefox from using wayland idle-inhibit
+            "org.freedesktop.impl.portal.Inhibit" = "none";
+          };
         };
       }
 
