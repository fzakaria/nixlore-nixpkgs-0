From: "Cryolitia PukNgae" <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oss2: 2.18.3 -> 2.19.1
Date: Sun, 06 Sep 2026 18:54:39 +0000
Message-ID: <560642.patch.29372f2271c7@nixpkgs.nixlore.dev>
In-Reply-To: <560642@nixpkgs.nixlore.dev>
References: <560642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560642/commits/29372f2271c7b048cf0a5758c69665003b37ccbe
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.18.3 lacks V4 signature support required for new OSS buckets.
---
 .../python-modules/oss2/default.nix           | 23 ++++++++++++-------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/oss2/default.nix b/pkgs/development/python-modules/oss2/default.nix
index bdaa7e02cb9b..25ce741ebbd3 100644
--- a/pkgs/development/python-modules/oss2/default.nix
+++ b/pkgs/development/python-modules/oss2/default.nix
@@ -5,7 +5,7 @@
   aliyun-python-sdk-sts,
   buildPythonPackage,
   crcmod,
-  fetchFromGitHub,
+  fetchPypi,
   mock,
   pycryptodome,
   pytestCheckHook,
@@ -15,14 +15,12 @@
 
 buildPythonPackage rec {
   pname = "oss2";
-  version = "2.18.3";
+  version = "2.19.1";
   format = "setuptools";
 
-  src = fetchFromGitHub {
-    owner = "aliyun";
-    repo = "aliyun-oss-python-sdk";
-    tag = version;
-    hash = "sha256-jDSXPVyy8XvPgsGZXsdfavFPptq28pCwr9C63OZvNrY=";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-qKue5+uZ6Ip+E4LtxupkHSGdWFp+B043duneyUc+WcE=";
   };
 
   propagatedBuildInputs = [
@@ -46,12 +44,16 @@ buildPythonPackage rec {
 
   disabledTestPaths = [
     # Tests require network access
+    "tests/test_access_point.py"
     "tests/test_api_base.py"
     "tests/test_async_fetch_task.py"
+    "tests/test_bucket_archive_direct_read.py"
     "tests/test_bucket_access_monitor.py"
     "tests/test_bucket_callback_policy.py"
     "tests/test_bucket_cname.py"
+    "tests/test_bucket_data_redundancy_transition.py"
     "tests/test_bucket_describe_regions.py"
+    "tests/test_bucket_https_config.py"
     "tests/test_bucket_inventory.py"
     "tests/test_bucket_meta_query.py"
     "tests/test_bucket_replication.py"
@@ -82,7 +84,9 @@ buildPythonPackage rec {
     "tests/test_object_versioning.py"
     "tests/test_object.py"
     "tests/test_proxy.py"
+    "tests/test_public_access_block.py"
     "tests/test_put_object_chunked.py"
+    "tests/test_qos_and_resource_pool.py"
     "tests/test_qos_info.py"
     "tests/test_request_payment.py"
     "tests/test_select_csv_object.py"
@@ -96,6 +100,9 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
+    # Test fixtures are not included in the sdist
+    "test_crypto_get_compact"
+    "test_crypto_get_compact_deprecated_rsa"
     "test_crypto_get_compact_deprecated_kms"
     # RuntimeError
     "test_crypto_put"
@@ -106,7 +113,7 @@ buildPythonPackage rec {
   meta = {
     description = "Alibaba Cloud OSS SDK for Python";
     homepage = "https://github.com/aliyun/aliyun-oss-python-sdk";
-    changelog = "https://github.com/aliyun/aliyun-oss-python-sdk/releases/tag/${version}";
+    changelog = "https://github.com/aliyun/aliyun-oss-python-sdk/blob/master/CHANGELOG.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
