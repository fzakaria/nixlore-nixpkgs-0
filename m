From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tulip: migrate to by-name
Date: Tue, 14 Apr 2026 21:06:31 +0000
Message-ID: <510099.patch.1d3253a5111c@nixpkgs.nixlore.dev>
In-Reply-To: <510099@nixpkgs.nixlore.dev>
References: <510099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510099/commits/1d3253a5111c32066ac4c1dcf77d0ba18894baed
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/tulip/default.nix            | 83 ------------------
 pkgs/by-name/tu/tulip/package.nix             | 85 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 85 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/applications/science/misc/tulip/default.nix
 create mode 100644 pkgs/by-name/tu/tulip/package.nix

diff --git a/pkgs/applications/science/misc/tulip/default.nix b/pkgs/applications/science/misc/tulip/default.nix
deleted file mode 100644
index e1e58f93e02f..000000000000
--- a/pkgs/applications/science/misc/tulip/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libxml2,
-  freetype,
-  libGLU,
-  libGL,
-  glew,
-  qtbase,
-  wrapQtAppsHook,
-  autoPatchelfHook,
-  python3,
-  cmake,
-  libjpeg,
-  llvmPackages,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "tulip";
-  version = "5.7.4";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/auber/tulip-${version}_src.tar.gz";
-    hash = "sha256-7z21WkPi1v2AGishDmXZPAedMjgXPRnpUiHTzEnc5LY=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
-
-  buildInputs = [
-    libxml2
-    freetype
-    glew
-    libjpeg
-    qtbase
-    python3
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ llvmPackages.openmp ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libGLU
-    libGL
-  ];
-
-  qtWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ python3 ]}" ];
-
-  env.NIX_CFLAGS_COMPILE =
-    # error: invalid conversion from 'unsigned char*' to 'char*'
-    "-fpermissive "
-    + (lib.optionalString stdenv.hostPlatform.isDarwin (toString [
-      # fatal error: 'Python.h' file not found
-      "-I${python3}/include/${python3.libPrefix}"
-      # error: format string is not a string literal (potentially insecure)
-      "-Wno-format-security"
-    ]));
-
-  # FIXME: "make check" needs Docbook's DTD 4.4, among other things.
-  doCheck = false;
-
-  meta = {
-    description = "Visualization framework for the analysis and visualization of relational data";
-
-    longDescription = ''
-      Tulip is an information visualization framework dedicated to the
-      analysis and visualization of relational data.  Tulip aims to
-      provide the developer with a complete library, supporting the design
-      of interactive information visualization applications for relational
-      data that can be tailored to the problems he or she is addressing.
-    '';
-
-    homepage = "http://tulip.labri.fr/";
-
-    license = lib.licenses.gpl3Plus;
-
-    maintainers = [ ];
-    platforms = lib.platforms.all;
-    # The last successful Darwin Hydra build was in 2024
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/by-name/tu/tulip/package.nix b/pkgs/by-name/tu/tulip/package.nix
new file mode 100644
index 000000000000..07eb9781ad8d
--- /dev/null
+++ b/pkgs/by-name/tu/tulip/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libxml2,
+  freetype,
+  libGLU,
+  libGL,
+  glew,
+  qt5,
+  autoPatchelfHook,
+  python312,
+  cmake,
+  libjpeg,
+  llvmPackages,
+}:
+let
+  python3 = python312; # fails to build otherwise
+in
+
+stdenv.mkDerivation rec {
+  pname = "tulip";
+  version = "5.7.4";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/auber/tulip-${version}_src.tar.gz";
+    hash = "sha256-7z21WkPi1v2AGishDmXZPAedMjgXPRnpUiHTzEnc5LY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt5.wrapQtAppsHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  buildInputs = [
+    libxml2
+    freetype
+    glew
+    libjpeg
+    qt5.qtbase
+    python3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ llvmPackages.openmp ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libGLU
+    libGL
+  ];
+
+  qtWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ python3 ]}" ];
+
+  env.NIX_CFLAGS_COMPILE =
+    # error: invalid conversion from 'unsigned char*' to 'char*'
+    "-fpermissive "
+    + (lib.optionalString stdenv.hostPlatform.isDarwin (toString [
+      # fatal error: 'Python.h' file not found
+      "-I${python3}/include/${python3.libPrefix}"
+      # error: format string is not a string literal (potentially insecure)
+      "-Wno-format-security"
+    ]));
+
+  # FIXME: "make check" needs Docbook's DTD 4.4, among other things.
+  doCheck = false;
+
+  meta = {
+    description = "Visualization framework for the analysis and visualization of relational data";
+
+    longDescription = ''
+      Tulip is an information visualization framework dedicated to the
+      analysis and visualization of relational data.  Tulip aims to
+      provide the developer with a complete library, supporting the design
+      of interactive information visualization applications for relational
+      data that can be tailored to the problems he or she is addressing.
+    '';
+
+    homepage = "http://tulip.labri.fr/";
+
+    license = lib.licenses.gpl3Plus;
+
+    maintainers = [ ];
+    platforms = lib.platforms.all;
+    # The last successful Darwin Hydra build was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e057d28d0053..95edcf704802 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11251,10 +11251,6 @@ with pkgs;
 
   spyder = with python3.pkgs; toPythonApplication spyder;
 
-  tulip = libsForQt5.callPackage ../applications/science/misc/tulip {
-    python3 = python312; # fails to build otherwise
-  };
-
   ### SCIENCE / PHYSICS
 
   hepmc3 = callPackage ../development/libraries/physics/hepmc3 {
