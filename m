From: "Nicholas Gigliotti" <ndgigliotti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shopify-spy: 0.5.1 -> 0.7.0
Date: Tue, 01 Dec 2026 03:07:25 +0000
Message-ID: <595921.patch.3bc8016a6c06@nixpkgs.nixlore.dev>
In-Reply-To: <595921@nixpkgs.nixlore.dev>
References: <595921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595921/commits/3bc8016a6c06dcd7065492eae4ea3c38e3487053
X-GitHub-Login: ndgigliotti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ndgigliotti/shopify-spy/blob/v0.7.0/CHANGELOG.md
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/shopify-spy/default.nix    | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/shopify-spy/default.nix b/pkgs/development/python-modules/shopify-spy/default.nix
index f7e63c57d92c..d182e6790e1d 100644
--- a/pkgs/development/python-modules/shopify-spy/default.nix
+++ b/pkgs/development/python-modules/shopify-spy/default.nix
@@ -7,8 +7,9 @@
   hatchling,
 
   # dependencies
+  certifi,
+  curl-cffi,
   defusedxml,
-  httpx,
   platformdirs,
   protego,
   pydantic,
@@ -23,35 +24,35 @@
   openpyxl,
   pytest-asyncio,
   pytestCheckHook,
-  respx,
+  trustme,
   writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "shopify-spy";
-  version = "0.5.1";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ndgigliotti";
     repo = "shopify-spy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P7ktj/I9C4OjnIzeHfK/z+/jkbgz88AG9G03qzobk2w=";
+    hash = "sha256-Ss3BaX0cPP50BK4oEWqRAj0fIIQEYlm9CzIyeRqOk+g=";
   };
 
   build-system = [ hatchling ];
 
   dependencies = [
+    certifi
+    curl-cffi
     defusedxml
-    httpx
     platformdirs
     protego
     pydantic
     pyyaml
     rich
     typer
-  ]
-  ++ httpx.optional-dependencies.socks;
+  ];
 
   optional-dependencies = {
     excel = [ xlsxwriter ];
@@ -61,7 +62,7 @@ buildPythonPackage (finalAttrs: {
     openpyxl
     pytest-asyncio
     pytestCheckHook
-    respx
+    trustme
     writableTmpDirAsHomeHook
   ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
@@ -79,7 +80,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "shopify_spy" ];
 
   meta = {
-    description = "Python library and CLI to scrape product data, images, and collections from Shopify and WooCommerce stores";
+    description = "Python library and CLI to scrape product data, images, and collections from Shopify, WooCommerce, Magento, BigCommerce, Squarespace and other stores";
     homepage = "https://github.com/ndgigliotti/shopify-spy";
     changelog = "https://github.com/ndgigliotti/shopify-spy/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
