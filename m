From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_022/100]_metacity:_3.56.0_=E2=86=92_3.57.1?=
Date: Sat, 06 Sep 2025 17:34:46 +0000
Message-ID: <440720.patch.b2bad07144f7@nixpkgs.nixlore.dev>
In-Reply-To: <440720@nixpkgs.nixlore.dev>
References: <440720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440720/commits/b2bad07144f7efc01d3b06724d98bf5257cd8ba8
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/metacity/-/compare/3.56.0...3.57.1

Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/by-name/me/metacity/package.nix | 22 +++++++---------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/me/metacity/package.nix b/pkgs/by-name/me/metacity/package.nix
index f1406de7b9cc..63441282bb52 100644
--- a/pkgs/by-name/me/metacity/package.nix
+++ b/pkgs/by-name/me/metacity/package.nix
@@ -13,26 +13,18 @@
   libstartup_notification,
   libxml2,
   pkg-config,
-  replaceVars,
   wrapGAppsHook3,
-  zenity,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "metacity";
-  version = "3.56.0";
+  version = "3.57.1";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/metacity/${lib.versions.majorMinor version}/metacity-${version}.tar.xz";
-    hash = "sha256-dVSZcQSyb/DnmgKzeiuhib3058zVQibw+vSxpZAGyQE=";
+    url = "mirror://gnome/sources/metacity/${lib.versions.majorMinor finalAttrs.version}/metacity-${finalAttrs.version}.tar.xz";
+    hash = "sha256-EpOibk3t/UvyALW7eIZzAIl5rjrG0wU/fbSBuHrMfN4=";
   };
 
-  patches = [
-    (replaceVars ./fix-paths.patch {
-      inherit zenity;
-    })
-  ];
-
   nativeBuildInputs = [
     gettext
     libxml2
@@ -44,13 +36,13 @@ stdenv.mkDerivation rec {
     xorg.libXres
     xorg.libXpresent
     xorg.libXdamage
+    xorg.libX11
     glib
     gsettings-desktop-schemas
     gtk3
     libcanberra-gtk3
     libgtop
     libstartup_notification
-    zenity
   ];
 
   enableParallelBuilding = true;
@@ -67,9 +59,9 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Window manager used in Gnome Flashback";
     homepage = "https://gitlab.gnome.org/GNOME/metacity";
-    changelog = "https://gitlab.gnome.org/GNOME/metacity/-/blob/${version}/NEWS?ref_type=tags";
+    changelog = "https://gitlab.gnome.org/GNOME/metacity/-/blob/${finalAttrs.version}/NEWS?ref_type=tags";
     license = lib.licenses.gpl2;
     teams = [ lib.teams.gnome ];
     platforms = lib.platforms.linux;
   };
-}
+})
