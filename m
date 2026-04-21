From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] python3Packages.libbs: 3.3.0 -> 3.4.0
Date: Tue, 21 Apr 2026 21:16:27 +0000
Message-ID: <512198.patch.d00a2b1d8240@nixpkgs.nixlore.dev>
In-Reply-To: <512198@nixpkgs.nixlore.dev>
References: <512198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512198/commits/d00a2b1d8240e7c51e5a3b3fc58b12484f204c8c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/binsync/libbs/compare/v3.3.0...v3.4.0

Changelog: https://github.com/binsync/libbs/releases/tag/v3.4.0
---
 .../python-modules/libbs/default.nix          | 36 ++++++++++++-------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/libbs/default.nix b/pkgs/development/python-modules/libbs/default.nix
index dc7b832bb670..95a49c9e1d55 100644
--- a/pkgs/development/python-modules/libbs/default.nix
+++ b/pkgs/development/python-modules/libbs/default.nix
@@ -2,6 +2,11 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   filelock,
   networkx,
   platformdirs,
@@ -10,10 +15,12 @@
   psutil,
   pycparser,
   pyghidra,
-  pytestCheckHook,
-  setuptools,
+  pyhidra,
   toml,
   tqdm,
+
+  # tests
+  pytestCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
@@ -28,18 +35,26 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "libbs";
-  version = "3.3.0";
+  version = "3.4.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "binsync";
     repo = "libbs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Xe47JZPkbROHFlqc2o/htqvZWjknsv5KekJBqXA44O4=";
+    hash = "";
   };
 
   build-system = [ setuptools ];
 
+  env = {
+    TEST_BINARIES_DIR = binaries.outPath;
+  };
+
+  pythonRelaxDeps = [
+    "pycparser"
+  ];
   dependencies = [
     filelock
     networkx
@@ -49,6 +64,7 @@ buildPythonPackage (finalAttrs: {
     psutil
     pycparser
     pyghidra
+    pyhidra
     toml
     tqdm
   ];
@@ -58,19 +74,15 @@ buildPythonPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
-  # Place test binaries in place
-  preCheck = ''
-    export HOME=$TMPDIR
-    mkdir -p $HOME/bs-artifacts/binaries
-    cp -r ${binaries} $HOME/bs-artifacts/binaries
-    export TEST_BINARIES_DIR=$HOME/bs-artifacts/binaries
-  '';
-
   pythonImportsCheck = [ "libbs" ];
 
   disabledTests = [
+    # Require running ghidra
     "test_change_watcher_plugin_cli"
     "test_ghidra_artifact_watchers"
+
+    # Require decompiler backends (ida, angr, ghidra) and pycparser.ply
+    "TestClientServer"
     "TestHeadlessInterfaces"
   ];
 
