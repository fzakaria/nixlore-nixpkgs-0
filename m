From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qbusmqttapi: 1.5.1 -> 1.6.1
Date: Tue, 24 Nov 2026 23:17:46 +0000
Message-ID: <592736.patch.8e04e248e401@nixpkgs.nixlore.dev>
In-Reply-To: <592736@nixpkgs.nixlore.dev>
References: <592736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592736/commits/8e04e248e401f77116896a0d9d8a4535e71b8a2a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Qbus-iot/qbusmqttapi/compare/v1.5.1...v1.6.1

Changelog: https://github.com/Qbus-iot/qbusmqttapi/releases/tag/v1.6.1
---
 .../python-modules/qbusmqttapi/default.nix    | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/qbusmqttapi/default.nix b/pkgs/development/python-modules/qbusmqttapi/default.nix
index 731d9e9f8705..d5996a10221c 100644
--- a/pkgs/development/python-modules/qbusmqttapi/default.nix
+++ b/pkgs/development/python-modules/qbusmqttapi/default.nix
@@ -3,20 +3,20 @@
   fetchFromGitHub,
   lib,
   hatchling,
-  aiohttp,
-  yarl,
+  pytest-cov-stub,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "qbusmqttapi";
-  version = "1.5.1";
+  version = "1.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Qbus-iot";
     repo = "qbusmqttapi";
     tag = "v${version}";
-    hash = "sha256-dxrJzmDb+uClZYfIjhUStYcNOSm90pIZlNdxbbRl4N0=";
+    hash = "sha256-jEXG3oxm6vk4lcs1MVoD5MmqucbPQ4uzgnsQM1Jhq1c=";
   };
 
   postPatch = ''
@@ -27,15 +27,12 @@ buildPythonPackage rec {
 
   build-system = [ hatchling ];
 
-  dependencies = [
-    aiohttp
-    yarl
-  ];
-
   pythonImportsCheck = [ "qbusmqttapi" ];
 
-  # upstream has no tests
-  doCheck = false;
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
 
   meta = {
     description = "MQTT API for Qbus Home Automation";
