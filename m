From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scanpy: 1.12.3 -> 1.12.4
Date: Fri, 28 Aug 2026 16:19:10 +0000
Message-ID: <557445.patch.2bc2d9f26eae@nixpkgs.nixlore.dev>
In-Reply-To: <557445@nixpkgs.nixlore.dev>
References: <557445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557445/commits/2bc2d9f26eae03600bdcb748070b3a83c93215fa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scverse/scanpy/compare/1.12.3...1.12.4

Changelog: https://github.com/scverse/scanpy/releases/tag/1.12.4
---
 pkgs/development/python-modules/scanpy/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/scanpy/default.nix b/pkgs/development/python-modules/scanpy/default.nix
index 1eb4298fca2e..d8910d1486b4 100644
--- a/pkgs/development/python-modules/scanpy/default.nix
+++ b/pkgs/development/python-modules/scanpy/default.nix
@@ -64,7 +64,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scanpy";
-  version = "1.12.3";
+  version = "1.12.4";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -72,7 +72,7 @@ buildPythonPackage (finalAttrs: {
     owner = "scverse";
     repo = "scanpy";
     tag = finalAttrs.version;
-    hash = "sha256-/QkkKNwc8RS4dYSkptqJDwRmmP9WDBpBoPtufqKvwqw=";
+    hash = "sha256-TToqDM4Ze5zdt9hQ/0G2SXsTmtZmzyZ7+etn1dqfH/U=";
   };
 
   # Otherwise, several tests fail to be collected:
@@ -191,15 +191,18 @@ buildPythonPackage (finalAttrs: {
 
   disabledTestPaths = [
     # try to download data:
+    "tests/plotting/legacy/test_plotting.py"
     "tests/test_aggregated.py"
     "tests/test_highly_variable_genes.py"
     "tests/test_normalization.py"
     "tests/test_pca.py"
-    "tests/test_plotting.py"
-    "tests/test_plotting_embedded/"
 
     # fixture 'backed_adata' not found
     "tests/test_backed.py"
+
+    # Need `docs/`, which is resolved relatively to the installed package:
+    #   FileNotFoundError: .../docs/_static/img/Scanpy_Logo_RGB.png
+    "tests/plotting/legacy/embedded/"
   ];
 
   disabledTests = [
