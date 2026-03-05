From: "miruku" <miruku@miruku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.pyvex: 9.2.154 -> 9.2.204
Date: Thu, 05 Mar 2026 12:05:48 +0000
Message-ID: <496866.patch.1c887459d696@nixpkgs.nixlore.dev>
In-Reply-To: <496866@nixpkgs.nixlore.dev>
References: <496866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496866/commits/1c887459d696a84dde7b96dcafd1af30e9ffa09b
X-GitHub-Login: misaka18931
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyvex/default.nix          | 79 ++++++++++++-------
 1 file changed, 50 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/pyvex/default.nix b/pkgs/development/python-modules/pyvex/default.nix
index e707085be503..1af2a27c4a64 100644
--- a/pkgs/development/python-modules/pyvex/default.nix
+++ b/pkgs/development/python-modules/pyvex/default.nix
@@ -1,57 +1,76 @@
 {
   lib,
   stdenv,
-  bitstring,
   buildPythonPackage,
-  buildPackages,
+  fetchFromGitHub,
+  cmake,
+  ninja,
   cffi,
-  fetchPypi,
-  pycparser,
-  setuptools,
+  scikit-build-core,
+  bitstring,
+  pytestCheckHook,
+  pytest-xdist,
+  sphinxHook,
+  furo,
+  myst-parser,
+  sphinx-autodoc-typehints,
 }:
 
 buildPythonPackage rec {
   pname = "pyvex";
-  version = "9.2.154";
+  version = "9.2.204";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-a3ei2w66v18QKAofpPvDUoM42zHRHPrNQic+FE+rLKY=";
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "angr";
+    repo = pname;
+    tag = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-FzvJrAWPqKb0nrk6Y2iAu8TMRx81/BbUlrjf86gvySo=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    cmake
+    ninja
+    scikit-build-core
+    cffi
+  ];
 
   dependencies = [
     bitstring
     cffi
-    pycparser
   ];
 
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  dontUseCmakeConfigure = true;
 
-  nativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [
+    sphinxHook
+    furo
+    myst-parser
+    sphinx-autodoc-typehints
+  ];
+
+  sphinxBuilders = [
+    "html"
+    "man"
+  ];
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace vex/Makefile-gcc \
       --replace-fail '/usr/bin/ar' 'ar'
   '';
 
-  setupPyBuildFlags = lib.optionals stdenv.hostPlatform.isLinux [
-    "--plat-name"
-    "linux"
+  nativeCheckInputs = [
+    pytest-xdist
+    pytestCheckHook
   ];
 
-  preBuild = ''
-    export CC=${stdenv.cc.targetPrefix}cc
-    substituteInPlace pyvex_c/Makefile \
-      --replace-fail 'AR=ar' 'AR=${stdenv.cc.targetPrefix}ar'
-  '';
-
-  # No tests are available on PyPI, GitHub release has tests
-  # Switch to GitHub release after all angr parts are present
-  doCheck = false;
-
   pythonImportsCheck = [ "pyvex" ];
 
   meta = {
@@ -59,9 +78,11 @@ buildPythonPackage rec {
     homepage = "https://github.com/angr/pyvex";
     license = with lib.licenses; [
       bsd2
-      gpl3Plus
-      lgpl3Plus
+      gpl2Only
+    ];
+    maintainers = with lib.maintainers; [
+      fab
+      misaka18931
     ];
-    maintainers = with lib.maintainers; [ fab ];
   };
 }
