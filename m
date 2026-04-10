From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.scanpy: 1.12.0 -> 1.12.1
Date: Fri, 10 Apr 2026 16:20:30 +0000
Message-ID: <508669.patch.4fa3c00d7997@nixpkgs.nixlore.dev>
In-Reply-To: <508669@nixpkgs.nixlore.dev>
References: <508669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508669/commits/4fa3c00d799787e7e7620d2e4638db71e164425b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scverse/scanpy/compare/1.12.0...1.12.1

Changelog: https://github.com/scverse/scanpy/releases/tag/1.12.1
---
 .../python-modules/scanpy/default.nix            | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/scanpy/default.nix b/pkgs/development/python-modules/scanpy/default.nix
index 6d4880c5f0b4..1bb17259226a 100644
--- a/pkgs/development/python-modules/scanpy/default.nix
+++ b/pkgs/development/python-modules/scanpy/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonOlder,
 
   # build-system
   hatch-vcs,
@@ -9,6 +10,7 @@
 
   # dependencies
   anndata,
+  certifi,
   fast-array-utils,
   h5py,
   joblib,
@@ -28,8 +30,9 @@
   session-info2,
   statsmodels,
   tqdm,
-  typing-extensions,
   umap-learn,
+  # python<3.13 only:
+  typing-extensions,
 
   # optional-attrs
   # dask
@@ -60,14 +63,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scanpy";
-  version = "1.12.0";
+  version = "1.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scverse";
     repo = "scanpy";
     tag = finalAttrs.version;
-    hash = "sha256-jpi3SyTaG5mxCqUNSM564MMIrNdz4LBYo9+dn5nYmeY=";
+    hash = "sha256-r8kicjCFyEKLxQtFYuZg0NKK7gRBoaLSSFGWqcQtBqM=";
   };
 
   # Otherwise, several tests fail to be collected:
@@ -86,6 +89,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     anndata
+    certifi
     fast-array-utils
     h5py
     joblib
@@ -105,11 +109,13 @@ buildPythonPackage (finalAttrs: {
     session-info2
     statsmodels
     tqdm
-    typing-extensions
     umap-learn
   ]
   ++ fast-array-utils.optional-dependencies.accel
-  ++ fast-array-utils.optional-dependencies.sparse;
+  ++ fast-array-utils.optional-dependencies.sparse
+  ++ lib.optionals (pythonOlder "3.13") [
+    typing-extensions
+  ];
 
   optional-dependencies = {
     # commented attributes are due to some dependencies not being in Nixpkgs
