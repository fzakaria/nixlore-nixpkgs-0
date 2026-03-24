From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.kopf: 1.40.0 -> 1.44.4
Date: Tue, 24 Mar 2026 01:53:36 +0000
Message-ID: <502893.patch.c85c6a577602@nixpkgs.nixlore.dev>
In-Reply-To: <502893@nixpkgs.nixlore.dev>
References: <502893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502893/commits/c85c6a5776021f7d83ed4967747d0a938beeafe8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kopf/default.nix           | 24 +++++++++++++------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/kopf/default.nix b/pkgs/development/python-modules/kopf/default.nix
index 6597773c5830..520c602fbd31 100644
--- a/pkgs/development/python-modules/kopf/default.nix
+++ b/pkgs/development/python-modules/kopf/default.nix
@@ -10,9 +10,10 @@
   aiohttp,
   iso8601,
   python-json-logger,
-  clickclick,
-  typing-extensions,
+  click,
 
+  jsonpatch,
+  kmock,
   pytest-mock,
   pytest-timeout,
   pytest-asyncio,
@@ -25,14 +26,14 @@
 
 buildPythonPackage rec {
   pname = "kopf";
-  version = "1.40.0";
+  version = "1.44.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nolar";
     repo = "kopf";
     tag = version;
-    hash = "sha256-AXaEV3+p5NytKhuUkoaWBG4oNhPKQwoCRTmUkmb26RQ=";
+    hash = "sha256-AwIaWAwBBmQqxNQqFS8qNDlA+pjw5mQG3XKwamS3oQo=";
   };
 
   build-system = [
@@ -45,8 +46,8 @@ buildPythonPackage rec {
     python-json-logger
     aiohttp
     iso8601
-    clickclick
-    typing-extensions
+    jsonpatch
+    click
   ];
 
   nativeCheckInputs = [
@@ -55,6 +56,7 @@ buildPythonPackage rec {
     pytest-timeout
     pytest-asyncio
     pytest-mock
+    kmock
     freezegun
     certvalidator
     aresponses
@@ -66,12 +68,20 @@ buildPythonPackage rec {
     "tests/admission/test_certificates.py"
     "tests/e2e/test_examples.py"
 
-    #Module certbuilder unavailable in nixpkgs
+    # Module certbuilder unavailable in nixpkgs
     "tests/admission/test_webhook_detection.py"
     "tests/admission/test_webhook_ngrok.py"
     "tests/admission/test_webhook_server.py"
+    "tests/authentication/test_credentials.py"
   ];
 
+  disabledTests = [
+    # assert [] to due missing certificate
+    "test_connection_info_as_ssl_context_when_insecure"
+  ];
+
+  pytestFlags = [ "-Wignore::pytest.PytestUnraisableExceptionWarning" ];
+
   __darwinAllowLocalNetworking = true;
 
   pythonImportsCheck = [
