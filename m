From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.elastic-apm: 6.26.2 -> 6.26.3
Date: Wed, 18 Nov 2026 09:58:37 +0000
Message-ID: <589863.patch.9833dd4e9817@nixpkgs.nixlore.dev>
In-Reply-To: <589863@nixpkgs.nixlore.dev>
References: <589863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589863/commits/9833dd4e98175554e60960bafd879a81c4135ccb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/elastic/apm-agent-python/releases/tag/v6.26.3
---
 pkgs/development/python-modules/elastic-apm/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/elastic-apm/default.nix b/pkgs/development/python-modules/elastic-apm/default.nix
index 5abaad0ca271..77a76cc59c06 100644
--- a/pkgs/development/python-modules/elastic-apm/default.nix
+++ b/pkgs/development/python-modules/elastic-apm/default.nix
@@ -33,14 +33,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "elastic-apm";
-  version = "6.26.2";
+  version = "6.26.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elastic";
     repo = "apm-agent-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KfZbRwIQ+DW3gfCkJeo7oSUs4LRsUnvtzbyB7BgGA7E=";
+    hash = "sha256-/GtW5/vNUFPuaZWOsUSdcnQoqQWSTWlOtGSDBlmIwXc=";
   };
 
   build-system = [ setuptools ];
@@ -80,6 +80,7 @@ buildPythonPackage (finalAttrs: {
     "tests/contrib/asyncio/tornado/tornado_tests.py"
     # Exclude starlette test
     "tests/contrib/asyncio/starlette_tests.py"
+    "tests/contrib/asyncio/starlette_instrument_disabled_tests.py"
     # Exclude client tests
     "tests/instrumentation/asyncio_tests/aiohttp_client_tests.py"
   ]
@@ -91,6 +92,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "elasticapm" ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
+
   doInstallCheck = true;
 
   meta = {
