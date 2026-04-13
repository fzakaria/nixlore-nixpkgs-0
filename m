From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyproj: skip failing tests
Date: Mon, 13 Apr 2026 17:54:57 +0000
Message-ID: <509645.patch.9ee7d6e54c1c@nixpkgs.nixlore.dev>
In-Reply-To: <509645@nixpkgs.nixlore.dev>
References: <509645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509645/commits/9ee7d6e54c1c6e29e63f97addf941db119348d84
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyproj/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pyproj/default.nix b/pkgs/development/python-modules/pyproj/default.nix
index 08af3c39b38c..d4ceed75a4ca 100644
--- a/pkgs/development/python-modules/pyproj/default.nix
+++ b/pkgs/development/python-modules/pyproj/default.nix
@@ -43,14 +43,6 @@ buildPythonPackage rec {
       url = "https://github.com/pyproj4/pyproj/pull/1560.diff?full_index=1";
       hash = "sha256-fr+lvDeVFDagc9aHzaQhyZtWK2sy5kR7iImJsuxW8Z4=";
     })
-    (fetchpatch2 {
-      url = "https://github.com/pyproj4/pyproj/pull/1568.diff?full_index=1";
-      hash = "sha256-fVFg3/ikOk6LiRHA/u14g+ZFsROGE7me878Vvq4mxG4=";
-    })
-    (fetchpatch2 {
-      url = "https://github.com/pyproj4/pyproj/pull/1581.diff?full_index=1";
-      hash = "sha256-EdzUCt4P99ENS2qCBU30FUNnJYD0B2CqcmZXwEYLdVA=";
-    })
   ];
 
   build-system = [
@@ -90,6 +82,10 @@ buildPythonPackage rec {
     "test_sync__source_id__list"
     "test_sync_download"
     "test_transformer_group__download_grids"
+    # https://github.com/pyproj4/pyproj/issues/1588
+    "test_coordinate_operation__from_string"
+    "test_transformer_from_pipeline__input_types"
+    "test_transformer_from_pipeline__wkt_json"
   ];
 
   pythonImportsCheck = [
