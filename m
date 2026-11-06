From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] python3Packages.python-open-router: 0.4.0 -> 0.5.0
Date: Fri, 06 Nov 2026 01:23:47 +0000
Message-ID: <583840.patch.6c7bc6cd1830@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/6c7bc6cd1830bb238fbe43040618077f4d1e7e96
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/joostlek/python-open-router/compare/v0.4.0...v0.5.0

Changelog: https://github.com/joostlek/python-open-router/releases/tag/v0.5.0
---
 .../python-open-router/default.nix            | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/python-open-router/default.nix b/pkgs/development/python-modules/python-open-router/default.nix
index b63b290ef2ff..f88d6c194da7 100644
--- a/pkgs/development/python-modules/python-open-router/default.nix
+++ b/pkgs/development/python-modules/python-open-router/default.nix
@@ -1,30 +1,30 @@
 {
   lib,
+  aiohttp,
+  aiointercept,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
-  aiohttp,
-  yarl,
   mashumaro,
   orjson,
+  poetry-core,
   pyprojectVersionPatchHook,
-  pytestCheckHook,
   pytest-asyncio,
   pytest-cov-stub,
-  aioresponses,
+  pytestCheckHook,
   syrupy,
+  yarl,
 }:
 
 buildPythonPackage rec {
   pname = "python-open-router";
-  version = "0.4.0";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "joostlek";
     repo = "python-open-router";
     tag = "v${version}";
-    hash = "sha256-hf8Ay3/xXH262/1R07mN0iQpOlHFhHb6VUZoYQEq8YI=";
+    hash = "sha256-Bl+BQePvH4rgGCH4uXS3yVDTGP0XfSId0UdMrfThF0I=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
@@ -33,16 +33,16 @@ buildPythonPackage rec {
 
   dependencies = [
     aiohttp
-    yarl
     mashumaro
     orjson
+    yarl
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
+    aiointercept
     pytest-asyncio
     pytest-cov-stub
-    aioresponses
+    pytestCheckHook
     syrupy
   ];
 
