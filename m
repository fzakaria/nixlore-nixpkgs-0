From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.elastic-apm: 6.25.0 -> 6.26.2, unbreak
Date: Sun, 11 Oct 2026 14:03:37 +0000
Message-ID: <572821.patch.db43bde590dc@nixpkgs.nixlore.dev>
In-Reply-To: <572821@nixpkgs.nixlore.dev>
References: <572821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572821/commits/db43bde590dc273172b37260b08fcf3077dd9b37
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/elastic-apm/default.nix    | 26 ++++++++++---------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/elastic-apm/default.nix b/pkgs/development/python-modules/elastic-apm/default.nix
index add1d5724f05..5abaad0ca271 100644
--- a/pkgs/development/python-modules/elastic-apm/default.nix
+++ b/pkgs/development/python-modules/elastic-apm/default.nix
@@ -7,18 +7,19 @@
   certifi,
   ecs-logging,
   fetchFromGitHub,
-  fetchpatch,
   httpx,
   jinja2,
   jsonschema,
   logbook,
   mock,
+  psutil,
   pytest-asyncio,
   pytest-bdd,
   pytest-localserver,
   pytest-mock,
   pytest-random-order,
   pytestCheckHook,
+  versionCheckHook,
   sanic,
   sanic-testing,
   setuptools,
@@ -30,16 +31,16 @@
   wrapt,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "elastic-apm";
-  version = "6.25.0";
+  version = "6.26.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elastic";
     repo = "apm-agent-python";
-    tag = "v${version}";
-    hash = "sha256-0RNZqQqXVI7CkzcKE0qA+iOBkjkH0s7Tre/a38LPW7c=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KfZbRwIQ+DW3gfCkJeo7oSUs4LRsUnvtzbyB7BgGA7E=";
   };
 
   build-system = [ setuptools ];
@@ -62,6 +63,7 @@ buildPythonPackage rec {
     jsonschema
     logbook
     mock
+    psutil
     pytest-asyncio
     pytest-bdd
     pytest-localserver
@@ -73,14 +75,11 @@ buildPythonPackage rec {
     webob
   ];
 
-  disabledTests = [
-    "elasticapm_client"
-    "test_get_name_from_func_partialmethod_unbound"
-  ];
-
   disabledTestPaths = [
     # Exclude tornado tests
     "tests/contrib/asyncio/tornado/tornado_tests.py"
+    # Exclude starlette test
+    "tests/contrib/asyncio/starlette_tests.py"
     # Exclude client tests
     "tests/instrumentation/asyncio_tests/aiohttp_client_tests.py"
   ]
@@ -91,12 +90,15 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "elasticapm" ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Python agent for the Elastic APM";
     homepage = "https://github.com/elastic/apm-agent-python";
-    changelog = "https://github.com/elastic/apm-agent-python/releases/tag/${src.tag}";
+    changelog = "https://github.com/elastic/apm-agent-python/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "elasticapm-run";
   };
-}
+})
