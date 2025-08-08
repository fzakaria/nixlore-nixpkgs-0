From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.functions-framework: 3.8.3 -> 3.9.2
Date: Fri, 08 Aug 2025 18:49:34 +0000
Message-ID: <432068.patch.b98ad28008b8@nixpkgs.nixlore.dev>
In-Reply-To: <432068@nixpkgs.nixlore.dev>
References: <432068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432068/commits/b98ad28008b8602f12a261742e3b124a55294cfd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/GoogleCloudPlatform/functions-framework-python/blob/v3.9.2/CHANGELOG.md
---
 .../functions-framework/default.nix              | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/functions-framework/default.nix b/pkgs/development/python-modules/functions-framework/default.nix
index c519ba0a70fb..cd0e2177eba6 100644
--- a/pkgs/development/python-modules/functions-framework/default.nix
+++ b/pkgs/development/python-modules/functions-framework/default.nix
@@ -8,25 +8,29 @@
   fetchFromGitHub,
   flask,
   gunicorn,
+  httpx,
   pretend,
   pytest-asyncio,
   pytestCheckHook,
   requests,
   setuptools,
+  starlette,
+  uvicorn,
+  uvicorn-worker,
   watchdog,
   werkzeug,
 }:
 
 buildPythonPackage rec {
   pname = "functions-framework";
-  version = "3.8.3";
+  version = "3.9.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GoogleCloudPlatform";
     repo = "functions-framework-python";
     rev = "v${version}";
-    hash = "sha256-kfoSGe08vCOXunzFH5FA7/NesOwAklfChKeoIfBXBlQ=";
+    hash = "sha256-TvC+URJtsquBX/5F5Z2Nw/4sD3hsvF2c/jlv87lGjfM=";
   };
 
   build-system = [ setuptools ];
@@ -37,25 +41,29 @@ buildPythonPackage rec {
     deprecation
     flask
     gunicorn
+    starlette
+    uvicorn
+    uvicorn-worker
     watchdog
     werkzeug
   ];
 
   nativeCheckInputs = [
     docker
+    httpx
     pretend
     pytest-asyncio
     pytestCheckHook
     requests
   ];
 
+  pythonImportsCheck = [ "functions_framework" ];
+
   disabledTests = [
     # Test requires a running Docker instance
     "test_cloud_run_http"
   ];
 
-  pythonImportsCheck = [ "functions_framework" ];
-
   meta = {
     description = "FaaS (Function as a service) framework for writing portable Python functions";
     homepage = "https://github.com/GoogleCloudPlatform/functions-framework-python";
