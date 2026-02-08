From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/52] pkgs/desktops/mate: fix package groupings
Date: Sun, 08 Feb 2026 21:25:35 +0000
Message-ID: <488488.patch.91b635e07f0e@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/91b635e07f0e48049da0a2a9d39c316821c923e5
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 7448637f8cf5..f4b59506712f 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -22,7 +22,7 @@ let
         };
 
       # Caja and mate-panel are managed in NixOS module.
-      basePackages = [
+      basePackages = with pkgs; [
         libmatekbd
         libmatemixer
         libmateweather
@@ -40,7 +40,7 @@ let
         mate-themes
       ];
 
-      extraPackages = [
+      extraPackages = with pkgs; [
         atril
         caja-extensions # for caja-sendto
         engrampa
@@ -62,11 +62,9 @@ let
         pluma
       ];
 
-      cajaExtensions = [
-        caja-extensions
-      ];
+      cajaExtensions = [ pkgs.caja-extensions ];
 
-      panelApplets = [
+      panelApplets = with pkgs; [
         mate-applets
         mate-indicator-applet
         mate-netbook
