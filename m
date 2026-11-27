From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] appstream: 1.1.3 -> 1.2.3
Date: Fri, 27 Nov 2026 15:11:15 +0000
Message-ID: <594220.patch.cb6e33a9060b@nixpkgs.nixlore.dev>
In-Reply-To: <594220@nixpkgs.nixlore.dev>
References: <594220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594220/commits/cb6e33a9060bb35bf42e1cbe6d64b982170cb218
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/ximion/appstream/blob/v1.2.3/NEWS
(cherry picked from commit fde436f93550820ae353a06177814917ad524687)
---
 .../libraries/appstream/default.nix           | 38 +++++++------------
 .../libraries/appstream/fix-paths.patch       | 17 ---------
 2 files changed, 14 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/development/libraries/appstream/fix-paths.patch

diff --git a/pkgs/development/libraries/appstream/default.nix b/pkgs/development/libraries/appstream/default.nix
index 095a87c4d853..8b9e53a605e1 100644
--- a/pkgs/development/libraries/appstream/default.nix
+++ b/pkgs/development/libraries/appstream/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   buildPackages,
-  replaceVars,
   fetchFromGitHub,
   meson,
   mesonEmulatorHook,
@@ -18,7 +17,6 @@
   libxslt,
   libstemmer,
   glib,
-  xapian,
   libxml2,
   libxmlb,
   libfyaml,
@@ -28,10 +26,10 @@
   vala,
   curl,
   cairo,
-  gdk-pixbuf,
   pango,
-  librsvg,
   bash-completion,
+  vips,
+  wayland,
   systemd,
   nixosTests,
   testers,
@@ -43,7 +41,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "appstream";
-  version = "1.1.3";
+  version = "1.2.3";
 
   outputs = [
     "out"
@@ -54,16 +52,11 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ximion";
     repo = "appstream";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-z9HmTYOjglki+ID7GPMf3jGLOAkxLqJd4+GsIR3W3u4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SNVM2luS/bgxg0JfxuSQNel3SaKTu9ZTbJ14vV8V1jo=";
   };
 
   patches = [
-    # Fix hardcoded paths
-    (replaceVars ./fix-paths.patch {
-      libstemmer_includedir = "${lib.getDev libstemmer}/include";
-    })
-
     # Allow installing installed tests to a separate output.
     ./installed-tests-path.patch
   ];
@@ -103,32 +96,29 @@ stdenv.mkDerivation (finalAttrs: {
     libblake3
     libstemmer
     glib
-    xapian
     libxml2
     libxmlb
     libfyaml
     curl
     cairo
-    gdk-pixbuf
     pango
-    librsvg
     bash-completion
+    vips
+    wayland
   ]
   ++ lib.optionals withSystemd [
     systemd
   ];
 
   mesonFlags = [
-    "-Dapidocs=false"
-    "-Dc_args=-Wno-error=missing-include-dirs"
-    "-Ddocs=false"
-    "-Dvapi=true"
-    "-Dinstalled_test_prefix=${placeholder "installedTests"}"
-    "-Dcompose=true"
+    (lib.mesonBool "apidocs" false)
+    (lib.mesonBool "compose" true)
+    (lib.mesonBool "docs" false)
     (lib.mesonBool "gir" withIntrospection)
-  ]
-  ++ lib.optionals (!withSystemd) [
-    "-Dsystemd=false"
+    (lib.mesonBool "systemd" withSystemd)
+    (lib.mesonBool "vapi" true)
+    (lib.mesonOption "c_args" "-Wno-error=missing-include-dirs")
+    (lib.mesonOption "installed_test_prefix" "${placeholder "installedTests"}")
   ];
 
   passthru.tests = {
diff --git a/pkgs/development/libraries/appstream/fix-paths.patch b/pkgs/development/libraries/appstream/fix-paths.patch
deleted file mode 100644
index 8ad11abecada..000000000000
--- a/pkgs/development/libraries/appstream/fix-paths.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/meson.build b/meson.build
-index 5e7f57d5..3fe89e8c 100644
---- a/meson.build
-+++ b/meson.build
-@@ -171,10 +171,10 @@ endif
- stemmer_inc_dirs = include_directories()
- if get_option('stemming')
-     stemmer_lib = cc.find_library('stemmer', required: true)
--    stemmer_inc_dirs = include_directories(['/usr/include'])
-+    stemmer_inc_dirs = include_directories(['@libstemmer_includedir@'])
-     if not cc.has_header('libstemmer.h')
-         if cc.has_header('libstemmer/libstemmer.h')
--            stemmer_inc_dirs = include_directories('/usr/include/libstemmer')
-+            stemmer_inc_dirs = include_directories('@libstemmer_includedir@/libstemmer')
-         else
-             error('Unable to find Snowball header "libstemmer.h". Please ensure libstemmer/Snowball is installed properly in order to continue.')
-         endif
