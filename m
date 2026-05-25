From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.geoarrow-rust: fix the failing tests
Date: Mon, 25 May 2026 00:49:26 +0000
Message-ID: <523824.patch.246b0d213592@nixpkgs.nixlore.dev>
In-Reply-To: <523824@nixpkgs.nixlore.dev>
References: <523824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523824/commits/246b0d213592c846e31a626b5b4b571bc605f8a6
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/geoarrow-rust/default.nix  | 37 ++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/geoarrow-rust/default.nix b/pkgs/development/python-modules/geoarrow-rust/default.nix
index f7c5413a6fc4..26cc88a89d86 100644
--- a/pkgs/development/python-modules/geoarrow-rust/default.nix
+++ b/pkgs/development/python-modules/geoarrow-rust/default.nix
@@ -5,11 +5,21 @@
   rustPlatform,
   pytestCheckHook,
   arro3-core,
+  obstore,
+
+  # tests
   pyarrow,
   pyproj,
   numpy,
   pandas,
   geoarrow-types,
+  geopandas,
+  geodatasets,
+  shapely,
+  pyogrio,
+  pytest-asyncio,
+  arro3-io,
+  arro3-compute,
 }:
 let
   version = "0.6.1";
@@ -101,6 +111,7 @@ let
     dependencies = [
       arro3-core
       pyproj
+      obstore
     ];
   };
 
@@ -114,15 +125,39 @@ let
 
     nativeCheckInputs = [
       pytestCheckHook
+      pytest-asyncio
       geoarrow-types
       pandas
       pyarrow
       numpy
+      geopandas
+      geodatasets
+      shapely
+      pyogrio
+      obstore
+      arro3-io
+      arro3-compute
       geoarrow-rust-core
       geoarrow-rust-io
     ];
 
-    pytestFlags = [ "python" ];
+    # use the latest test folder (skips the tests_old folder)
+    pytestFlags = [ "python/tests" ];
+
+    disabledTests = [
+      # require internet access to download datasets
+      "test_parse_nybb"
+      "test_parse_nybb_chunked"
+      "test_getitem"
+      "test_geo_interface_polygon"
+      "test_parquet_file"
+    ];
+
+    # fix the directory name, as it is named as source for nix build
+    postPatch = ''
+      substituteInPlace python/tests/utils.py \
+        --replace-fail 'while current_dir.stem != "geoarrow-rs":' 'while current_dir.stem != "source":'
+    '';
   };
 in
 {
