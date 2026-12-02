From: "rysieko" <rrx9506@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mango: replace wlr portal in extraPortals with enabling the module
Date: Wed, 02 Dec 2026 20:00:45 +0000
Message-ID: <596783.patch.883671335518@nixpkgs.nixlore.dev>
In-Reply-To: <596783@nixpkgs.nixlore.dev>
References: <596783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596783/commits/8836713355182840ed27d9099eea719e3e40ed20
X-GitHub-Login: rysieko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

User would need to enable this anyway due to needing to modify the
portals config and that requires the enable
---
 nixos/modules/programs/wayland/mango.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/wayland/mango.nix b/nixos/modules/programs/wayland/mango.nix
index 32066a84d703..6b90474e0bc4 100644
--- a/nixos/modules/programs/wayland/mango.nix
+++ b/nixos/modules/programs/wayland/mango.nix
@@ -28,9 +28,8 @@ in
     # Necessary Wayland plumbing
     xdg.portal = {
       enable = true;
-
+      wlr.enable = true;
       extraPortals = with pkgs; [
-        xdg-desktop-portal-wlr
         xdg-desktop-portal-gtk
       ];
 
@@ -51,4 +50,7 @@ in
     # Set up the session for Display Managers (GDM, SDDM, etc.)
     services.displayManager.sessionPackages = [ cfg.package ];
   };
+  meta.maintainers = with lib.maintainers; [
+    rysieko
+  ];
 }
