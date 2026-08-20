From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] python3Packages.pyvex: 9.2.154 -> 10.0.4
Date: Thu, 20 Aug 2026 23:03:09 +0000
Message-ID: <554851.patch.404280a1edce@nixpkgs.nixlore.dev>
In-Reply-To: <554851@nixpkgs.nixlore.dev>
References: <554851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554851/commits/404280a1edce9ecdf3989dd0ab6bd94763efc52d
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the bundled VEX sources and keep PyVEX in sync with angr.

https://github.com/angr/pyvex/releases/tag/v10.0.4

Assisted-by: OpenAI Codex (GPT-6)
---
 .../python-modules/pyvex/default.nix          | 55 +++++++++++--------
 1 file changed, 33 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/pyvex/default.nix b/pkgs/development/python-modules/pyvex/default.nix
index 6593f4c8cafa..72659fd0ae0c 100644
--- a/pkgs/development/python-modules/pyvex/default.nix
+++ b/pkgs/development/python-modules/pyvex/default.nix
@@ -5,52 +5,60 @@
   buildPythonPackage,
   buildPackages,
   cffi,
-  fetchPypi,
-  pycparser,
-  setuptools,
+  cmake,
+  fetchFromGitHub,
+  ninja,
+  pytestCheckHook,
+  pythonOlder,
+  scikit-build-core,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pyvex";
-  version = "9.2.154";
+  # Keep angr-management, angr, archinfo, cle, and pyvex in sync.
+  # nixpkgs-update: no auto update
+  version = "10.0.4";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-a3ei2w66v18QKAofpPvDUoM42zHRHPrNQic+FE+rLKY=";
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "angr";
+    repo = "pyvex";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3w7A9xYSYHh/o1JXpUllR4aUrW2MdUVdDR1ua7/gpCU=";
+    fetchSubmodules = true;
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    cffi
+    scikit-build-core
+  ];
 
   dependencies = [
     bitstring
     cffi
-    pycparser
   ];
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
-  nativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  dontUseCmakeConfigure = true;
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace vex/Makefile-gcc \
       --replace-fail '/usr/bin/ar' 'ar'
   '';
 
-  setupPyBuildFlags = lib.optionals stdenv.hostPlatform.isLinux [
-    "--plat-name"
-    "linux"
-  ];
-
   preBuild = ''
     export CC=${stdenv.cc.targetPrefix}cc
-    substituteInPlace pyvex_c/Makefile \
-      --replace-fail 'AR=ar' 'AR=${stdenv.cc.targetPrefix}ar'
   '';
 
-  # No tests are available on PyPI, GitHub release has tests
-  # Switch to GitHub release after all angr parts are present
-  doCheck = false;
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "pyvex" ];
 
@@ -60,8 +68,11 @@ buildPythonPackage (finalAttrs: {
     license = with lib.licenses; [
       bsd2
       gpl3Plus
-      lgpl3Plus
+      lgpl21Plus
+    ];
+    maintainers = with lib.maintainers; [
+      connornelson
+      fab
     ];
-    maintainers = with lib.maintainers; [ fab ];
   };
 })
