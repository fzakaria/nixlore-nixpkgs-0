From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/59] octavePackages.image: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:46 +0000
Message-ID: <508480.patch.7ddb16756977@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/7ddb167569772b1fa4062247f12433ba80499517
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/im/image/package.nix              | 42 +++++++++++++++++++
 .../octave-modules/image/default.nix          | 42 -------------------
 pkgs/top-level/octave-packages.nix            |  9 ----
 3 files changed, 42 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/im/image/package.nix
 delete mode 100644 pkgs/development/octave-modules/image/default.nix

diff --git a/pkgs/development/octave-modules/by-name/im/image/package.nix b/pkgs/development/octave-modules/by-name/im/image/package.nix
new file mode 100644
index 000000000000..3a5df2b848cd
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/im/image/package.nix
@@ -0,0 +1,42 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+  mesa,
+  gnuplot,
+  makeFontsConf,
+  writableTmpDirAsHomeHook,
+}:
+
+buildOctavePackage rec {
+  pname = "image";
+  version = "2.20.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "sha256-X42X7X99GM6FSoF0u/gZ6eOnA7zRyyyosa0Vue8ylSI=";
+  };
+
+  nativeOctavePkgTestInputs = [
+    mesa
+    gnuplot
+    writableTmpDirAsHomeHook
+  ];
+
+  octavePkgTestEnv.FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/image/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Functions for processing images";
+    longDescription = ''
+      The Octave-forge Image package provides functions for processing
+      images. The package also provides functions for feature extraction,
+      image statistics, spatial and geometric transformations, morphological
+      operations, linear filtering, and much more.
+    '';
+  };
+}
diff --git a/pkgs/development/octave-modules/image/default.nix b/pkgs/development/octave-modules/image/default.nix
deleted file mode 100644
index 3a5df2b848cd..000000000000
--- a/pkgs/development/octave-modules/image/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-  mesa,
-  gnuplot,
-  makeFontsConf,
-  writableTmpDirAsHomeHook,
-}:
-
-buildOctavePackage rec {
-  pname = "image";
-  version = "2.20.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-X42X7X99GM6FSoF0u/gZ6eOnA7zRyyyosa0Vue8ylSI=";
-  };
-
-  nativeOctavePkgTestInputs = [
-    mesa
-    gnuplot
-    writableTmpDirAsHomeHook
-  ];
-
-  octavePkgTestEnv.FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
-
-  __structuredAttrs = true;
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/image/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Functions for processing images";
-    longDescription = ''
-      The Octave-forge Image package provides functions for processing
-      images. The package also provides functions for feature extraction,
-      image statistics, spatial and geometric transformations, morphological
-      operations, linear filtering, and much more.
-    '';
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 55b3e3c57593..c4629b15c763 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -69,15 +69,6 @@ makeScope newScope (
         inherit (pkgs) gsl;
       };
 
-      image = callPackage ../development/octave-modules/image {
-        inherit (pkgs)
-          mesa
-          gnuplot
-          makeFontsConf
-          writableTmpDirAsHomeHook
-          ;
-      };
-
       image-acquisition = callPackage ../development/octave-modules/image-acquisition { };
 
       instrument-control = callPackage ../development/octave-modules/instrument-control { };
