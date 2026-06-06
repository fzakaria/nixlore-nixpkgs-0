From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.cross-web: 0.4.1 -> 0.7.0
Date: Sat, 06 Jun 2026 09:13:26 +0000
Message-ID: <528725.patch.c451f91f5d00@nixpkgs.nixlore.dev>
In-Reply-To: <528725@nixpkgs.nixlore.dev>
References: <528725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528725/commits/c451f91f5d000b1bc74e9f8b84dd474e4b62ea60
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/usecross/cross-web/blob/0.7.0/CHANGELOG.md
---
 .../python-modules/cross-web/default.nix      | 56 +++++++++----------
 1 file changed, 25 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/python-modules/cross-web/default.nix b/pkgs/development/python-modules/cross-web/default.nix
index 738faa760522..827ce4c250ff 100644
--- a/pkgs/development/python-modules/cross-web/default.nix
+++ b/pkgs/development/python-modules/cross-web/default.nix
@@ -1,54 +1,43 @@
 {
   lib,
+  aiohttp,
   buildPythonPackage,
+  chalice,
+  django,
+  fastapi,
   fetchFromGitHub,
-
-  # build-system
+  flask,
   hatchling,
-
-  # dependencies
-  typing-extensions,
-
-  # optional-dependencies
-  fastapi,
   httpx,
+  litestar,
+  pytest-asyncio,
+  pytest-django,
+  pytestCheckHook,
   python-multipart,
+  quart,
+  sanic-testing,
+  sanic,
   starlette,
-  django,
-  flask,
+  typing-extensions,
   werkzeug,
-  sanic,
-  aiohttp,
   yarl,
-  quart,
-  chalice,
-  litestar,
-  sanic-testing,
-
-  # tests
-  pytest-asyncio,
-  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "cross-web";
-  version = "0.4.1";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "usecross";
     repo = "cross-web";
     rev = finalAttrs.version;
-    hash = "sha256-CH7SKePJcBgLPrdb3/qoim0Wzdx78+rNpJFWDHO7JWA=";
+    hash = "sha256-JxwzTU17jCQMFNCtmcZVAZQnwDZjHNxCGNdKhkCMoPs=";
   };
 
-  build-system = [
-    hatchling
-  ];
+  build-system = [ hatchling ];
 
-  dependencies = [
-    typing-extensions
-  ];
+  dependencies = [ typing-extensions ];
 
   optional-dependencies = {
     integrations = [
@@ -71,13 +60,18 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     pytest-asyncio
+    pytest-django
     pytestCheckHook
   ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
-  pythonImportsCheck = [
-    "cross_web"
-  ];
+  pythonImportsCheck = [ "cross_web" ];
+
+  preCheck = ''
+    export PYTHONPATH="$PYTHONPATH:$PWD/tests"
+  '';
+
+  env.DJANGO_SETTINGS_MODULE = "testing._django_settings";
 
   meta = {
     description = "Universal web framework adapter for Python";
