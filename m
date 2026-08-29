From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioprometheus: unstable-2023-03-14 -> 22.5.0-unstable-2023-12-27
Date: Sat, 29 Aug 2026 16:31:41 +0000
Message-ID: <557743.patch.56f1aea31436@nixpkgs.nixlore.dev>
In-Reply-To: <557743@nixpkgs.nixlore.dev>
References: <557743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557743/commits/56f1aea31436aea51e45b9cd959bfc8500eeb67c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c5c948b0ab2728590950871ff3432b8f30b3ebb4)
---
 .../python-modules/aioprometheus/default.nix  | 36 ++++++++++---------
 1 file changed, 20 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/aioprometheus/default.nix b/pkgs/development/python-modules/aioprometheus/default.nix
index 8f15d643743f..f4ad28d69c8c 100644
--- a/pkgs/development/python-modules/aioprometheus/default.nix
+++ b/pkgs/development/python-modules/aioprometheus/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   orjson,
   quantile-python,
   aiohttp,
@@ -14,29 +15,24 @@
   uvicorn,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "aioprometheus";
-  version = "unstable-2023-03-14";
-  format = "setuptools";
+  version = "22.5.0-unstable-2023-12-27";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "claws";
     repo = "aioprometheus";
-    rev = "4786678b413d166c0b6e0041558d11bc1a7097b2";
-    hash = "sha256-2z68rQkMjYqkszg5Noj9owWUWQGOEp/91RGiWiyZVOY=";
+    rev = "2fabe659c3c5259b50ac90c3106df7d41b8a3c74";
+    hash = "sha256-GD4vJ+1P3TBg3rBvlMArRBOWRIzT/y+2cHfkPRLkjdQ=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+  dependencies = [
     orjson
     quantile-python
   ];
 
-  optional-dependencies = {
-    aiohttp = [ aiohttp ];
-    starlette = [ starlette ];
-    quart = [ quart ];
-  };
-
   nativeCheckInputs = [
     pytestCheckHook
     aiohttp-basicauth
@@ -44,15 +40,23 @@ buildPythonPackage rec {
     fastapi
     uvicorn
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "aioprometheus" ];
 
+  __darwinAllowLocalNetworking = true;
+
+  passthru.optional-dependencies = {
+    aiohttp = [ aiohttp ];
+    starlette = [ starlette ];
+    quart = [ quart ];
+  };
+
   meta = {
     description = "Prometheus Python client library for asyncio-based applications";
     homepage = "https://github.com/claws/aioprometheus";
-    changelog = "https://github.com/claws/aioprometheus/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/claws/aioprometheus/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.ryand56 ];
   };
-}
+})
