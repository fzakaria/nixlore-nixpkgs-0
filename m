From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.snowflake-connector-python: unbreak python3.14
Date: Mon, 12 Oct 2026 17:33:33 +0000
Message-ID: <573290.patch.9b8ed72c6117@nixpkgs.nixlore.dev>
In-Reply-To: <573290@nixpkgs.nixlore.dev>
References: <573290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573290/commits/9b8ed72c611714ade97291aad1c21b77b9eab11e
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/snowflake-connector-python/default.nix     | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/snowflake-connector-python/default.nix b/pkgs/development/python-modules/snowflake-connector-python/default.nix
index d3b8e616c43d..55e20a3e2991 100644
--- a/pkgs/development/python-modules/snowflake-connector-python/default.nix
+++ b/pkgs/development/python-modules/snowflake-connector-python/default.nix
@@ -120,7 +120,7 @@ buildPythonPackage rec {
     "test/unit/aio/test_oauth_token_async.py"
     "test/unit/aio/test_proxies_async.py"
     # aio tests that connect to the internet
-    "test/unit/aio/test_connection_async_unit.py::test_invalid_backoff_policy"
+    "test/unit/aio/test_connection_async_unit.py"
     "test/unit/aio/test_ocsp.py"
     "test/unit/aio/test_s3_util_async.py::test_download_retry_exceeded_error"
     "test/unit/aio/test_s3_util_async.py::test_accelerate_in_china_endpoint"
@@ -130,6 +130,8 @@ buildPythonPackage rec {
     # snowflake.connector.errors.ProgrammingError: 251008: 251008: Failed to load private key:
     # argument 'password': Cannot convert "<class 'int'>" instance to a buffer.
     "test/unit/aio/test_auth_keypair_async.py::test_auth_keypair"
+    # Read-only directory permission error
+    "test/unit/test_configmanager.py::test_log_debug_config_file_parent_dir_permissions"
   ];
 
   disabledTests = [
