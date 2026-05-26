From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] materialx: 1.39.4 -> 1.39.5; migrate to pkgs/by-name
Date: Tue, 26 May 2026 17:54:34 +0000
Message-ID: <524524.patch.10a35c9f4f55@nixpkgs.nixlore.dev>
In-Reply-To: <524524@nixpkgs.nixlore.dev>
References: <524524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524524/commits/10a35c9f4f55685c5197c710805c905b2966deff
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AcademySoftwareFoundation/MaterialX/compare/v1.39.4...v1.39.5

Changelog: https://github.com/AcademySoftwareFoundation/MaterialX/blob/v1.39.5/CHANGELOG.md
---
 pkgs/by-name/ma/materialx/package.nix         | 89 +++++++++++++++++++
 .../python-modules/materialx/default.nix      | 72 ---------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  7 +-
 4 files changed, 95 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/by-name/ma/materialx/package.nix
 delete mode 100644 pkgs/development/python-modules/materialx/default.nix

diff --git a/pkgs/by-name/ma/materialx/package.nix b/pkgs/by-name/ma/materialx/package.nix
new file mode 100644
index 000000000000..dbb9473444bc
--- /dev/null
+++ b/pkgs/by-name/ma/materialx/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libGL,
+  libx11,
+  libxt,
+  imath,
+  openimageio,
+  python3Packages,
+  pythonSupport ? false,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "materialx";
+  version = "1.39.5";
+
+  src = fetchFromGitHub {
+    owner = "AcademySoftwareFoundation";
+    repo = "MaterialX";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-7aY1SI5b5hVjvTtucQh6XpkwkhPZWDhsTVYLKM667/k=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optional pythonSupport python3Packages.python
+  ++ lib.optional (
+    pythonSupport && stdenv.buildPlatform == stdenv.hostPlatform
+  ) python3Packages.pythonImportsCheckHook;
+
+  buildInputs = [
+    imath
+    openimageio
+    libGL
+  ];
+
+  # create meta package providing dist-info for python3Packages.materialx
+  propagatedBuildInputs =
+    lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      libx11
+      libxt
+    ]
+    ++ lib.optionals pythonSupport [
+      (python3Packages.mkPythonMetaPackage {
+        inherit (finalAttrs) pname version meta;
+      })
+    ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "MATERIALX_BUILD_OIIO" true)
+    (lib.cmakeBool "MATERIALX_BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "MATERIALX_BUILD_PYTHON" pythonSupport)
+    (lib.cmakeBool "MATERIALX_BUILD_GEN_MSL" true)
+  ];
+
+  pythonImportsCheck = [ "MaterialX" ];
+
+  postInstall = lib.optionalString pythonSupport ''
+    # Make python lib properly accessible
+    target_dir=$out/${python3Packages.python.sitePackages}
+    mkdir -p $(dirname $target_dir)
+    # required for cmake to find the bindings, when included in other projects
+    ln -s $out/python $target_dir
+  '';
+
+  passthru = {
+    tests = {
+      cmake-config = testers.hasCmakeConfigModules {
+        moduleNames = [ "MaterialX" ];
+        package = finalAttrs.finalPackage;
+      };
+    };
+  };
+
+  meta = {
+    changelog = "https://github.com/AcademySoftwareFoundation/MaterialX/blob/v${finalAttrs.version}/CHANGELOG.md";
+    description = "Open standard for representing rich material and look-development content in computer graphics";
+    homepage = "https://materialx.org";
+    maintainers = with lib.maintainers; [ gador ];
+    platforms = lib.platforms.unix;
+    license = lib.licenses.asl20;
+  };
+})
diff --git a/pkgs/development/python-modules/materialx/default.nix b/pkgs/development/python-modules/materialx/default.nix
deleted file mode 100644
index 21db4a4f35bc..000000000000
--- a/pkgs/development/python-modules/materialx/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  fetchFromGitHub,
-  cmake,
-  setuptools,
-  libx11,
-  libxt,
-  libGL,
-  openimageio,
-  imath,
-  python,
-}:
-
-buildPythonPackage rec {
-  pname = "materialx";
-  version = "1.39.4";
-
-  src = fetchFromGitHub {
-    owner = "AcademySoftwareFoundation";
-    repo = "MaterialX";
-    rev = "v${version}";
-    hash = "sha256-XNfXOC76zM5Ns2DyyE3mKCJ1iJaszs1M0rBdVLRDo8E=";
-  };
-
-  pyproject = false;
-
-  nativeBuildInputs = [
-    cmake
-    setuptools
-  ];
-
-  buildInputs = [
-    openimageio
-    imath
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    libx11
-    libxt
-    libGL
-  ];
-
-  cmakeFlags = [
-    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
-    (lib.cmakeBool "MATERIALX_BUILD_OIIO" true)
-    (lib.cmakeBool "MATERIALX_BUILD_SHARED_LIBS" true)
-    (lib.cmakeBool "MATERIALX_BUILD_PYTHON" true)
-    (lib.cmakeBool "MATERIALX_BUILD_GEN_MSL" (
-      stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin
-    ))
-  ];
-
-  pythonImportsCheck = [ "MaterialX" ];
-
-  postInstall = ''
-    # Make python lib properly accessible
-    target_dir=$out/${python.sitePackages}
-    mkdir -p $(dirname $target_dir)
-    # required for cmake to find the bindings, when included in other projects
-    ln -s $out/python $target_dir
-  '';
-
-  meta = {
-    changelog = "https://github.com/AcademySoftwareFoundation/MaterialX/blob/${src.rev}/CHANGELOG.md";
-    description = "Open standard for representing rich material and look-development content in computer graphics";
-    homepage = "https://materialx.org";
-    maintainers = [ lib.maintainers.gador ];
-    platforms = lib.platforms.unix;
-    license = lib.licenses.mpl20;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 40a7918d215f..6f6f93b8b06f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1831,8 +1831,6 @@ with pkgs;
 
   kaggle = with python3Packages; toPythonApplication kaggle;
 
-  materialx = with python3Packages; toPythonApplication materialx;
-
   # while building documentation meson may want to run binaries for host
   # which needs an emulator
   # example of an error which this fixes
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ab9c91f5b506..566401db4794 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9680,7 +9680,12 @@ self: super: with self; {
 
   material-color-utilities = callPackage ../development/python-modules/material-color-utilities { };
 
-  materialx = callPackage ../development/python-modules/materialx { };
+  materialx = toPythonModule (
+    pkgs.materialx.override {
+      python3Packages = self;
+      pythonSupport = true;
+    }
+  );
 
   materialyoucolor = callPackage ../development/python-modules/materialyoucolor { };
 
