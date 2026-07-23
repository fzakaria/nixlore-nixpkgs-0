From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.alphashape: cleanup
Date: Thu, 23 Jul 2026 17:36:20 +0000
Message-ID: <544940.patch.9bee9265dea6@nixpkgs.nixlore.dev>
In-Reply-To: <544940@nixpkgs.nixlore.dev>
References: <544940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544940/commits/9bee9265dea67c6b6f762183044b1b70b5ab191a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alphashape/default.nix     | 27 +++++++++++--------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/alphashape/default.nix b/pkgs/development/python-modules/alphashape/default.nix
index cd0c7843f15f..06c793bb64cb 100644
--- a/pkgs/development/python-modules/alphashape/default.nix
+++ b/pkgs/development/python-modules/alphashape/default.nix
@@ -1,25 +1,30 @@
 {
   lib,
   buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   click,
   click-log,
-  fetchFromGitHub,
-  geopandas,
-  networkx,
+  shapely,
   numpy,
-  pytestCheckHook,
+  trimesh,
+  networkx,
   rtree,
   scipy,
-  setuptools,
-  shapely,
-  trimesh,
+
+  # tests
+  geopandas,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "alphashape";
   version = "1.3.1";
   pyproject = true;
-
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -55,11 +60,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "alphashape" ];
 
-  meta = with lib; {
+  meta = {
     description = "Toolbox for generating n-dimensional alpha shapes";
     homepage = "https://github.com/bellockk/alphashape";
     changelog = "https://github.com/bellockk/alphashape/releases/tag/${finalAttrs.src.tag}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
   };
 })
