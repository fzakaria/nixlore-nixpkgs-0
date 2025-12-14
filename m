From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/29] python3Packages.paypal-checkout-serversdk: update src to fetchPypi, disable tests
Date: Sun, 14 Dec 2025 16:01:06 +0000
Message-ID: <470777.patch.24014011c7ce@nixpkgs.nixlore.dev>
In-Reply-To: <470777@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777/commits/24014011c7ce1fedc1f813d986ea935cc54f76d9
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../paypal-checkout-serversdk/default.nix     | 24 ++++++-------------
 1 file changed, 7 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/paypal-checkout-serversdk/default.nix b/pkgs/development/python-modules/paypal-checkout-serversdk/default.nix
index 7db5b1a863ad..227cd1c85668 100644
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
@@ -30,17 +29,8 @@ buildPythonPackage rec {
 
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
     changelog = "https://github.com/paypal/Checkout-Python-SDK/releases/tag/${version}";
