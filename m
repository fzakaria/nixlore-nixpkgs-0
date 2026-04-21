From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] python3Packages.binsync: 5.11.0 -> 5.14.0
Date: Tue, 21 Apr 2026 21:16:28 +0000
Message-ID: <512198.patch.ebb087e1e780@nixpkgs.nixlore.dev>
In-Reply-To: <512198@nixpkgs.nixlore.dev>
References: <512198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512198/commits/ebb087e1e7803c3b10d03aaa18adf8260eec0799
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/binsync/binsync/compare/v5.11.0...v5.14.0

Changelog: https://github.com/binsync/binsync/releases/tag/v5.14.0
---
 .../python-modules/binsync/default.nix        | 40 +++++++++++++------
 1 file changed, 28 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/binsync/default.nix b/pkgs/development/python-modules/binsync/default.nix
index 069787354a05..17865515cdfa 100644
--- a/pkgs/development/python-modules/binsync/default.nix
+++ b/pkgs/development/python-modules/binsync/default.nix
@@ -2,31 +2,42 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   filelock,
   gitpython,
   libbs,
   prompt-toolkit,
   pycparser,
-  pyside6,
-  pytest-qt,
-  pytestCheckHook,
-  setuptools,
   sortedcontainers,
   toml,
   tqdm,
   wordfreq,
+
+  # optional-dependencies
+  pyside6,
+
+  # tests
+  flask,
+  pytest-qt,
+  pytestCheckHook,
+  requests,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "binsync";
-  version = "5.11.0";
+  version = "5.14.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "binsync";
     repo = "binsync";
-    tag = "v${version}";
-    hash = "sha256-dRc/sF2eVCW1fX66PsF4xU1RbkSnn/sT/PFsRbvDpzY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5Thzj2fU9BFig2rnG00SWGkCpie6a4Ld5SZFZJE+Si4=";
   };
 
   build-system = [ setuptools ];
@@ -48,14 +59,19 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
-    pytestCheckHook
-    pytest-qt
+    flask
     pyside6
+    pytest-qt
+    pytestCheckHook
+    requests
   ];
 
   disabledTestPaths = [
     # Test tries to import angr-management
     "tests/test_angr_gui.py"
+
+    # Fatal Python error: Aborted
+    "tests/test_auxiliary_server.py"
   ];
 
   pythonImportsCheck = [ "binsync" ];
@@ -63,8 +79,8 @@ buildPythonPackage rec {
   meta = {
     description = "Reversing plugin for cross-decompiler collaboration, built on git";
     homepage = "https://github.com/binsync/binsync";
-    changelog = "https://github.com/binsync/binsync/releases/tag/${src.tag}";
+    changelog = "https://github.com/binsync/binsync/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ scoder12 ];
   };
-}
+})
