From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymilvus: 2.6.6 -> 2.6.9
Date: Fri, 27 Feb 2026 10:04:30 +0000
Message-ID: <494669.patch.c06421ed8744@nixpkgs.nixlore.dev>
In-Reply-To: <494669@nixpkgs.nixlore.dev>
References: <494669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494669/commits/c06421ed8744ae9ed91aa97ddb42fc3dd0ecdfd3
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymilvus/default.nix       | 60 ++++++++++++++-----
 1 file changed, 44 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/pymilvus/default.nix b/pkgs/development/python-modules/pymilvus/default.nix
index 84d498e0c224..668c49daebfa 100644
--- a/pkgs/development/python-modules/pymilvus/default.nix
+++ b/pkgs/development/python-modules/pymilvus/default.nix
@@ -9,28 +9,39 @@
   setuptools-scm,
 
   # dependencies
+  cachetools,
   grpcio,
   # milvus-lite, (unpackaged)
+  orjson,
   pandas,
   protobuf,
   python-dotenv,
-  ujson,
+
+  # optional-dependencies
+  azure-storage-blob,
+  minio,
+  pyarrow,
+  requests,
+  urllib3,
 
   # tests
   grpcio-testing,
+  pytest-asyncio,
+  pytest-benchmark,
   pytestCheckHook,
+  scipy,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pymilvus";
-  version = "2.6.6";
+  version = "2.6.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "milvus-io";
     repo = "pymilvus";
-    tag = "v${version}";
-    hash = "sha256-UVpsciVM6MUyTH6VxndQHUvd+lkZQKSyckiBHhzVRS0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2PDN642i+GZG4Uxs4aA5x/jC6vm2cx4RITVqKi3KvtY=";
   };
 
   build-system = [
@@ -48,41 +59,58 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    cachetools
     grpcio
     # milvus-lite
+    orjson
     pandas
     protobuf
     python-dotenv
     setuptools
-    ujson
   ];
 
+  optional-dependencies = {
+    bulk_writer = [
+      azure-storage-blob
+      minio
+      pyarrow
+      requests
+      urllib3
+    ];
+  };
+
   nativeCheckInputs = [
     grpcio-testing
+    pytest-asyncio
+    pytest-benchmark
     pytestCheckHook
-    # scikit-learn
-  ];
+    scipy
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.bulk_writer;
 
   pythonImportsCheck = [ "pymilvus" ];
 
   disabledTests = [
-    # Tries to read .git
+    # tries to read .git
     "test_get_commit"
-
-    # milvus-lite is not packaged
-    "test_milvus_lite"
+    # requires network access
+    "test_deadline_exceeded_shows_connecting_state"
+    # mock issue in sandbox
+    "test_milvus_client_creates_unbound_alias"
   ];
 
   disabledTestPaths = [
-    # pymilvus.exceptions.MilvusException: <MilvusException: (code=2, message=Fail connecting to server on localhost:19530, illegal connection params or server unavailable)>
-    "examples/test_bitmap_index.py"
+    # requires running milvus server
+    "examples/"
+    # tries to write to nix store
+    "tests/test_bulk_writer_stage.py"
   ];
 
   meta = {
     description = "Python SDK for Milvus";
     homepage = "https://github.com/milvus-io/pymilvus";
-    changelog = "https://github.com/milvus-io/pymilvus/releases/tag/${src.tag}";
+    changelog = "https://github.com/milvus-io/pymilvus/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ happysalada ];
   };
-}
+})
