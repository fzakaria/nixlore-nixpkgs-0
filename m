From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] python3Packages.universal-silabs-flasher: 1.1.0 -> 1.3.0
Date: Fri, 06 Nov 2026 01:23:45 +0000
Message-ID: <583840.patch.ad800502a5c5@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/ad800502a5c5e07305a8504383f8df9db2049add
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NabuCasa/universal-silabs-flasher/compare/v1.1.0...v1.3.0

Changelog: https://github.com/NabuCasa/universal-silabs-flasher/releases/tag/v1.3.0
---
 .../universal-silabs-flasher/default.nix         | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/universal-silabs-flasher/default.nix b/pkgs/development/python-modules/universal-silabs-flasher/default.nix
index 3dfe5d65a46a..5700d76cbf3e 100644
--- a/pkgs/development/python-modules/universal-silabs-flasher/default.nix
+++ b/pkgs/development/python-modules/universal-silabs-flasher/default.nix
@@ -9,30 +9,31 @@
 
   # dependencies
   aiohttp,
+  aiospinel,
   bellows,
-  coloredlogs,
+  colorlog,
   crc,
   gpiod,
+  pygbl,
   tqdm,
   typing-extensions,
   zigpy,
 
   # tests
-  aioresponses,
   pytestCheckHook,
   pytest-asyncio,
 }:
 
 buildPythonPackage rec {
   pname = "universal-silabs-flasher";
-  version = "1.1.0";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NabuCasa";
     repo = "universal-silabs-flasher";
     tag = "v${version}";
-    hash = "sha256-niNjHhOwy+5mgs4UY9bIBykmZ+7TifbYnMuG1LAV7PA=";
+    hash = "sha256-xpeq9W88jp7RM+rzy8T3d/PpuGAeF5RPMgm6EwWc2wI=";
   };
 
   postPatch = ''
@@ -45,17 +46,18 @@ buildPythonPackage rec {
 
   dependencies = [
     aiohttp
+    aiospinel
     bellows
-    coloredlogs
+    colorlog
     crc
+    pygbl
     tqdm
     typing-extensions
     zigpy
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux) [ gpiod ];
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ gpiod ];
 
   nativeCheckInputs = [
-    aioresponses
     pytestCheckHook
     pytest-asyncio
   ];
