From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aiocoap: 0.4.15 -> 0.4.17
Date: Thu, 25 Dec 2025 17:41:33 +0000
Message-ID: <474160.patch.6337936c1f24@nixpkgs.nixlore.dev>
In-Reply-To: <474160@nixpkgs.nixlore.dev>
References: <474160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474160/commits/6337936c1f240ae021f5b417975fec6a0080f6cf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/chrysn/aiocoap/blob/0.4.17/NEWS
---
 pkgs/development/python-modules/aiocoap/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/aiocoap/default.nix b/pkgs/development/python-modules/aiocoap/default.nix
index 86daf1684b14..a3552ded199a 100644
--- a/pkgs/development/python-modules/aiocoap/default.nix
+++ b/pkgs/development/python-modules/aiocoap/default.nix
@@ -10,8 +10,6 @@
   ge25519,
   pygments,
   pytestCheckHook,
-  pythonAtLeast,
-  pythonOlder,
   setuptools,
   termcolor,
   websockets,
@@ -19,16 +17,14 @@
 
 buildPythonPackage rec {
   pname = "aiocoap";
-  version = "0.4.15";
+  version = "0.4.17";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "chrysn";
     repo = "aiocoap";
     tag = version;
-    hash = "sha256-OYFHeTM1KXQfxeRoxYKdir3RnWJNua8YBmBUWIqADoI=";
+    hash = "sha256-l9MChfvBTJn/ABTqrw4i+YUNGJnDZmOJS/kumImaa/s=";
   };
 
   build-system = [ setuptools ];
@@ -66,6 +62,7 @@ buildPythonPackage rec {
     "test_001"
     # CLI test
     "test_help"
+    "test_blame"
   ];
 
   pythonImportsCheck = [ "aiocoap" ];
@@ -73,7 +70,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python CoAP library";
     homepage = "https://aiocoap.readthedocs.io/";
-    changelog = "https://github.com/chrysn/aiocoap/blob/${version}/NEWS";
+    changelog = "https://github.com/chrysn/aiocoap/blob/${src.tag}/NEWS";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
