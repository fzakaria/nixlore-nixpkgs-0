From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] python3Packages.odc-loader: skip failing tests
Date: Mon, 23 Mar 2026 23:45:16 +0000
Message-ID: <502861.patch.3fdbfc0d9383@nixpkgs.nixlore.dev>
In-Reply-To: <502861@nixpkgs.nixlore.dev>
References: <502861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502861/commits/3fdbfc0d93835f921cb9295116555835e27a1607
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/odc-loader/default.nix       | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/odc-loader/default.nix b/pkgs/development/python-modules/odc-loader/default.nix
index 01e38e8dc752..18b3779249ee 100644
--- a/pkgs/development/python-modules/odc-loader/default.nix
+++ b/pkgs/development/python-modules/odc-loader/default.nix
@@ -23,7 +23,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "odc-loader";
   version = "0.6.4";
   pyproject = true;
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "opendatacube";
     repo = "odc-loader";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-nJSC93+uPzsZY0ZHmrodPkCIk2FZnZ2ksfJIvr+x0As=";
   };
 
@@ -47,21 +47,22 @@ buildPythonPackage rec {
     xarray
   ];
 
-  optional-dependencies = {
+  optional-dependencies = lib.fix (self: {
     botocore = [ botocore ];
     zarr = [ zarr ];
-    all = lib.concatAttrValues (lib.removeAttrs optional-dependencies [ "all" ]);
-  };
+    all = self.botocore ++ self.zarr;
+  });
 
   nativeCheckInputs = [
     geopandas
     pytestCheckHook
   ]
-  ++ optional-dependencies.all;
+  ++ finalAttrs.passthru.optional-dependencies.all;
 
   disabledTests = [
     # Require internet access
     "test_mem_reader"
+    "test_memreader_aux"
     "test_memreader_zarr"
   ];
 
@@ -72,8 +73,8 @@ buildPythonPackage rec {
   meta = {
     description = "Tools for constructing xarray objects from parsed metadata";
     homepage = "https://github.com/opendatacube/odc-loader/";
-    changelog = "https://github.com/opendatacube/odc-loader/releases/tag/${src.tag}";
+    changelog = "https://github.com/opendatacube/odc-loader/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ daspk04 ];
   };
-}
+})
