From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/76] python3Packages.universal-silabs-flasher: 0.1.3 -> 1.0.3
Date: Mon, 30 Mar 2026 05:26:54 +0000
Message-ID: <504899.patch.9e548e98638a@nixpkgs.nixlore.dev>
In-Reply-To: <504899@nixpkgs.nixlore.dev>
References: <504899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504899/commits/9e548e98638a6a072a16b39757eef2a46f27e0f7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NabuCasa/universal-silabs-flasher/compare/v0.1.3...v1.0.3

Changelog: https://github.com/NabuCasa/universal-silabs-flasher/releases/tag/v1.0.3
---
 .../universal-silabs-flasher/default.nix             | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/universal-silabs-flasher/default.nix b/pkgs/development/python-modules/universal-silabs-flasher/default.nix
index 9b2a23664e2b..6b8275cec207 100644
--- a/pkgs/development/python-modules/universal-silabs-flasher/default.nix
+++ b/pkgs/development/python-modules/universal-silabs-flasher/default.nix
@@ -14,26 +14,26 @@
   crc,
   gpiod,
   pyserial-asyncio-fast,
+  tqdm,
   typing-extensions,
   zigpy,
 
   # tests
+  aioresponses,
   pytestCheckHook,
   pytest-asyncio,
-  pytest-mock,
-  pytest-timeout,
 }:
 
 buildPythonPackage rec {
   pname = "universal-silabs-flasher";
-  version = "0.1.3";
+  version = "1.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NabuCasa";
     repo = "universal-silabs-flasher";
     tag = "v${version}";
-    hash = "sha256-VBMxm953xp0qt4MIfOSjFNQu2jOh52uQ9Zz94NWy3dY=";
+    hash = "sha256-6rdWi+un85YWSann2zHFFnWvAZF6V8wXBP1VunaiZMo=";
   };
 
   postPatch = ''
@@ -50,16 +50,16 @@ buildPythonPackage rec {
     coloredlogs
     crc
     pyserial-asyncio-fast
+    tqdm
     typing-extensions
     zigpy
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux) [ gpiod ];
 
   nativeCheckInputs = [
+    aioresponses
     pytestCheckHook
     pytest-asyncio
-    pytest-mock
-    pytest-timeout
   ];
 
   disabledTests = [
