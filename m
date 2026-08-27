From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iagno: 3.38.1 -> 50.0
Date: Thu, 27 Aug 2026 16:38:04 +0000
Message-ID: <557101.patch.339ab5ee2b73@nixpkgs.nixlore.dev>
In-Reply-To: <557101@nixpkgs.nixlore.dev>
References: <557101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557101/commits/339ab5ee2b7391feb601f414ad526f35d233df12
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/iagno/-/compare/3.38.1...50.0
---
 pkgs/by-name/ia/iagno/package.nix | 63 ++++++++++++-------------------
 1 file changed, 25 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/ia/iagno/package.nix b/pkgs/by-name/ia/iagno/package.nix
index 0df48f4f37b3..03b669d73af8 100644
--- a/pkgs/by-name/ia/iagno/package.nix
+++ b/pkgs/by-name/ia/iagno/package.nix
@@ -2,65 +2,52 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
-  pkg-config,
-  gtk3,
+  desktop-file-utils,
+  glycin-loaders,
   gnome,
-  adwaita-icon-theme,
-  gdk-pixbuf,
-  librsvg,
-  wrapGAppsHook3,
+  gst_all_1,
+  gtk4,
   itstool,
-  gsound,
+  libadwaita,
+  libglycin-gtk4,
+  libglycin,
   libxml2,
   meson,
   ninja,
-  python3,
+  pkg-config,
   vala,
-  desktop-file-utils,
+  wrapGAppsHook4,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iagno";
-  version = "3.38.1";
+  version = "50.0";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/iagno/${lib.versions.majorMinor finalAttrs.version}/iagno-${finalAttrs.version}.tar.xz";
-    hash = "sha256-hLnzLOA4l1iiHWPH6xwifbcRa1HTFJqg6uNQkWjg7SQ=";
+    url = "mirror://gnome/sources/iagno/${lib.versions.major finalAttrs.version}/iagno-${finalAttrs.version}.tar.xz";
+    hash = "sha256-/f1i0YdEGuofHWoOy71OJ3B/XI3cB5cUHKdQ3TBdyII=";
   };
 
-  patches = [
-    # Fix build with recent Vala.
-    # https://gitlab.gnome.org/GNOME/dconf-editor/-/merge_requests/15
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/iagno/-/commit/e8a0aeec350ea80349582142c0e8e3cd3f1bce38.patch";
-      hash = "sha256-OO1x0Yx56UFzHTBsPAMYAjnJHlnTjdO1Vk7q6XU8wKQ=";
-    })
-    # https://gitlab.gnome.org/GNOME/dconf-editor/-/merge_requests/13
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/iagno/-/commit/508c0f94e5f182e50ff61be6e04f72574dee97cb.patch";
-      hash = "sha256-U7djuMhb1XJaKAPyogQjaunOkbBK24r25YD7BgH05P4=";
-    })
-  ];
-
   nativeBuildInputs = [
+    desktop-file-utils
+    itstool
+    libxml2 # for xmllint
     meson
     ninja
-    python3
-    vala
-    desktop-file-utils
     pkg-config
-    wrapGAppsHook3
-    itstool
-    libxml2
+    vala
+    wrapGAppsHook4
   ];
 
   buildInputs = [
-    gtk3
-    adwaita-icon-theme
-    gdk-pixbuf
-    librsvg
-    gsound
+    glycin-loaders
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gtk4
+    libadwaita
+    libglycin
+    libglycin-gtk4
   ];
 
   passthru = {
