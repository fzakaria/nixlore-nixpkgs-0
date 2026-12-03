From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] python3Packages.aiowebostv: 1.1.1 -> 2.0.1
Date: Thu, 03 Dec 2026 01:24:41 +0000
Message-ID: <596878.patch.c1b7e666db58@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/c1b7e666db584d67eef3dc4de8b0ee97f697ca75
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/aiowebostv/compare/v1.1.1...v2.0.1

Changelog: https://github.com/home-assistant-libs/aiowebostv/releases/tag/v2.0.1
---
 .../python-modules/aiowebostv/default.nix      | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aiowebostv/default.nix b/pkgs/development/python-modules/aiowebostv/default.nix
index 96d897ba7608..37fe2f79210d 100644
--- a/pkgs/development/python-modules/aiowebostv/default.nix
+++ b/pkgs/development/python-modules/aiowebostv/default.nix
@@ -4,18 +4,21 @@
   fetchFromGitHub,
   setuptools,
   aiohttp,
+  wakeonlan,
+  pytest-asyncio,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "aiowebostv";
-  version = "1.1.1";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aiowebostv";
     tag = "v${version}";
-    hash = "sha256-BE1WYTpYkryMvwfvu9Ej63/zSTwKnHxfU2SqgcTN16c=";
+    hash = "sha256-Q4lGLFhfVvlALOh/BNVsLvQ9N0n97RsLp30pi7T55tE=";
   };
 
   postPatch = ''
@@ -25,10 +28,15 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = [ aiohttp ];
+  dependencies = [
+    aiohttp
+    wakeonlan
+  ];
 
-  # Module doesn't have tests
-  doCheck = false;
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "aiowebostv" ];
 
