From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.paypal-checkout-serversdk: update src to fetchPypi, disable tests, remove changelog
Date: Mon, 15 Dec 2025 23:14:11 +0000
Message-ID: <471179.patch.4ad6f074d0ce@nixpkgs.nixlore.dev>
In-Reply-To: <471179@nixpkgs.nixlore.dev>
References: <471179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471179/commits/4ad6f074d0ce40816354edcb8c094729c72acf65
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../paypal-checkout-serversdk/default.nix     | 25 ++++++-------------
 1 file changed, 7 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/paypal-checkout-serversdk/default.nix b/pkgs/development/python-modules/paypal-checkout-serversdk/default.nix
index 7db5b1a863ad..0d5279469971 100644
--- a/pkgs/development/python-modules/paypal-checkout-serversdk/default.nix
+++ b/pkgs/development/python-modules/paypal-checkout-serversdk/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchPypi,
 
   # propagates
   paypalhttp,
@@ -16,11 +16,10 @@ buildPythonPackage rec {
   version = "1.0.1";
   format = "setuptools";
 
-  src = fetchFromGitHub {
-    owner = "paypal";
-    repo = "Checkout-Python-SDK";
-    tag = version;
-    hash = "sha256-04ojNJeqVMdhnGpeCD+wzgKGLI22tVvrMW3gF/SH7KU=";
+  src = fetchPypi {
+    inherit version;
+    pname = "paypal-checkout-serversdk";
+    hash = "sha256-gPYrotn+IrWMLOHzEBRqz2A3CISTOY26ixu2e0k67l4=";
   };
 
   postPatch = ''
@@ -30,20 +29,10 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ paypalhttp ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-    responses
-  ];
-
-  disabledTests = [
-    # network tests
-    "testOrdersPatchTest"
-    "testOrdersCreateTest"
-    "testOrderGetRequestTest"
-  ];
+  # test_harness.py is missing
+  doInstallCheck = false;
 
   meta = {
-    changelog = "https://github.com/paypal/Checkout-Python-SDK/releases/tag/${version}";
     description = "Python SDK for Checkout RESTful APIs";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ hexa ];
