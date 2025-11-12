From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python313Packages.gremlinpython: ignore dead locking tests, remove unused dep, don't ignore working tests
Date: Wed, 12 Nov 2025 19:15:44 +0000
Message-ID: <461017.patch.fbfff38e3e57@nixpkgs.nixlore.dev>
In-Reply-To: <461017@nixpkgs.nixlore.dev>
References: <461017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461017/commits/fbfff38e3e57081f95c42b7476ea44bc0ffef939
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gremlinpython/default.nix          | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/gremlinpython/default.nix b/pkgs/development/python-modules/gremlinpython/default.nix
index 4464edfac965..19881387cec4 100644
--- a/pkgs/development/python-modules/gremlinpython/default.nix
+++ b/pkgs/development/python-modules/gremlinpython/default.nix
@@ -8,7 +8,6 @@
   isodate,
   nest-asyncio,
   pytestCheckHook,
-  mock,
   pyhamcrest,
   pyyaml,
   radish-bdd,
@@ -60,7 +59,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-    mock
     pyhamcrest
     pyyaml
     radish-bdd
@@ -79,6 +77,7 @@ buildPythonPackage rec {
     "tests/driver/test_driver_remote_connection_threaded.py"
     "tests/driver/test_web_socket_client_behavior.py"
     "tests/process/test_dsl.py"
+    "tests/process/test_traversal.py" # dead locks
     "tests/structure/io/test_functionalityio.py"
   ];
 
@@ -86,14 +85,6 @@ buildPythonPackage rec {
     "TestFunctionalGraphSONIO and test_timestamp"
     "TestFunctionalGraphSONIO and test_datetime"
     "TestFunctionalGraphSONIO and test_uuid"
-    "test_transaction_commit"
-    "test_transaction_rollback"
-    "test_transaction_no_begin"
-    "test_multi_commit_transaction"
-    "test_multi_rollback_transaction"
-    "test_multi_commit_and_rollback"
-    "test_transaction_close_tx"
-    "test_transaction_close_tx_from_parent"
   ];
 
   meta = {
