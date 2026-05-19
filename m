From: "Elliot Speck (arcayr)" <git@arcayr.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gimp: 3.0.8 -> 3.2.4
Date: Tue, 19 May 2026 05:35:03 +0000
Message-ID: <521822.patch.5e1c1a4a4c90@nixpkgs.nixlore.dev>
In-Reply-To: <521822@nixpkgs.nixlore.dev>
References: <521822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521822/commits/5e1c1a4a4c90fc86da31a11ea5b07e5149fe630d
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/gimp/default.nix   | 46 ++-----------------
 .../gimp/hardcode-plugin-interpreters.patch   |  8 ----
 2 files changed, 4 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/applications/graphics/gimp/hardcode-plugin-interpreters.patch

diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index 26ab57b51e9e..2fc8198eae11 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -60,7 +60,7 @@
   gexiv2,
   harfbuzz,
   makeFontsConf,
-  mypaint-brushes1,
+  mypaint-brushes,
   libwebp,
   libheif,
   gjs,
@@ -84,7 +84,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gimp";
-  version = "3.0.8";
+  version = "3.2.4";
 
   outputs = [
     "out"
@@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://download.gimp.org/gimp/v${lib.versions.majorMinor finalAttrs.version}/gimp-${finalAttrs.version}.tar.xz";
-    hash = "sha256-/rSYrMAbJoJ8/x/5Wqj7gs3Wpg16v3c8/NGavq/KM4Y=";
+    hash = "sha256-cxK8U+nG0tAFbKe5PxxrmHB5Rt2TT3FMIbh0bstgFYg=";
   };
 
   patches = [
@@ -105,44 +105,11 @@ stdenv.mkDerivation (finalAttrs: {
       cc_version = stdenv.cc.cc.name;
     })
 
-    # Use absolute paths instead of relying on PATH
-    # to make sure plug-ins are loaded by the correct interpreter.
-    # TODO: This now only appears to be used on Windows.
-    (replaceVars ./hardcode-plugin-interpreters.patch {
-      python_interpreter = python.interpreter;
-      PYTHON_EXE = null;
-    })
-
     # D-Bus configuration is not available in the build sandbox
     # so we need to pick up the one from the package.
     (replaceVars ./tests-dbus-conf.patch {
       session_conf = "${dbus.out}/share/dbus-1/session.conf";
     })
-
-    # Allow calling tests from other directories.
-    # Required for the next patch.
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/gimp/-/commit/fd58ab3bee7a79cb0a7870c6858f3b64c84a7917.patch";
-      hash = "sha256-fpysKWwt5rilqp7ukdWx7kutkDquL/6YhYjR1zQfu/Q=";
-    })
-
-    # Do not go through ui for save-and-export test.
-    # https://gitlab.gnome.org/GNOME/gimp/-/issues/15763
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/gimp/-/commit/608ad0a528b5b31101c021d96aeb95558d207497.patch";
-      hash = "sha256-0oA5u+uAT0l3WT90fy0RGOR8xy/fGIHevBb69oUzfGs=";
-      excludes = [
-        # Other changes would prevent deletion, removing it from build is sufficient.
-        "app/tests/test-save-and-export.c"
-      ];
-    })
-
-    # Disable broken UI tests.
-    # https://gitlab.gnome.org/GNOME/gimp/-/issues/15763
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/gimp/-/commit/c34fe3e94f1019eafcb38edf1c07bff12a57431e.patch";
-      hash = "sha256-yVauEpoGEOIfCXnGnWMGWjXbIDizDhJ3hipeCy3XSBM=";
-    })
   ];
 
   nativeBuildInputs = [
@@ -216,7 +183,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxmu
     glib-networking
     libmypaint
-    mypaint-brushes1
+    mypaint-brushes
     qoi
 
     # New file dialogue crashes with “Icon 'image-missing' not present in theme Symbolic” without an icon theme.
@@ -289,11 +256,6 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs \
       plug-ins/python/{colorxhtml,file-openraster,foggify,gradients-save-as-css,histogram-export,palette-offset,palette-sort,palette-to-gradient,python-eval,spyro-plus}.py
 
-    # Use Python from environment not from Meson.
-    # https://gitlab.gnome.org/GNOME/gimp/-/merge_requests/2607
-    substituteInPlace meson.build \
-      --replace-fail "import('python').find_installation()" "import('python').find_installation('python3')"
-
     # Broken test
     # https://github.com/NixOS/nixpkgs/pull/484971#issuecomment-3846759517
     substituteInPlace app/tests/meson.build \
diff --git a/pkgs/applications/graphics/gimp/hardcode-plugin-interpreters.patch b/pkgs/applications/graphics/gimp/hardcode-plugin-interpreters.patch
deleted file mode 100644
index 6a0ec0af6262..000000000000
--- a/pkgs/applications/graphics/gimp/hardcode-plugin-interpreters.patch
+++ /dev/null
@@ -1,8 +0,0 @@
---- a/plug-ins/python/pygimp.interp.in
-+++ b/plug-ins/python/pygimp.interp.in
-@@ -2,4 +2,4 @@ python=@PYTHON_EXE@
- python3=@PYTHON_EXE@
- /usr/bin/python=@PYTHON_EXE@
- /usr/bin/python3=@PYTHON_EXE@
--:Python:E::py::python3:
-+:Python:E::py::@python_interpreter@:
