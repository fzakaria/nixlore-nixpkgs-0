From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.cbor2: clean-up
Date: Mon, 13 Oct 2025 12:04:17 +0000
Message-ID: <451653.patch.ec0703a53225@nixpkgs.nixlore.dev>
In-Reply-To: <451653@nixpkgs.nixlore.dev>
References: <451653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451653/commits/ec0703a5322587138f9c0fc12146ff14cb1875c9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cbor2/default.nix          | 28 ++++++++-----------
 1 file changed, 11 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/cbor2/default.nix b/pkgs/development/python-modules/cbor2/default.nix
index 1f9ee232ebea..698d88e2c5bf 100644
--- a/pkgs/development/python-modules/cbor2/default.nix
+++ b/pkgs/development/python-modules/cbor2/default.nix
@@ -2,18 +2,13 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
-
-  withCExtensions ? true,
-
-  # build-system
-  setuptools,
-  setuptools-scm,
-
-  # tests
   hypothesis,
   pytest-cov-stub,
   pytestCheckHook,
+  pythonOlder,
+  setuptools-scm,
+  setuptools,
+  withCExtensions ? true,
 }:
 
 buildPythonPackage rec {
@@ -21,8 +16,6 @@ buildPythonPackage rec {
   version = "5.7.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-P22EP0200OxQHEZFPCKk++uxq/tbdA4byrNMYVzXQGs=";
@@ -33,8 +26,6 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
-  pythonImportsCheck = [ "cbor2" ];
-
   nativeCheckInputs = [
     hypothesis
     pytest-cov-stub
@@ -49,12 +40,15 @@ buildPythonPackage rec {
     inherit withCExtensions;
   };
 
-  meta = with lib; {
-    changelog = "https://github.com/agronholm/cbor2/releases/tag/${version}";
+  pythonImportsCheck = [ "cbor2" ];
+
+  meta = {
     description = "Python CBOR (de)serializer with extensive tag support";
-    mainProgram = "cbor2";
+    changelog = "https://github.com/agronholm/cbor2/releases/tag/${version}";
     homepage = "https://github.com/agronholm/cbor2";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = [ ];
+    mainProgram = "cbor2";
+
   };
 }
