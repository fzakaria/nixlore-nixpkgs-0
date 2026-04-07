From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.requests-cache: 1.2.1 -> 1.3.1
Date: Tue, 07 Apr 2026 12:20:13 +0000
Message-ID: <507585.patch.c7e226a9c6e0@nixpkgs.nixlore.dev>
In-Reply-To: <507585@nixpkgs.nixlore.dev>
References: <507585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507585/commits/c7e226a9c6e016b3045e0c06b1e75e6308dacd95
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/requests-cache/requests-cache/blob/v1.3.1/HISTORY.md
---
 .../python-modules/requests-cache/default.nix | 40 +++++++++----------
 1 file changed, 18 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/requests-cache/default.nix b/pkgs/development/python-modules/requests-cache/default.nix
index 329d359480a0..d3308e715747 100644
--- a/pkgs/development/python-modules/requests-cache/default.nix
+++ b/pkgs/development/python-modules/requests-cache/default.nix
@@ -2,14 +2,13 @@
   lib,
   attrs,
   buildPythonPackage,
-  bson,
+  hatchling,
   boto3,
   botocore,
   cattrs,
   fetchFromGitHub,
   itsdangerous,
   platformdirs,
-  poetry-core,
   psutil,
   pymongo,
   pytestCheckHook,
@@ -23,27 +22,27 @@
   rich,
   tenacity,
   time-machine,
-  timeout-decorator,
   ujson,
+  orjson,
   urllib3,
   url-normalize,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "requests-cache";
-  version = "1.2.1";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "requests-cache";
     repo = "requests-cache";
-    tag = "v${version}";
-    hash = "sha256-juRCcBUr+Ko6kVPpUapwRbUGqWLKaRiCqppOc3S5FMU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-t9SJ+enZHHYPRXaSrPop2hVOagE4oMnuXExO2DeNttc=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     attrs
     cattrs
     platformdirs
@@ -57,12 +56,15 @@ buildPythonPackage rec {
       boto3
       botocore
     ];
-    mongodbo = [ pymongo ];
+    mongodb = [ pymongo ];
     redis = [ redis ];
-    bson = [ bson ];
-    json = [ ujson ];
     security = [ itsdangerous ];
     yaml = [ pyyaml ];
+    all = [
+      orjson
+      ujson
+    ]
+    ++ (with finalAttrs.optional-dependencies; dynamodb ++ mongodb ++ redis ++ security ++ yaml);
   };
 
   nativeCheckInputs = [
@@ -75,10 +77,7 @@ buildPythonPackage rec {
     rich
     tenacity
     time-machine
-    timeout-decorator
-  ]
-  ++ optional-dependencies.json
-  ++ optional-dependencies.security;
+  ];
 
   preCheck = ''
     export HOME=$(mktemp -d);
@@ -90,11 +89,8 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    # Tests are flaky in the sandbox
-    "test_remove_expired_responses"
-    # Tests that broke with urllib 2.0.5
+    # Flaky
     "test_request_only_if_cached__stale_if_error__expired"
-    "test_stale_if_error__error_code"
   ];
 
   pythonImportsCheck = [ "requests_cache" ];
@@ -102,8 +98,8 @@ buildPythonPackage rec {
   meta = {
     description = "Persistent cache for requests library";
     homepage = "https://github.com/reclosedev/requests-cache";
-    changelog = "https://github.com/requests-cache/requests-cache/blob/v${version}/HISTORY.md";
+    changelog = "https://github.com/requests-cache/requests-cache/blob/$v{finalAttrs.version}/HISTORY.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
