From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] appcsxcad: migrate to pkgs/by-name, use qt6
Date: Thu, 04 Sep 2025 13:33:50 +0000
Message-ID: <440165.patch.10d80dc179af@nixpkgs.nixlore.dev>
In-Reply-To: <440165@nixpkgs.nixlore.dev>
References: <440165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440165/commits/10d80dc179afe0272abac68fba91ca6e4c7f45fc
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/appcsxcad/default.nix | 56 ------------------
 pkgs/by-name/ap/appcsxcad/package.nix         | 58 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 58 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/applications/science/electronics/appcsxcad/default.nix
 create mode 100644 pkgs/by-name/ap/appcsxcad/package.nix

diff --git a/pkgs/applications/science/electronics/appcsxcad/default.nix b/pkgs/applications/science/electronics/appcsxcad/default.nix
deleted file mode 100644
index 36b029b5f0dc..000000000000
--- a/pkgs/applications/science/electronics/appcsxcad/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  fetchFromGitHub,
-  cmake,
-  csxcad,
-  qcsxcad,
-  hdf5,
-  vtkWithQt5,
-  qtbase,
-  fparser,
-  tinyxml,
-  cgal,
-  boost,
-}:
-
-mkDerivation {
-  pname = "appcsxcad";
-  version = "unstable-2023-01-06";
-
-  src = fetchFromGitHub {
-    owner = "thliebig";
-    repo = "AppCSXCAD";
-    rev = "379ede4b8e00c11e8d0fb724c35547991b30c423";
-    hash = "sha256-L0ZEyovnfMzM7JuITBuhb4tJ2Aqgw52IiKEfEGq7Yo0=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs = [
-    csxcad
-    qcsxcad
-    hdf5
-    vtkWithQt5
-    qtbase
-    fparser
-    tinyxml
-    cgal
-    boost
-  ];
-
-  postFixup = ''
-    rm $out/bin/AppCSXCAD.sh
-  '';
-
-  meta = with lib; {
-    description = "Minimal Application using the QCSXCAD library";
-    mainProgram = "AppCSXCAD";
-    homepage = "https://github.com/thliebig/AppCSXCAD";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ matthuszagh ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/ap/appcsxcad/package.nix b/pkgs/by-name/ap/appcsxcad/package.nix
new file mode 100644
index 000000000000..ae9504c3d2fa
--- /dev/null
+++ b/pkgs/by-name/ap/appcsxcad/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  csxcad,
+  qcsxcad,
+  hdf5,
+  vtkWithQt6,
+  qt6,
+  fparser,
+  tinyxml,
+  cgal,
+  boost,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "appcsxcad";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "thliebig";
+    repo = "AppCSXCAD";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-KrsnCnRZRTbkgEH3hOETrYhseg5mCHPqhAbYyHlS3sk=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    csxcad
+    qcsxcad
+    hdf5
+    vtkWithQt6
+    qt6.qtbase
+    qt6.qtwayland
+    fparser
+    tinyxml
+    cgal
+    boost
+  ];
+
+  postFixup = ''
+    rm $out/bin/AppCSXCAD.sh
+  '';
+
+  meta = {
+    description = "Minimal Application using the QCSXCAD library";
+    mainProgram = "AppCSXCAD";
+    homepage = "https://github.com/thliebig/AppCSXCAD";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ matthuszagh ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b5364c7d48f..caf2dbb8db4f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14824,8 +14824,6 @@ with pkgs;
 
   ### SCIENCE / ELECTRONICS
 
-  appcsxcad = libsForQt5.callPackage ../applications/science/electronics/appcsxcad { };
-
   simulide_0_4_15 = callPackage ../by-name/si/simulide/package.nix { versionNum = "0.4.15"; };
   simulide_1_0_0 = callPackage ../by-name/si/simulide/package.nix { versionNum = "1.0.0"; };
   simulide_1_1_0 = callPackage ../by-name/si/simulide/package.nix { versionNum = "1.1.0"; };
