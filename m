From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] python3Packages.aiohpprinter: 3.1.0 -> 3.7.1
Date: Thu, 03 Dec 2026 01:24:31 +0000
Message-ID: <596878.patch.10dc7c25f153@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/10dc7c25f153e257b081d825885e71b8f3a40f91
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/chemelli74/aiohpprinter/compare/v3.1.0...v3.7.1

Changelog: https://github.com/chemelli74/aiohpprinter/releases/tag/v3.7.1
---
 .../python-modules/aiohpprinter/default.nix            | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiohpprinter/default.nix b/pkgs/development/python-modules/aiohpprinter/default.nix
index eea008c536fa..74ce9a838993 100644
--- a/pkgs/development/python-modules/aiohpprinter/default.nix
+++ b/pkgs/development/python-modules/aiohpprinter/default.nix
@@ -5,16 +5,17 @@
   buildPythonPackage,
   defusedxml,
   fetchFromGitHub,
+  orjson,
   pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
   setuptools,
-  wheel,
+  yarl,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohpprinter";
-  version = "3.1.0";
+  version = "3.7.1";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -23,7 +24,7 @@ buildPythonPackage (finalAttrs: {
     owner = "chemelli74";
     repo = "aiohpprinter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A1bO9XlZ853QEOX9xP16CE/QYeb7kj+gtkPxm20psaM=";
+    hash = "sha256-w3OHqXU3qT8qfOgTj9QNrnHAIJ7r20XmCYAm2sGuPk0=";
   };
 
   postPatch = ''
@@ -33,12 +34,13 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [
     setuptools
-    wheel
   ];
 
   dependencies = [
     aiohttp
     defusedxml
+    orjson
+    yarl
   ];
 
   nativeCheckInputs = [
