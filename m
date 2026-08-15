From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python3Packages.aiobtclientapi: 1.1.4 -> 2.0.1
Date: Sat, 15 Aug 2026 04:07:37 +0000
Message-ID: <552880.patch.9118867e1fe8@nixpkgs.nixlore.dev>
In-Reply-To: <552880@nixpkgs.nixlore.dev>
References: <552880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552880/commits/9118867e1fe8cbf1da939f1ab13b60fad790bfea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiobtclientapi/default.nix      | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/aiobtclientapi/default.nix b/pkgs/development/python-modules/aiobtclientapi/default.nix
index 68b95bd79d98..6820c40b303e 100644
--- a/pkgs/development/python-modules/aiobtclientapi/default.nix
+++ b/pkgs/development/python-modules/aiobtclientapi/default.nix
@@ -7,6 +7,7 @@
   httpx,
   torf,
   pytest-asyncio,
+  pytest-cov-stub,
   pytest-mock,
   pytestCheckHook,
   setuptools,
@@ -14,23 +15,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiobtclientapi";
-  version = "1.1.4";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "plotski";
     repo = "aiobtclientapi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ga3EyKhfdEKkjFktUlgLSX54QbTc/a48vmWjmRqa+4w=";
+    hash = "sha256-7LpLkbN1PJCLOGjPm3HN2LWS0JeFzP7se6NGEtZb6uk=";
   };
 
-  pythonRelaxDeps = [
-    "async-timeout"
-  ];
+  pythonRelaxDeps = [ "async-timeout" ];
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
   dependencies = [
     aiobtclientrpc
@@ -41,6 +38,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     pytest-asyncio
+    pytest-cov-stub
     pytest-mock
     pytestCheckHook
   ];
