From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pymilvus: cosmetic changes
Date: Thu, 26 Feb 2026 08:32:17 +0000
Message-ID: <494290.patch.ddb0b4875609@nixpkgs.nixlore.dev>
In-Reply-To: <494290@nixpkgs.nixlore.dev>
References: <494290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494290/commits/ddb0b4875609baad0cae19d0462943ef77f1e9da
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymilvus/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pymilvus/default.nix b/pkgs/development/python-modules/pymilvus/default.nix
index 668c49daebfa..52285d5bfdd5 100644
--- a/pkgs/development/python-modules/pymilvus/default.nix
+++ b/pkgs/development/python-modules/pymilvus/default.nix
@@ -79,6 +79,8 @@ buildPythonPackage (finalAttrs: {
     ];
   };
 
+  pythonImportsCheck = [ "pymilvus" ];
+
   nativeCheckInputs = [
     grpcio-testing
     pytest-asyncio
@@ -88,13 +90,13 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ finalAttrs.passthru.optional-dependencies.bulk_writer;
 
-  pythonImportsCheck = [ "pymilvus" ];
-
   disabledTests = [
     # tries to read .git
     "test_get_commit"
+
     # requires network access
     "test_deadline_exceeded_shows_connecting_state"
+
     # mock issue in sandbox
     "test_milvus_client_creates_unbound_alias"
   ];
@@ -102,6 +104,7 @@ buildPythonPackage (finalAttrs: {
   disabledTestPaths = [
     # requires running milvus server
     "examples/"
+
     # tries to write to nix store
     "tests/test_bulk_writer_stage.py"
   ];
@@ -109,7 +112,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Python SDK for Milvus";
     homepage = "https://github.com/milvus-io/pymilvus";
-    changelog = "https://github.com/milvus-io/pymilvus/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/milvus-io/pymilvus/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ happysalada ];
   };
