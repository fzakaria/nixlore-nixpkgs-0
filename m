From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valent: replace gdk-pixbuf with libglycin, remove now default flag
Date: Fri, 21 Nov 2025 02:32:13 +0000
Message-ID: <463618.patch.d781be818e56@nixpkgs.nixlore.dev>
In-Reply-To: <463618@nixpkgs.nixlore.dev>
References: <463618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463618/commits/d781be818e5678f9687ceafcae423cb8244d3b53
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valent/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/va/valent/package.nix b/pkgs/by-name/va/valent/package.nix
index 0b78dddad971..a59479fe7267 100644
--- a/pkgs/by-name/va/valent/package.nix
+++ b/pkgs/by-name/va/valent/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   desktop-file-utils,
+  glycin-loaders,
   gobject-introspection,
   meson,
   ninja,
@@ -10,13 +11,13 @@
   wrapGAppsHook4,
   vala,
   evolution-data-server-gtk4,
-  gdk-pixbuf,
   glib,
   glib-networking,
   gnutls,
   gst_all_1,
   json-glib,
   libadwaita,
+  libglycin,
   libpeas2,
   libphonenumber,
   libportal-gtk4,
@@ -52,7 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     evolution-data-server-gtk4
-    gdk-pixbuf
     glib
     glib-networking
     gnutls
@@ -60,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     gst_all_1.gst-plugins-base
     json-glib
     libadwaita
+    libglycin
     libpeas2
     libphonenumber
     libportal-gtk4
@@ -68,9 +69,11 @@ stdenv.mkDerivation (finalAttrs: {
     tinysparql
   ];
 
-  mesonFlags = [
-    (lib.mesonBool "plugin_bluez" true)
-  ];
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${glycin-loaders}/share"
+    )
+  '';
 
   passthru.updateScript = nix-update-script { };
 
