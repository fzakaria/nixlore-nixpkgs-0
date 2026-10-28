From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] xdg-desktop-portal-hyprland: drop the hyprland input
Date: Wed, 28 Oct 2026 11:13:05 +0000
Message-ID: <580006.patch.fbca339649bd@nixpkgs.nixlore.dev>
In-Reply-To: <580006@nixpkgs.nixlore.dev>
References: <580006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580006/commits/fbca339649bd4d01b69018a71d45ba52fe5ed7ac
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/hyprland.nix       | 15 +--------------
 .../xd/xdg-desktop-portal-hyprland/package.nix    |  2 --
 2 files changed, 1 insertion(+), 16 deletions(-)

diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
index ada935e3ca08..5b89dd1b2ad3 100644
--- a/nixos/modules/programs/wayland/hyprland.nix
+++ b/nixos/modules/programs/wayland/hyprland.nix
@@ -34,20 +34,7 @@ in
           };
       };
 
-    portalPackage =
-      lib.mkPackageOption pkgs "xdg-desktop-portal-hyprland" {
-        extraDescription = ''
-          If the package is not overridable with `hyprland`, then the Hyprland package
-          used by the portal may differ from the one set in the module option {option}`package`.
-        '';
-      }
-      // {
-        apply =
-          p:
-          wayland-lib.genFinalPackage p {
-            hyprland = cfg.package;
-          };
-      };
+    portalPackage = lib.mkPackageOption pkgs "xdg-desktop-portal-hyprland" { };
 
     xwayland.enable = lib.mkEnableOption "XWayland" // {
       default = true;
diff --git a/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix
index 1a9f1539a4f6..2bfc42ea2200 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix
@@ -10,7 +10,6 @@
   cairo,
   grim,
   hyprgraphics,
-  hyprland,
   hyprland-protocols,
   hyprlang,
   hyprtoolkit,
@@ -83,7 +82,6 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
         lib.makeBinPath [
           (placeholder "out")
           grim
-          hyprland
           slurp
         ]
       }
