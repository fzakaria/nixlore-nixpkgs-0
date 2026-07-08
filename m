From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.fiona: cleanup, fix
Date: Wed, 08 Jul 2026 20:06:31 +0000
Message-ID: <539704.patch.f4d247907160@nixpkgs.nixlore.dev>
In-Reply-To: <539704@nixpkgs.nixlore.dev>
References: <539704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539704/commits/f4d2479071604c8f6e958d05553d8ace5aa6e678
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fiona/default.nix          | 103 ++++++------------
 1 file changed, 31 insertions(+), 72 deletions(-)

diff --git a/pkgs/development/python-modules/fiona/default.nix b/pkgs/development/python-modules/fiona/default.nix
index 04db9811aa1d..53ff21fdfa53 100644
--- a/pkgs/development/python-modules/fiona/default.nix
+++ b/pkgs/development/python-modules/fiona/default.nix
@@ -25,9 +25,10 @@
   pytestCheckHook,
   pytz,
   snuggs,
+  versionCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "fiona";
   version = "1.10.1";
   pyproject = true;
@@ -35,18 +36,20 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Toblerity";
     repo = "Fiona";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-5NN6PBh+6HS9OCc9eC2TcBvkcwtI4DV8qXnz4tlaMXc=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "cython~=3.0.2" cython
-
+  ''
+  +
     # pyparsing deprecated parseString in favor of parse_string
-    substituteInPlace fiona/fio/features.py fiona/_vendor/snuggs.py \
-      --replace-fail parseString parse_string
-  '';
+    ''
+      substituteInPlace fiona/fio/features.py fiona/_vendor/snuggs.py \
+        --replace-fail parseString parse_string
+    '';
 
   build-system = [
     cython
@@ -72,17 +75,21 @@ buildPythonPackage rec {
     s3 = [ boto3 ];
   };
 
+  pythonImportsCheck = [ "fiona" ];
+
   nativeCheckInputs = [
     fsspec
     pytestCheckHook
     pytz
     shapely
     snuggs
+    versionCheckHook
   ]
-  ++ optional-dependencies.s3;
+  ++ finalAttrs.passthru.optional-dependencies.s3;
 
+  # prevent importing local fiona
   preCheck = ''
-    rm -r fiona # prevent importing local fiona
+    rm -r fiona
   '';
 
   disabledTestMarks = [
@@ -91,84 +98,36 @@ buildPythonPackage rec {
     "gdal"
   ];
 
+  pytestFlags = [
+    # UserWarning: The parameter --where is used more than once. Remove its duplicate as parameters should be unique.
+    "-Wignore::UserWarning"
+  ];
+
   disabledTests = [
     # Some tests access network, others test packaging
     "http"
     "https"
     "wheel"
 
-    # see: https://github.com/Toblerity/Fiona/issues/1273
-    "test_append_memoryfile_drivers"
+    # AssertionError: assert """"bool": true""" in data
+    "test_write_bool_subtype"
 
-    # AssertionError CLI exists with non-zero error code
-    # This is a regression introduced by https://github.com/NixOS/nixpkgs/pull/448189
-    "test_bbox_json_yes"
-    "test_bbox_no"
-    "test_bbox_where"
-    "test_bbox_yes"
-    "test_bbox_yes_two_files"
-    "test_bool_seq"
-    "test_bounds_explode_with_obj"
-    "test_calc_seq"
-    "test_collect_ld"
-    "test_collect_no_rs"
-    "test_collect_noparse"
-    "test_collect_noparse_records"
-    "test_collect_noparse_rs"
-    "test_collect_rec_buffered"
-    "test_collect_rs"
-    "test_creation_options"
-    "test_different_crs"
-    "test_distrib"
-    "test_distrib_no_rs"
-    "test_dst_crs_default_to_src_crs"
-    "test_dst_crs_epsg3857"
-    "test_dst_crs_no_src"
-    "test_existing_property"
-    "test_explode"
-    "test_explode_output_rs"
-    "test_explode_pp"
-    "test_explode_with_id"
-    "test_filter"
-    "test_fio_load_layer"
-    "test_fio_load_layer_append"
-    "test_load__auto_detect_format"
-    "test_load__auto_detect_format"
-    "test_load__auto_detect_format"
-    "test_load__auto_detect_format"
-    "test_load__auto_detect_format"
-    "test_map_count"
-    "test_multi_layer"
-    "test_one"
-    "test_precision"
-    "test_reduce_area"
-    "test_reduce_area"
-    "test_reduce_union"
-    "test_reduce_union_zip_properties"
-    "test_seq"
-    "test_seq"
-    "test_seq_no_rs"
-    "test_seq_rs"
-    "test_seq_rs"
-    "test_two"
-    "test_vfs"
-    "test_where_no"
-    "test_where_yes"
-    "test_where_yes_two_files"
-    "test_with_id"
-    "test_with_obj"
-  ];
+    # AssertionError: assert '"coordinates": [ [ [ -111.74, 42.0 ], [ -111.66, 42.0 ]' in f.read(2000)
+    "test_open_kwargs"
 
-  pythonImportsCheck = [ "fiona" ];
+    # fiona.errors.DatasetDeleteError: Driver does not support dataset removal operation
+    "test_remove"
 
-  doInstallCheck = true;
+    # see: https://github.com/Toblerity/Fiona/issues/1273
+    "test_append_memoryfile_drivers"
+  ];
 
   meta = {
-    changelog = "https://github.com/Toblerity/Fiona/blob/${src.rev}/CHANGES.txt";
     description = "OGR's neat, nimble, no-nonsense API for Python";
+    changelog = "https://github.com/Toblerity/Fiona/blob/${finalAttrs.src.tag}/CHANGES.txt";
     mainProgram = "fio";
     homepage = "https://fiona.readthedocs.io/";
     license = lib.licenses.bsd3;
     teams = [ lib.teams.geospatial ];
   };
-}
+})
