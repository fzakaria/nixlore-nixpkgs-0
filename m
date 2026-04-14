From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.realtime: modernize
Date: Tue, 14 Apr 2026 07:02:58 +0000
Message-ID: <509837.patch.3cf942f45202@nixpkgs.nixlore.dev>
In-Reply-To: <509837@nixpkgs.nixlore.dev>
References: <509837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509837/commits/3cf942f452027e671dd4bdcb9d1c448dfc056faf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- migrate to finalAttrs
- remove hook
---
 .../python-modules/realtime/default.nix       | 37 +++++++++----------
 1 file changed, 17 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/realtime/default.nix b/pkgs/development/python-modules/realtime/default.nix
index f3865a449528..345d00f17c4b 100644
--- a/pkgs/development/python-modules/realtime/default.nix
+++ b/pkgs/development/python-modules/realtime/default.nix
@@ -1,20 +1,19 @@
 {
+  lib,
+  aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
-  lib,
   poetry-core,
-  aiohttp,
-  websockets,
-  typing-extensions,
   pydantic,
   pytest-asyncio,
   pytest-cov-stub,
-  python-dotenv,
   pytestCheckHook,
-  pythonRelaxDepsHook,
+  python-dotenv,
+  typing-extensions,
+  websockets,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "realtime";
   version = "3.0.0a1";
   pyproject = true;
@@ -22,30 +21,28 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "supabase";
     repo = "supabase-py";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Pvu2zyRKS99/KEIWwQXBR7Moegt0KITiaMWi5mi+CL4=";
   };
 
-  sourceRoot = "${src.name}/src/realtime";
+  sourceRoot = "${finalAttrs.src.name}/src/realtime";
+
+  pythonRelaxDeps = [ "websockets" ];
 
   build-system = [ poetry-core ];
 
   dependencies = [
-    websockets
-    typing-extensions
     pydantic
+    typing-extensions
+    websockets
   ];
 
-  nativeBuildInputs = [ pythonRelaxDepsHook ];
-
-  pythonRelaxDeps = [ "websockets" ];
-
   nativeCheckInputs = [
     aiohttp
-    pytestCheckHook
+    pytest-asyncio
     pytest-cov-stub
+    pytestCheckHook
     python-dotenv
-    pytest-asyncio
   ];
 
   pythonImportsCheck = [ "realtime" ];
@@ -58,8 +55,8 @@ buildPythonPackage rec {
   meta = {
     description = "Client library for Supabase Functions";
     homepage = "https://github.com/supabase/supabase-py";
-    changelog = "https://github.com/supabase/supabase-py/blob/v${src.tag}/CHANGELOG.md";
-    maintainers = with lib.maintainers; [ siegema ];
+    changelog = "https://github.com/supabase/supabase-py/blob/v${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ siegema ];
   };
-}
+})
