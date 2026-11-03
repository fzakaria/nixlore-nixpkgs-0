From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] proxsuite: 0.7.3 -> 0.8.2
Date: Tue, 03 Nov 2026 17:58:47 +0000
Message-ID: <582768.patch.4ad7b41c0641@nixpkgs.nixlore.dev>
In-Reply-To: <582768@nixpkgs.nixlore.dev>
References: <582768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582768/commits/4ad7b41c064136dc576bbba38759f20e242b1517
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/simple-robotics/proxsuite/compare/v0.7.3...v0.8.2
---
 .../proxsuite/fix-cmake-python-version.patch  | 14 --------
 pkgs/by-name/pr/proxsuite/package.nix         | 33 ++++++++-----------
 2 files changed, 14 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/by-name/pr/proxsuite/fix-cmake-python-version.patch

diff --git a/pkgs/by-name/pr/proxsuite/fix-cmake-python-version.patch b/pkgs/by-name/pr/proxsuite/fix-cmake-python-version.patch
deleted file mode 100644
index f880f7fb9df4..000000000000
--- a/pkgs/by-name/pr/proxsuite/fix-cmake-python-version.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/bindings/python/CMakeLists.txt b/bindings/python/CMakeLists.txt
-index 07678691f..1d85e5eb2 100644
---- a/bindings/python/CMakeLists.txt
-+++ b/bindings/python/CMakeLists.txt
-@@ -31,6 +31,9 @@ execute_process(
-   OUTPUT_STRIP_TRAILING_WHITESPACE
-   OUTPUT_VARIABLE nanobind_ROOT
- )
-+if(NOT Python_VERSION AND Python3_VERSION)
-+  set(Python_VERSION ${Python3_VERSION})
-+endif()
- find_package(nanobind CONFIG)
- cmake_policy(POP)
- if(NOT nanobind_FOUND)
diff --git a/pkgs/by-name/pr/proxsuite/package.nix b/pkgs/by-name/pr/proxsuite/package.nix
index 666c8e5eb248..2d56b5042957 100644
--- a/pkgs/by-name/pr/proxsuite/package.nix
+++ b/pkgs/by-name/pr/proxsuite/package.nix
@@ -9,6 +9,7 @@
 
   # buildInputs
   jrl-cmakemodules,
+  llvmPackages,
 
   # propagatedBuildInputs
   cereal,
@@ -19,25 +20,21 @@
   ctestCheckHook,
 
   # checkInputs
+  catch2_3,
   matio,
 
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "proxsuite";
-  version = "0.7.3";
+  version = "0.8.2";
 
   src = fetchFromGitHub {
     owner = "simple-robotics";
     repo = "proxsuite";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qJZQV9vNLQ/rtPMRdAfjwrYExyyDC2OP8uVeywkQ56Y=";
+    hash = "sha256-zAYQJeUuLwNwyoV2QCpKp7YzJv7hLTwUQwMCWHYI5vo=";
   };
 
-  patches = [
-    # Set Python_VERSION to Python3_VERSION if not already set
-    ./fix-cmake-python-version.patch
-  ];
-
   outputs = [
     "doc"
     "out"
@@ -45,8 +42,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
     (lib.cmakeBool "BUILD_DOCUMENTATION" true)
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "BUILD_WITH_OPENMP_SUPPORT" true)
+    (lib.cmakeBool "BUILD_WITH_VECTORIZATION_SUPPORT" true)
     (lib.cmakeBool "INSTALL_DOCUMENTATION" true)
     (lib.cmakeBool "BUILD_PYTHON_INTERFACE" pythonSupport)
+    (lib.cmakeBool "GENERATE_PYTHON_STUBS" pythonSupport)
   ];
 
   strictDeps = true;
@@ -58,7 +59,10 @@ stdenv.mkDerivation (finalAttrs: {
       python3Packages.pythonImportsCheckHook
     ];
 
-  buildInputs = [ jrl-cmakemodules ];
+  buildInputs = [
+    jrl-cmakemodules
+  ]
+  ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
 
   propagatedBuildInputs = [
     cereal
@@ -70,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeCheckInputs = [ ctestCheckHook ];
 
   checkInputs = [
+    catch2_3
     matio
   ]
   ++ lib.optionals pythonSupport [
@@ -77,20 +82,9 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.scipy
   ];
 
-  ctestFlags = lib.optionals (stdenv.hostPlatform.system == "aarch64-linux") [
-    "--exclude-regex"
-    "sparse maros meszaros using the API"
-  ];
-
   # Fontconfig error: Cannot load default config file: No such file: (null)
   env.FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
 
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals stdenv.cc.isClang [
-      "-Wno-error=missing-template-arg-list-after-template-kw"
-    ]
-  );
-
   # Fontconfig error: No writable cache directories
   preBuild = "export XDG_CACHE_HOME=$(mktemp -d)";
 
@@ -100,6 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
+    changelog = "https://github.com/Simple-Robotics/proxsuite/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Advanced Proximal Optimization Toolbox";
     homepage = "https://github.com/Simple-Robotics/proxsuite";
     license = lib.licenses.bsd2;
