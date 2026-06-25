From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.midea-local: enable tests
Date: Thu, 25 Jun 2026 10:56:40 +0000
Message-ID: <535245.patch.839992b7f1bb@nixpkgs.nixlore.dev>
In-Reply-To: <535245@nixpkgs.nixlore.dev>
References: <535245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535245/commits/839992b7f1bb10bf94c2b405cdaa229abdbb5380
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/midea-local/default.nix    | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/midea-local/default.nix b/pkgs/development/python-modules/midea-local/default.nix
index 8d0162e0d8ed..1dc8a846db1d 100644
--- a/pkgs/development/python-modules/midea-local/default.nix
+++ b/pkgs/development/python-modules/midea-local/default.nix
@@ -1,17 +1,21 @@
 {
   lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
   aiofiles,
   aiohttp,
+  buildPythonPackage,
   colorlog,
   commonregex,
   defusedxml,
   deprecated,
+  fetchFromGitHub,
   ifaddr,
-  pycryptodome,
   platformdirs,
+  pycryptodome,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  setuptools,
+  typing-extensions,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -40,6 +44,13 @@ buildPythonPackage (finalAttrs: {
     platformdirs
   ];
 
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+    typing-extensions
+  ];
+
   pythonImportsCheck = [ "midealocal" ];
 
   meta = {
