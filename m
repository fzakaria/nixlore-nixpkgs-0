From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_038/100]_gnome-power-manager:_43.0_=E2=86=92_50.0?=
Date: Thu, 19 Mar 2026 11:26:22 +0000
Message-ID: <501286.patch.532ee01fbfe7@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286/commits/532ee01fbfe7b441d1fe952e82a556b523728e6d
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-power-manager/-/compare/GNOME_POWER_MANAGER_43_0...50.0
---
 pkgs/by-name/gn/gnome-power-manager/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-power-manager/package.nix b/pkgs/by-name/gn/gnome-power-manager/package.nix
index c3d4b5d66d6e..c5936900dd00 100644
--- a/pkgs/by-name/gn/gnome-power-manager/package.nix
+++ b/pkgs/by-name/gn/gnome-power-manager/package.nix
@@ -4,31 +4,31 @@
   gettext,
   fetchurl,
   pkg-config,
-  gtk3,
+  gtk4,
   glib,
   meson,
   ninja,
   upower,
   python3,
   desktop-file-utils,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
   gnome,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-power-manager";
-  version = "43.0";
+  version = "50.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-power-manager/${lib.versions.major finalAttrs.version}/gnome-power-manager-${finalAttrs.version}.tar.xz";
-    hash = "sha256-faq0i73bMOnfKrplDLYNBeZnyfiFrOagoeeVDgy90y8=";
+    hash = "sha256-vyQ9Y4n4v6cclYU07SZpspllxH9Vw8vkmDspbQ+Z5dc=";
   };
 
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
-    wrapGAppsHook3
+    wrapGAppsHook4
     gettext
 
     # needed by meson_post_install.sh
@@ -38,11 +38,16 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    gtk3
+    gtk4
     glib
     upower
   ];
 
+  postPatch = ''
+    substituteInPlace meson_post_install.sh \
+      --replace-fail "gtk-update-icon-cache" "gtk4-update-icon-cache"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript { packageName = "gnome-power-manager"; };
   };
