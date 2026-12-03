From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] python3Packages.aiowebdav2: 0.6.2 -> 1.0.3
Date: Thu, 03 Dec 2026 01:24:40 +0000
Message-ID: <596878.patch.302927cce478@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/302927cce478659e5910cdf039673dc961ca3b07
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jpbede/aiowebdav2/compare/v0.6.2...v1.0.3

Changelog: https://github.com/jpbede/aiowebdav2/releases/tag/v1.0.3
---
 .../python-modules/aiowebdav2/default.nix      | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/aiowebdav2/default.nix b/pkgs/development/python-modules/aiowebdav2/default.nix
index f9c9ba3dd8f9..98281b415439 100644
--- a/pkgs/development/python-modules/aiowebdav2/default.nix
+++ b/pkgs/development/python-modules/aiowebdav2/default.nix
@@ -1,7 +1,7 @@
 {
   aiofiles,
   aiohttp,
-  aioresponses,
+  aiointercept,
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
@@ -11,20 +11,19 @@
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
-  python-dateutil,
   yarl,
 }:
 
 buildPythonPackage rec {
   pname = "aiowebdav2";
-  version = "0.6.2";
+  version = "1.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jpbede";
     repo = "aiowebdav2";
     tag = "v${version}";
-    hash = "sha256-W3TdumweNyGz2qDFgSGu+ZPnEpLvWQQ216jER6e4k18=";
+    hash = "sha256-nhQmbONNgvpjnVpRDrgMldlscmn9f/lkB+rlaY/NPpY=";
   };
 
   nativeBuildInputs = [
@@ -34,21 +33,24 @@ buildPythonPackage rec {
   build-system = [ hatchling ];
 
   dependencies = [
-    aiofiles
     aiohttp
     lxml
-    python-dateutil
     yarl
   ];
 
+  optional-dependencies = {
+    filesystem = [ aiofiles ];
+  };
+
   pythonImportsCheck = [ "aiowebdav2" ];
 
   nativeCheckInputs = [
-    aioresponses
+    aiointercept
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
-  ];
+  ]
+  ++ lib.concatAttrValues optional-dependencies;
 
   disabledTests = [
     # TypeError: 'async for' requires an object...
