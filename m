From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python3Packages.fakeredis: 2.33.0 -> 2.35.1
Date: Tue, 28 Apr 2026 03:59:06 +0000
Message-ID: <514306.patch.51d066a573fe@nixpkgs.nixlore.dev>
In-Reply-To: <514306@nixpkgs.nixlore.dev>
References: <514306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514306/commits/51d066a573feb4e68219fa58000a8f4c9a162fdb
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fakeredis/default.nix      | 43 ++++++++-----------
 1 file changed, 17 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/python-modules/fakeredis/default.nix b/pkgs/development/python-modules/fakeredis/default.nix
index f2cb17ddb590..74e0f892129b 100644
--- a/pkgs/development/python-modules/fakeredis/default.nix
+++ b/pkgs/development/python-modules/fakeredis/default.nix
@@ -2,30 +2,32 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pytestCheckHook,
+  redisTestHook,
+
+  hatchling,
   hypothesis,
   jsonpath-ng,
   lupa,
-  hatchling,
+  numpy,
   pyprobables,
   pytest-asyncio,
   pytest-mock,
-  pytestCheckHook,
   redis,
-  redisTestHook,
   sortedcontainers,
   valkey,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "fakeredis";
-  version = "2.33.0";
+  version = "2.35.1";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "dsoftwareinc";
+    owner = "cunla";
     repo = "fakeredis-py";
-    tag = "v${version}";
-    hash = "sha256-uvbvrziVdoa/ip8MbZG8GcpN1FoINxUV+SDVRmg78Qs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-euhWKXFERpRoXX7G81ffAygt5e1mt7uy9Y9zAGacu38=";
   };
 
   build-system = [ hatchling ];
@@ -42,6 +44,10 @@ buildPythonPackage rec {
     cf = [ pyprobables ];
     probabilistic = [ pyprobables ];
     valkey = [ valkey ];
+    vectorset = [
+      jsonpath-ng
+      numpy
+    ];
   };
 
   nativeCheckInputs = [
@@ -58,23 +64,8 @@ buildPythonPackage rec {
   disabledTestMarks = [ "slow" ];
 
   disabledTests = [
-    "test_init_args" # AttributeError: module 'fakeredis' has no attribute 'FakeValkey'
-    "test_async_init_kwargs" # AttributeError: module 'fakeredis' has no attribute 'FakeAsyncValkey'"
-
     # redis.exceptions.ResponseError: unknown command 'evalsha'
     "test_async_lock"
-
-    # AssertionError: assert [0, b'1'] == [0, 1.0]
-    "test_zrank_redis7_2"
-    "test_zrevrank_redis7_2"
-
-    # KeyError: 'tot-mem'
-    "test_acl_log_auth_exist"
-    "test_acl_log_invalid_channel"
-    "test_acl_log_invalid_key"
-    "test_client_id"
-    "test_client_info"
-    "test_client_list"
   ];
 
   preCheck = ''
@@ -83,9 +74,9 @@ buildPythonPackage rec {
 
   meta = {
     description = "Fake implementation of Redis API";
-    homepage = "https://github.com/dsoftwareinc/fakeredis-py";
-    changelog = "https://github.com/cunla/fakeredis-py/releases/tag/${src.tag}";
+    homepage = "https://github.com/cunla/fakeredis-py";
+    changelog = "https://github.com/cunla/fakeredis-py/releases/tag/${finalAttrs.src.tag}";
     license = with lib.licenses; [ bsd3 ];
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
