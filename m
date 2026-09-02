From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/93] python3Packages.aiomodernforms: 0.1.8 -> 0.2.0
Date: Wed, 02 Sep 2026 20:39:23 +0000
Message-ID: <559280.patch.7d68322c97d4@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/7d68322c97d4bc075da3456708aeae0d6638c542
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wonderslug/aiomodernforms/compare/v0.1.8...v0.2.0

Changelog: https://github.com/wonderslug/aiomodernforms/releases/tag/v0.1.9
           https://github.com/wonderslug/aiomodernforms/releases/tag/v0.2.0
---
 .../python-modules/aiomodernforms/default.nix | 27 +++++--------------
 1 file changed, 6 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/aiomodernforms/default.nix b/pkgs/development/python-modules/aiomodernforms/default.nix
index 8d89103e33ad..38d01cb8d4d8 100644
--- a/pkgs/development/python-modules/aiomodernforms/default.nix
+++ b/pkgs/development/python-modules/aiomodernforms/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   setuptools,
   aiohttp,
   backoff,
@@ -12,27 +11,18 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "aiomodernforms";
-  version = "0.1.8";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wonderslug";
     repo = "aiomodernforms";
-    rev = "v${version}";
-    hash = "sha256-Vx51WBjjNPIfLlwMnAuwHnGNljhnjKkU0tWB9M9rjsw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KSCADrZJgoXTo6+k3fVd0eQzattKmmT8HYyEAogrGDU=";
   };
 
-  patches = [
-    # https://github.com/wonderslug/aiomodernforms/pull/274
-    (fetchpatch {
-      name = "replace-async-timeout-with-asyncio.timeout.patch";
-      url = "https://github.com/wonderslug/aiomodernforms/commit/61f1330b2fc244565fd97ae392b9778faa1bab09.patch";
-      hash = "sha256-7sy5/HgPYgVpULgeEu3tFBa2iXIskAqcarf0RndxTpE=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
@@ -47,20 +37,15 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # https://github.com/wonderslug/aiomodernforms/issues/273
-    "test_connection_error"
-    "test_empty_response"
-  ];
-
   __darwinAllowLocalNetworking = true;
 
   pythonImportsCheck = [ "aiomodernforms" ];
 
   meta = {
+    changelog = "https://github.com/wonderslug/aiomodernforms/releases/tag/${finalAttrs.src.tag}";
     description = "Asynchronous Python client for Modern Forms fans";
     homepage = "https://github.com/wonderslug/aiomodernforms";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
