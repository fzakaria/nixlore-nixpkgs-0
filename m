From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/57] python3Packages.b2sdk: 2.9.4 -> 2.10.2
Date: Wed, 07 Jan 2026 18:10:03 +0000
Message-ID: <477824.patch.a20427fd352e@nixpkgs.nixlore.dev>
In-Reply-To: <477824@nixpkgs.nixlore.dev>
References: <477824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477824/commits/a20427fd352eac0e5c3c8a186195308ac90fbabc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Backblaze/b2-sdk-python/compare/v2.9.4...v2.10.2

Changelog: https://github.com/Backblaze/b2-sdk-python/blob/v2.10.2/CHANGELOG.md
---
 .../python-modules/b2sdk/default.nix          | 32 +++++--------------
 1 file changed, 8 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/b2sdk/default.nix b/pkgs/development/python-modules/b2sdk/default.nix
index 4010935371ed..25d7af265d13 100644
--- a/pkgs/development/python-modules/b2sdk/default.nix
+++ b/pkgs/development/python-modules/b2sdk/default.nix
@@ -3,8 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  glibcLocales,
-  importlib-metadata,
   logfury,
   annotated-types,
   packaging,
@@ -12,25 +10,25 @@
   pyfakefs,
   pytest-lazy-fixtures,
   pytest-mock,
+  pytest-timeout,
   pytestCheckHook,
   pythonOlder,
   requests,
+  responses,
   tqdm,
   typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "b2sdk";
-  version = "2.9.4";
+  version = "2.10.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "Backblaze";
     repo = "b2-sdk-python";
     tag = "v${version}";
-    hash = "sha256-VXdvRJvmozrDsUu1J5Jz9I2733Cwe8OBbafc1fCEuGw=";
+    hash = "sha256-RWHD1ARPSKHmGKY0xdCBn3Qj4GxAfn4o8eacMQ5RT1k=";
   };
 
   build-system = [ pdm-backend ];
@@ -41,33 +39,19 @@ buildPythonPackage rec {
     logfury
     requests
   ]
-  ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ]
   ++ lib.optionals (pythonOlder "3.12") [ typing-extensions ];
 
   nativeCheckInputs = [
     pytest-lazy-fixtures
     pytest-mock
+    pytest-timeout
     pytestCheckHook
+    responses
     tqdm
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ glibcLocales ];
-
-  disabledTestPaths = [
-    # requires aws s3 auth
-    "test/integration/test_download.py"
-    "test/integration/test_upload.py"
-
-    # Requires backblaze auth
-    "test/integration/test_bucket.py"
   ];
 
-  disabledTests = [
-    # Test requires an API key
-    "test_raw_api"
-    "test_files_headers"
-    "test_large_file"
-    "test_file_info_b2_attributes"
-    "test_sync_folder"
+  enabledTestPaths = [
+    "test/unit"
   ];
 
   pythonImportsCheck = [ "b2sdk" ];
