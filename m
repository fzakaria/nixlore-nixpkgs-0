From: "oliwia" <oliwia@kanden.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mango: import wayland-session.nix
Date: Sun, 11 Oct 2026 22:14:31 +0000
Message-ID: <572987.patch.b595f0d7bd0d@nixpkgs.nixlore.dev>
In-Reply-To: <572987@nixpkgs.nixlore.dev>
References: <572987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572987/commits/b595f0d7bd0d4a50a520f7ff3b039d5322b6d3e7
X-GitHub-Login: kkanden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/mango.nix | 63 ++++++++++++------------
 1 file changed, 32 insertions(+), 31 deletions(-)

diff --git a/nixos/modules/programs/wayland/mango.nix b/nixos/modules/programs/wayland/mango.nix
index 493e1e82019f..3f7fda3a03a5 100644
--- a/nixos/modules/programs/wayland/mango.nix
+++ b/nixos/modules/programs/wayland/mango.nix
@@ -22,35 +22,36 @@ in
     (lib.mkRenamedOptionModule [ "programs" "mangowc" ] [ "programs" "mango" ])
   ];
 
-  config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ cfg.package ];
-
-    # Necessary Wayland plumbing
-    xdg.portal = {
-      enable = true;
-
-      extraPortals = with pkgs; [
-        xdg-desktop-portal-wlr
-        xdg-desktop-portal-gtk
-      ];
-
-      config.mango = {
-        default = [
-          "gtk"
-        ];
-
-        "org.freedesktop.impl.portal.Secret" = [ "gnome-keyring" ];
-        "org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
-        "org.freedesktop.impl.portal.ScreenShot" = [ "wlr" ];
-
-        # wlr does not have this interface, let gtk handle
-        "org.freedesktop.impl.portal.Inhibit" = [ "gtk" ];
-      };
-    };
-
-    meta.maintainers = with lib.maintainers; [ yvnth ];
-
-    # Set up the session for Display Managers (GDM, SDDM, etc.)
-    services.displayManager.sessionPackages = [ cfg.package ];
-  };
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        environment.systemPackages = [ cfg.package ];
+
+        # Necessary Wayland plumbing
+        xdg.portal = {
+          enable = true;
+
+          config.mango = {
+            default = [
+              "gtk"
+            ];
+
+            "org.freedesktop.impl.portal.Secret" = [ "gnome-keyring" ];
+            "org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
+            "org.freedesktop.impl.portal.ScreenShot" = [ "wlr" ];
+
+            # wlr does not have this interface, let gtk handle
+            "org.freedesktop.impl.portal.Inhibit" = [ "gtk" ];
+          };
+        };
+
+        meta.maintainers = with lib.maintainers; [ yvnth ];
+
+        # Set up the session for Display Managers (GDM, SDDM, etc.)
+        services.displayManager.sessionPackages = [ cfg.package ];
+      }
+
+      (import ./wayland-session.nix { inherit lib pkgs; })
+    ]
+  );
 }
