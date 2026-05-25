From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.geoarrow-rust: sort entries
Date: Mon, 25 May 2026 00:49:27 +0000
Message-ID: <523824.patch.30575c536be8@nixpkgs.nixlore.dev>
In-Reply-To: <523824@nixpkgs.nixlore.dev>
References: <523824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523824/commits/30575c536be8237607e568c4e8236a20e3c2f78f
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/geoarrow-rust/default.nix  | 40 +++++++++----------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/geoarrow-rust/default.nix b/pkgs/development/python-modules/geoarrow-rust/default.nix
index 26cc88a89d86..8bb08b06c22b 100644
--- a/pkgs/development/python-modules/geoarrow-rust/default.nix
+++ b/pkgs/development/python-modules/geoarrow-rust/default.nix
@@ -8,18 +8,18 @@
   obstore,
 
   # tests
-  pyarrow,
-  pyproj,
-  numpy,
-  pandas,
+  arro3-compute,
+  arro3-io,
   geoarrow-types,
-  geopandas,
   geodatasets,
-  shapely,
+  geopandas,
+  numpy,
+  pandas,
+  pyarrow,
   pyogrio,
+  pyproj,
   pytest-asyncio,
-  arro3-io,
-  arro3-compute,
+  shapely,
 }:
 let
   version = "0.6.1";
@@ -110,8 +110,8 @@ let
     pythonImportsCheck = [ "geoarrow.rust.io" ];
     dependencies = [
       arro3-core
-      pyproj
       obstore
+      pyproj
     ];
   };
 
@@ -124,21 +124,21 @@ let
     dontInstall = true;
 
     nativeCheckInputs = [
-      pytestCheckHook
-      pytest-asyncio
+      arro3-compute
+      arro3-io
+      geoarrow-rust-core
+      geoarrow-rust-io
       geoarrow-types
+      geodatasets
+      geopandas
+      numpy
+      obstore
       pandas
       pyarrow
-      numpy
-      geopandas
-      geodatasets
-      shapely
       pyogrio
-      obstore
-      arro3-io
-      arro3-compute
-      geoarrow-rust-core
-      geoarrow-rust-io
+      pytest-asyncio
+      pytestCheckHook
+      shapely
     ];
 
     # use the latest test folder (skips the tests_old folder)
