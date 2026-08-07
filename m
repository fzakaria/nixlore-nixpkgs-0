From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] zxing-cpp: 3.0.2 -> 3.1.1
Date: Fri, 07 Aug 2026 14:53:02 +0000
Message-ID: <550199.patch.8d4e4d3de602@nixpkgs.nixlore.dev>
In-Reply-To: <550199@nixpkgs.nixlore.dev>
References: <550199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550199/commits/8d4e4d3de602b229ee27752bde89d228a9ba3916
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zxing-cpp/zxing-cpp/compare/v3.0.2...v3.1.1

Changelog: https://github.com/zxing-cpp/zxing-cpp/releases/tag/refs/tags/v3.1.1
---
 pkgs/by-name/zx/zxing-cpp/package.nix         |  4 +--
 .../python-modules/zxing-cpp/default.nix      | 35 ++++++++++---------
 2 files changed, 20 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/zx/zxing-cpp/package.nix b/pkgs/by-name/zx/zxing-cpp/package.nix
index 144452f524bf..8a6b3e6b0a3e 100644
--- a/pkgs/by-name/zx/zxing-cpp/package.nix
+++ b/pkgs/by-name/zx/zxing-cpp/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zxing-cpp";
-  version = "3.0.2";
+  version = "3.1.1";
 
   src = fetchFromGitHub {
     owner = "zxing-cpp";
     repo = "zxing-cpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZtjvHBnuPJkc9kU998jH7IPlX3jF/RGtLNWDzsb0v4A=";
+    hash = "sha256-dCqn2qYQGHY/nmwwkgd4uGoKp0YeQxWiHpS0Hhsm+UE=";
   };
 
   strictDeps = true;
diff --git a/pkgs/development/python-modules/zxing-cpp/default.nix b/pkgs/development/python-modules/zxing-cpp/default.nix
index 47e30e3667a2..d12b3db74505 100644
--- a/pkgs/development/python-modules/zxing-cpp/default.nix
+++ b/pkgs/development/python-modules/zxing-cpp/default.nix
@@ -1,14 +1,16 @@
 {
+  lib,
   buildPythonPackage,
   cmake,
-  setuptools-scm,
+  ninja,
+  scikit-build-core,
   numpy,
   pillow,
-  pybind11,
+  nanobind,
   libzxing-cpp,
-  pyprojectVersionPatchHook,
   pytestCheckHook,
   libzint,
+  python,
 }:
 
 buildPythonPackage {
@@ -18,32 +20,31 @@ buildPythonPackage {
 
   sourceRoot = "${libzxing-cpp.src.name}/wrappers/python";
 
-  # we don't need pybind11 in the root environment
-  # https://pybind11.readthedocs.io/en/stable/installing.html#include-with-pypi
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "pybind11[global]" "pybind11"
+  dontUseCmakeConfigure = true;
 
-    substituteInPlace setup.py \
-      --replace-fail "cfg = 'Debug' if self.debug else 'Release'" "cfg = 'Release'" \
-      --replace-fail "f'-DPython_EXECUTABLE={sys.executable}'," "f'-DPython_EXECUTABLE={sys.executable}', '-DZXING_DEPENDENCIES=LOCAL', '-DZXING_USE_BUNDLED_ZINT=OFF',"
-  '';
+  env = {
+    nanobind_DIR = "${nanobind}/${python.sitePackages}/nanobind/cmake";
+  };
 
-  dontUseCmakeConfigure = true;
+  cmakeFlags = [
+    (lib.cmakeBool "ZXING_USE_BUNDLED_ZINT" false)
+  ];
 
   build-system = [
-    setuptools-scm
-    pybind11
+    scikit-build-core
+    nanobind
   ];
 
   dependencies = [ numpy ];
 
   nativeBuildInputs = [
     cmake
-    pyprojectVersionPatchHook
+    ninja
   ];
 
-  buildInputs = [ libzint ];
+  buildInputs = [
+    libzint
+  ];
 
   nativeCheckInputs = [
     pillow
