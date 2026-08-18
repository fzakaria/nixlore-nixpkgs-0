From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] python3Packages.python-socks: 2.8.1 -> 3.0.0
Date: Tue, 18 Aug 2026 19:11:28 +0000
Message-ID: <554025.patch.bfe629074536@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/bfe62907453661947c71358f0d414ceb8da31a1b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/romis2012/python-socks/compare/v2.8.1...v3.0.0

Changelog: https://github.com/romis2012/python-socks/releases/tag/v3.0.0
---
 .../python-modules/python-socks/default.nix          | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-socks/default.nix b/pkgs/development/python-modules/python-socks/default.nix
index 1551e5748a7f..e8add4244595 100644
--- a/pkgs/development/python-modules/python-socks/default.nix
+++ b/pkgs/development/python-modules/python-socks/default.nix
@@ -1,24 +1,26 @@
 {
   lib,
+  anyio,
   async-timeout,
   buildPythonPackage,
   curio,
   fetchFromGitHub,
-  anyio,
   flask,
   pytest-asyncio,
   pytest-trio,
   pytestCheckHook,
   setuptools,
+  starlette,
   tiny-proxy,
   trio,
   trustme,
+  uvicorn,
   yarl,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "python-socks";
-  version = "2.8.1";
+  version = "3.0.0";
   pyproject = true;
 
   __darwinAllowLocalNetworking = true;
@@ -27,7 +29,7 @@ buildPythonPackage (finalAttrs: {
     owner = "romis2012";
     repo = "python-socks";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Eu4xeBZbZvAGfFArMiUlUQQa4yywKWj+azv+OHiKJfU=";
+    hash = "sha256-Pp5059O2k4Bd/+s5ZrOUR6d/+t5T5xeMTqTQ2f4N3RM=";
   };
 
   build-system = [ setuptools ];
@@ -50,17 +52,19 @@ buildPythonPackage (finalAttrs: {
     pytest-asyncio
     pytest-trio
     pytestCheckHook
+    starlette
     tiny-proxy
     trustme
+    uvicorn
     yarl
   ];
 
   pythonImportsCheck = [ "python_socks" ];
 
   meta = {
-    changelog = "https://github.com/romis2012/python-socks/releases/tag/${finalAttrs.src.tag}";
     description = "Core proxy client (SOCKS4, SOCKS5, HTTP) functionality for Python";
     homepage = "https://github.com/romis2012/python-socks";
+    changelog = "https://github.com/romis2012/python-socks/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
