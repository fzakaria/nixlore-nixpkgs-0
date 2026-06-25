From: "LodWKobku" <lodwkobku@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] python3Packages.lark-oapi: added package tests, nix-update-script, optional deps and alias
Date: Thu, 25 Jun 2026 11:24:37 +0000
Message-ID: <535249.patch.3ecf377c05ff@nixpkgs.nixlore.dev>
In-Reply-To: <535249@nixpkgs.nixlore.dev>
References: <535249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535249/commits/3ecf377c05ff1c23248c0d8b471031e60874c0e9
X-GitHub-Login: LodWKobku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lark-oapi/default.nix      | 42 +++++++++++++++++--
 pkgs/top-level/python-aliases.nix             |  1 +
 2 files changed, 40 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/lark-oapi/default.nix b/pkgs/development/python-modules/lark-oapi/default.nix
index 95d1188c0cbc..f16e1c54ce82 100644
--- a/pkgs/development/python-modules/lark-oapi/default.nix
+++ b/pkgs/development/python-modules/lark-oapi/default.nix
@@ -2,14 +2,23 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  nix-update-script,
+  # Build system
   setuptools,
+  # Dependencies
   httpx,
   pycryptodome,
-  pytest-asyncio,
-  pytestCheckHook,
   requests,
   requests-toolbelt,
   websockets,
+  # Optional dependencies
+  aiohttp,
+  fastapi,
+  uvicorn,
+  flask,
+  # Tests
+  pytest-asyncio,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -34,9 +43,23 @@ buildPythonPackage (finalAttrs: {
     websockets
   ];
 
+  optional-dependencies = {
+    aiohttp = [
+      aiohttp
+    ];
+    fastapi = [
+      fastapi
+      uvicorn
+    ];
+    flask = [
+      flask
+    ];
+  };
+
   # websockets 16.0 is compatible despite the <16 metadata constraint
   pythonRelaxDeps = [ "websockets" ];
 
+  # Tests
   nativeCheckInputs = [
     pytest-asyncio
     pytestCheckHook
@@ -44,10 +67,23 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "lark_oapi" ];
 
+  enabledTestPaths = [
+    "lark_oapi/channel/tests"
+  ];
+
+  disabledTestPaths = [
+    "lark_oapi/channel/tests/test_client_lifecycle.py" # Inconsistent test
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Larksuite development interface SDK";
     homepage = "https://github.com/larksuite/oapi-sdk-python";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.knightfemale ];
+    maintainers = with lib.maintainers; [
+      knightfemale
+      LodWKobku
+    ];
   };
 })
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 3f11e104f09d..7d412289e4e4 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -472,6 +472,7 @@ mapAliases {
   Nuitka = throw "'Nuitka' has been renamed to/replaced by 'nuitka'"; # Converted to throw 2025-10-29
   numpy_1 = throw "'numpy_1' has been deprecated in favor of 'numpy', as an old unmaintained version."; # added 2026-10-06
   numpy_2 = warnAlias "'numpy_2' has been renamed to 'numpy'"; # added 2026-10-06
+  oapi-sdk-python = throw "This project have inconsistent naming, use pypi name 'lark-oapi'"; # added 2026-06-25
   oauth2 = throw "oauth2 has been removed as it is unmaintained"; # added 2025-05-16
   oauth = throw "oauth has been removed as it is unmaintained"; # added 2025-05-16
   objax = throw "objax has been removed because the upstream project was archived."; # Added 2025-10-04
