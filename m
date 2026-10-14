From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liferea: 1.16.14 -> 2.0.2
Date: Wed, 14 Oct 2026 20:32:27 +0000
Message-ID: <574135.patch.55d9decea99e@nixpkgs.nixlore.dev>
In-Reply-To: <574135@nixpkgs.nixlore.dev>
References: <574135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574135/commits/55d9decea99e4523ab67b3b50f773bd9625199b9
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://github.com/lwindolf/liferea/releases#release-v2.0
- https://github.com/lwindolf/liferea/releases#release-v2.0.1
- https://github.com/lwindolf/liferea/releases#release-v2.0.2
---
 pkgs/by-name/li/liferea/package.nix | 33 ++++++++++++++++++-----------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/liferea/package.nix b/pkgs/by-name/li/liferea/package.nix
index d12b20d060b5..0adca17573ea 100644
--- a/pkgs/by-name/li/liferea/package.nix
+++ b/pkgs/by-name/li/liferea/package.nix
@@ -4,18 +4,24 @@
   fetchurl,
   pkg-config,
   intltool,
+  meson,
+  ninja,
   python3Packages,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
+  dbus,
+  desktop-file-utils,
+  fribidi,
   glib,
+  libadwaita,
   libxml2,
   libxslt,
   sqlite,
   libsoup_3,
-  webkitgtk_4_1,
+  webkitgtk_6_0,
   json-glib,
   gst_all_1,
   libnotify,
-  gtk3,
+  gtk4,
   gsettings-desktop-schemas,
   libpeas2,
   libsecret,
@@ -26,25 +32,31 @@
 
 stdenv.mkDerivation rec {
   pname = "liferea";
-  version = "1.16.14";
+  version = "2.0.2";
 
   src = fetchurl {
-    url = "https://github.com/lwindolf/${pname}/releases/download/v${version}/${pname}-${version}.tar.bz2";
-    hash = "sha256-/zux42TNR453/XCep9/BJgObEXwT5Lq0dAVbucET1Og=";
+    url = "https://github.com/lwindolf/${pname}/releases/download/v${version}/${pname}-${version}.tar.xz";
+    hash = "sha256-M7/h326qU4daLW1oYyNz4y+pEWjckLkLGvQlu+805/E=";
   };
 
   nativeBuildInputs = [
-    wrapGAppsHook3
+    desktop-file-utils
+    wrapGAppsHook4
     python3Packages.wrapPython
     intltool
+    meson
+    ninja
     pkg-config
     gobject-introspection
   ];
 
   buildInputs = [
+    dbus
+    fribidi
     glib
-    gtk3
-    webkitgtk_4_1
+    gtk4
+    webkitgtk_6_0
+    libadwaita
     libxml2
     libxslt
     sqlite
@@ -66,9 +78,6 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   postFixup = ''
-    buildPythonPath ${python3Packages.pycairo}
-    patchPythonScript $out/lib/liferea/plugins/trayicon.py
-
     buildPythonPath ${python3Packages.requests}
     patchPythonScript $out/lib/liferea/plugins/download-manager.py
   '';
