From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.shiboken6: enable strictDeps, structuredAttrs, fix cross
Date: Sun, 31 May 2026 10:39:19 +0000
Message-ID: <526288.patch.41f7df1cc187@nixpkgs.nixlore.dev>
In-Reply-To: <526288@nixpkgs.nixlore.dev>
References: <526288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526288/commits/41f7df1cc187c66f448cda05939f12d8e5b485ac
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shiboken6/default.nix      | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/shiboken6/default.nix b/pkgs/development/python-modules/shiboken6/default.nix
index 7492add38e8e..ab2f8d95c7fc 100644
--- a/pkgs/development/python-modules/shiboken6/default.nix
+++ b/pkgs/development/python-modules/shiboken6/default.nix
@@ -5,11 +5,17 @@
   shiboken6-generator,
   numpy,
   cmake,
+  ninja,
   stdenv,
+  buildPackages,
 }:
 
 let
   stdenv' = if stdenv.cc.isClang then stdenv else llvmPackages.stdenv;
+  pythonWithPackages = python.pythonOnBuildForHost.withPackages (ps: [
+    ps.packaging
+    ps.setuptools
+  ]);
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "shiboken6";
@@ -20,11 +26,8 @@ stdenv'.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    python.pkgs.ninja
-    (python.pythonOnBuildForHost.withPackages (ps: [
-      ps.packaging
-      ps.setuptools
-    ]))
+    ninja
+    pythonWithPackages
   ];
 
   propagatedNativeBuildInputs = [
@@ -36,10 +39,14 @@ stdenv'.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin python.pkgs.qt6.darwinVersionInputs;
 
+  strictDeps = true;
+
   cmakeFlags = [
     "-DBUILD_TESTS=OFF"
     "-DNUMPY_INCLUDE_DIR=${numpy.coreIncludeDir}"
     "-Dis_pyside6_superproject_build=1"
+    # Upstream variable explicitly provided to help with cross-compilation
+    "-DQFP_PYTHON_HOST_PATH=${pythonWithPackages.interpreter}"
   ];
 
   # We intentionally use single quotes around `${BASH}` since it expands from a CMake
@@ -57,12 +64,14 @@ stdenv'.mkDerivation (finalAttrs: {
   postInstall = ''
     cd ../../..
     chmod +w .
-    python3 setup.py egg_info --build-type=shiboken6
+    python3 setup.py egg_info --build-type=shiboken6 --qtpaths=${lib.getExe' buildPackages.python3.pkgs.qt6.qtbase "qtpaths"}
     cp -r shiboken6.egg-info $out/${python.sitePackages}/
   '';
 
   dontWrapQtApps = true;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Generator for the pyside6 Qt bindings - Python library";
     license = with lib.licenses; [
