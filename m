From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gplates: migrate to by-name
Date: Fri, 08 May 2026 06:13:45 +0000
Message-ID: <517941.patch.dd4cf940e60a@nixpkgs.nixlore.dev>
In-Reply-To: <517941@nixpkgs.nixlore.dev>
References: <517941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517941/commits/dd4cf940e60a3b65cd69b9b297f0bd0e6d45f8e2
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/gplates/default.nix          | 89 -------------------
 pkgs/by-name/gp/gplates/package.nix           | 87 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 87 insertions(+), 91 deletions(-)
 delete mode 100644 pkgs/applications/science/misc/gplates/default.nix
 create mode 100644 pkgs/by-name/gp/gplates/package.nix

diff --git a/pkgs/applications/science/misc/gplates/default.nix b/pkgs/applications/science/misc/gplates/default.nix
deleted file mode 100644
index 353600b8cc90..000000000000
--- a/pkgs/applications/science/misc/gplates/default.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  doxygen,
-  graphviz,
-  boost,
-  cgal,
-  gdal,
-  glew,
-  gmp,
-  libGL,
-  libGLU,
-  libsm,
-  mpfr,
-  proj,
-  python3,
-  qtxmlpatterns,
-  qwt,
-  wrapQtAppsHook,
-}:
-
-let
-  python = python3.withPackages (
-    ps: with ps; [
-      numpy
-    ]
-  );
-  boost' = boost.override {
-    enablePython = true;
-    inherit python;
-  };
-  cgal' = cgal.override {
-    boost = boost';
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gplates";
-  version = "2.5";
-
-  src = fetchFromGitHub {
-    owner = "GPlates";
-    repo = "GPlates";
-    rev = "GPlates-${finalAttrs.version}";
-    hash = "sha256-3fEwm5EKK9RcRbnyUejgwfjdsXaujjZjoMbq/BbVMeM=";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "qwt-6.3-compile-error-fix.patch";
-      url = "https://github.com/GPlates/GPlates/commit/c4680ebe54f4535909085feacecd66410a91ff98.patch";
-      hash = "sha256-mw5+GLayMrmcSDd1ai+0JTuY3iedHT9u2kx5Dd2wMjg=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    doxygen
-    graphviz
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    boost'
-    cgal'
-    gdal
-    glew
-    gmp
-    libGL
-    libGLU
-    libsm
-    mpfr
-    proj
-    python
-    qtxmlpatterns
-    qwt
-  ];
-
-  meta = {
-    description = "Desktop software for the interactive visualisation of plate-tectonics";
-    mainProgram = "gplates";
-    homepage = "https://www.gplates.org";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.all;
-    broken = stdenv.hostPlatform.isDarwin; # FIX: this check: https://github.com/GPlates/GPlates/blob/gplates/cmake/modules/Config_h.cmake#L72
-  };
-})
diff --git a/pkgs/by-name/gp/gplates/package.nix b/pkgs/by-name/gp/gplates/package.nix
new file mode 100644
index 000000000000..ba6fcc3ff565
--- /dev/null
+++ b/pkgs/by-name/gp/gplates/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  doxygen,
+  graphviz,
+  boost,
+  cgal,
+  gdal,
+  glew,
+  gmp,
+  libGL,
+  libGLU,
+  libsm,
+  mpfr,
+  proj,
+  python3,
+  libsForQt5,
+}:
+
+let
+  python = python3.withPackages (
+    ps: with ps; [
+      numpy
+    ]
+  );
+  boost' = boost.override {
+    enablePython = true;
+    inherit python;
+  };
+  cgal' = cgal.override {
+    boost = boost';
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gplates";
+  version = "2.5";
+
+  src = fetchFromGitHub {
+    owner = "GPlates";
+    repo = "GPlates";
+    rev = "GPlates-${finalAttrs.version}";
+    hash = "sha256-3fEwm5EKK9RcRbnyUejgwfjdsXaujjZjoMbq/BbVMeM=";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "qwt-6.3-compile-error-fix.patch";
+      url = "https://github.com/GPlates/GPlates/commit/c4680ebe54f4535909085feacecd66410a91ff98.patch";
+      hash = "sha256-mw5+GLayMrmcSDd1ai+0JTuY3iedHT9u2kx5Dd2wMjg=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    doxygen
+    graphviz
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    boost'
+    cgal'
+    gdal
+    glew
+    gmp
+    libGL
+    libGLU
+    libsm
+    mpfr
+    proj
+    python
+    libsForQt5.qtxmlpatterns
+    libsForQt5.qwt
+  ];
+
+  meta = {
+    description = "Desktop software for the interactive visualisation of plate-tectonics";
+    mainProgram = "gplates";
+    homepage = "https://www.gplates.org";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.all;
+    broken = stdenv.hostPlatform.isDarwin; # FIX: this check: https://github.com/GPlates/GPlates/blob/gplates/cmake/modules/Config_h.cmake#L72
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e04af46a5ff5..f547448adeaa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11619,8 +11619,6 @@ with pkgs;
     cudaSupport = true;
   };
 
-  gplates = libsForQt5.callPackage ../applications/science/misc/gplates { };
-
   megam = callPackage ../applications/science/misc/megam {
     inherit (ocaml-ng.ocamlPackages_4_14) ocaml;
   };
