From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/76] python3Packages.evohome-async: 1.1.3 -> 1.2.0
Date: Mon, 30 Mar 2026 05:26:43 +0000
Message-ID: <504899.patch.3564c8754462@nixpkgs.nixlore.dev>
In-Reply-To: <504899@nixpkgs.nixlore.dev>
References: <504899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504899/commits/3564c87544623a93b202ace4c824422b54438045
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zxdavb/evohome-async/compare/v1.1.3...v1.2.0

Changelog: https://github.com/zxdavb/evohome-async/releases/tag/v1.2.0
---
 .../development/python-modules/evohome-async/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/evohome-async/default.nix b/pkgs/development/python-modules/evohome-async/default.nix
index 8fcb74b42eee..2a00401bad30 100644
--- a/pkgs/development/python-modules/evohome-async/default.nix
+++ b/pkgs/development/python-modules/evohome-async/default.nix
@@ -9,10 +9,10 @@
   debugpy,
   fetchFromGitHub,
   hatchling,
+  keyring,
   pytest-asyncio,
   pytest-freezer,
   pytestCheckHook,
-  pythonOlder,
   pyyaml,
   syrupy,
   voluptuous,
@@ -20,16 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "evohome-async";
-  version = "1.1.3";
+  version = "1.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.12";
-
   src = fetchFromGitHub {
     owner = "zxdavb";
     repo = "evohome-async";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Xc5GWbKqgcIIHKBvcAIS8zL9rZeEDEkwHOhhUdnImbE=";
+    hash = "sha256-CbC5ms3YcNB6n5UmCHfHKTtyJau68m8QZ5UwRyiR9MM=";
   };
 
   build-system = [ hatchling ];
@@ -45,6 +43,7 @@ buildPythonPackage (finalAttrs: {
       aiofiles
       asyncclick
       debugpy
+      keyring
     ];
   };
 
