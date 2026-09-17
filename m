From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.lancedb: 0.37.1 -> 0.39.0
Date: Thu, 17 Sep 2026 21:19:11 +0000
Message-ID: <564346.patch.f37ac045a46b@nixpkgs.nixlore.dev>
In-Reply-To: <564346@nixpkgs.nixlore.dev>
References: <564346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564346/commits/f37ac045a46bd975597ba1fa00b6d97c0c114b09
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lancedb/lancedb/compare/v0.37.1...v0.39.0

Changelog: https://github.com/lancedb/lancedb/releases/tag/v0.39.0
---
 pkgs/development/python-modules/lancedb/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/lancedb/default.nix b/pkgs/development/python-modules/lancedb/default.nix
index f569c55eb361..b02f45815b12 100644
--- a/pkgs/development/python-modules/lancedb/default.nix
+++ b/pkgs/development/python-modules/lancedb/default.nix
@@ -36,13 +36,11 @@
   pytest-mock,
   pytestCheckHook,
   tantivy,
-
-  nix-update-script,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "lancedb";
-  version = "0.37.1";
+  version = "0.39.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -50,14 +48,14 @@ buildPythonPackage (finalAttrs: {
     owner = "lancedb";
     repo = "lancedb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ibyiZeZDSI7W7Cog+6N5zp7jr2Rm0Ql0BfePngucPW0=";
+    hash = "sha256-4Sa6LIpUI2Gv0kFxX4ylFkXj9qghMWMvdX/2Cqd4AWM=";
   };
 
   buildAndTestSubdir = "python";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-aBc77iHWrFJhygwtcZaIu6ScHNnDXxn+QKHmvjRYLWg=";
+    hash = "sha256-CAMygfYyQmg5L/IvBdMnUtJ1BT/o2YVN5rY5IiTxRF8=";
   };
 
   # `lance-linalg`'s AVX-512 VNNI u8-distance kernels call `_mm512_dpbusd_epi32` /
@@ -131,6 +129,9 @@ buildPythonPackage (finalAttrs: {
     # Requires internet access
     # RuntimeError: lance error: LanceError(IO): Generic S3 error
     "test_bucket_without_dots_is_not_rejected"
+    # RuntimeError: lance error: LanceError(IO): Generic HTTP client error
+    "test_bucket_with_dots_and_aws_region_is_not_rejected"
+    "test_bucket_with_dots_and_region_is_not_rejected"
 
     # lance_namespace.errors.UnsupportedOperationError: Not supported: create_empty_table
     "TestAsyncNamespaceConnection"
@@ -169,7 +170,7 @@ buildPythonPackage (finalAttrs: {
     "test_remote_db.py"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  __darwinAllowLocalNetworking = true;
 
   meta = {
     description = "Developer-friendly, serverless vector database for AI applications";
