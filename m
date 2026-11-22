From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.karton-core: 5.9.1 -> 6.1.0
Date: Sun, 22 Nov 2026 09:35:03 +0000
Message-ID: <591666.patch.8ec25dcfed28@nixpkgs.nixlore.dev>
In-Reply-To: <591666@nixpkgs.nixlore.dev>
References: <591666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591666/commits/8ec25dcfed281da8c87a6805079ee3778a7fc317
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/CERT-Polska/karton/releases/tag/v6.1.0
---
 .../python-modules/karton-core/default.nix    | 27 ++++++++++++++++---
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/karton-core/default.nix b/pkgs/development/python-modules/karton-core/default.nix
index ace43f0e7b08..65de73a68e92 100644
--- a/pkgs/development/python-modules/karton-core/default.nix
+++ b/pkgs/development/python-modules/karton-core/default.nix
@@ -1,24 +1,31 @@
 {
   lib,
   aioboto3,
+  boto3,
   buildPythonPackage,
+  cryptography,
+  fastapi,
   fetchFromGitHub,
+  httpx2,
   orjson,
+  pydantic,
+  pyjwt,
   redis,
   setuptools,
-  unittestCheckHook,
+  pytestCheckHook,
+  websockets,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "karton-core";
-  version = "5.9.1";
+  version = "6.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CERT-Polska";
     repo = "karton";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b/wOkOk6LB8uTDsXJrNQ2iru2H6mgaMhIyWSU5y2mx0=";
+    hash = "sha256-pSk/OnymFGD5i9olApuJysoltgA70kBDAhPUosH7fE0=";
   };
 
   build-system = [ setuptools ];
@@ -30,14 +37,26 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     aioboto3
+    boto3
+    cryptography
+    fastapi
+    httpx2
     orjson
+    pydantic
+    pyjwt
     redis
+    websockets
   ];
 
-  nativeCheckInputs = [ unittestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "karton.core" ];
 
+  disabledTestPaths = [
+    # End-to-end tests are disabled
+    "tests/e2e/"
+  ];
+
   meta = {
     description = "Distributed malware processing framework";
     homepage = "https://karton-core.readthedocs.io/";
