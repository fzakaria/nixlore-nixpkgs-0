From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nyxt: simplify args list, use finalAttrs, strictDeps and structuredAttrs
Date: Sat, 13 Jun 2026 19:06:59 +0000
Message-ID: <531445.patch.a6f25567d59a@nixpkgs.nixlore.dev>
In-Reply-To: <531445@nixpkgs.nixlore.dev>
References: <531445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531445/commits/a6f25567d59ad343d11c93f5e5393c9a706f5a46
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 .../networking/browsers/nyxt/default.nix      | 49 +++++++++++--------
 pkgs/top-level/all-packages.nix               | 12 +----
 2 files changed, 30 insertions(+), 31 deletions(-)

diff --git a/pkgs/applications/networking/browsers/nyxt/default.nix b/pkgs/applications/networking/browsers/nyxt/default.nix
index 84cae74b7ff8..748b23df7be3 100644
--- a/pkgs/applications/networking/browsers/nyxt/default.nix
+++ b/pkgs/applications/networking/browsers/nyxt/default.nix
@@ -4,7 +4,7 @@
   testers,
   wrapGAppsHook3,
   fetchzip,
-  sbcl,
+  sbcl_2_4_6,
   pkg-config,
   libfixposix,
   gobject-introspection,
@@ -18,19 +18,23 @@
   webkitgtk_4_1,
   openssl,
   sqlite,
-  gstreamer,
-  gst-libav,
-  gst-plugins-base,
-  gst-plugins-good,
-  gst-plugins-bad,
-  gst-plugins-ugly,
+  gst_all_1,
   xdg-utils,
   xclip,
   wl-clipboard,
   nix-update-script,
   nixosTests,
+  dejavu_fonts,
+  makeFontsConf,
 }:
-
+let
+  sbcl = sbcl_2_4_6;
+  customFontsConf = makeFontsConf {
+    fontDirectories = [
+      dejavu_fonts
+    ];
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nyxt";
   version = "3.12.0";
@@ -41,26 +45,30 @@ stdenv.mkDerivation (finalAttrs: {
     stripRoot = false;
   };
 
-  nativeBuildInputs = [ wrapGAppsHook3 ];
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    gobject-introspection
+    pkg-config
+  ];
 
   buildInputs = [
     sbcl
-    # for groveller
-    pkg-config
     libfixposix
-    # for gappsWrapper
-    gobject-introspection
     gsettings-desktop-schemas
     glib-networking
     gtk3
-    gstreamer
-    gst-libav
-    gst-plugins-base
-    gst-plugins-good
-    gst-plugins-bad
-    gst-plugins-ugly
+    webkitgtk_4_1
+    gst_all_1.gstreamer
+    gst_all_1.gst-libav
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
+    dejavu_fonts
   ];
 
+  FONTCONFIG_FILE = customFontsConf;
+
   # for cffi
   env.LD_LIBRARY_PATH = lib.makeLibraryPath [
     glib
@@ -79,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     export CL_SOURCE_REGISTRY="$(pwd)/_build//"
     export ASDF_OUTPUT_TRANSLATIONS="$(pwd):$(pwd)"
     export PREFIX="$out"
-    export NYXT_VERSION="$version"
+    export NYXT_VERSION="${finalAttrs.version}"
   '';
 
   # don't refresh from git
@@ -97,6 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
         wl-clipboard
       ]
     }")
+    gappsWrapperArgs+=(--set FONTCONFIG_FILE "${customFontsConf}")
   '';
 
   # prevent corrupting core in exe
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b28294bd1e25..a39813ff274d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2346,17 +2346,7 @@ with pkgs;
     withCloudUi = true;
   };
 
-  nyxt = callPackage ../applications/networking/browsers/nyxt {
-    sbcl = sbcl_2_4_6;
-    inherit (gst_all_1)
-      gstreamer
-      gst-libav
-      gst-plugins-base
-      gst-plugins-good
-      gst-plugins-bad
-      gst-plugins-ugly
-      ;
-  };
+  nyxt = callPackage ../applications/networking/browsers/nyxt { };
 
   nodejs = nodejs_24;
   nodejs-slim = nodejs-slim_24;
