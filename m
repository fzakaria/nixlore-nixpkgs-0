From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] Revert "python3Packages.aioasuswrt: 1.5.4 -> 2.0.8"
Date: Thu, 05 Mar 2026 06:58:55 +0000
Message-ID: <496802.patch.6ef392819b94@nixpkgs.nixlore.dev>
In-Reply-To: <496802@nixpkgs.nixlore.dev>
References: <496802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496802/commits/6ef392819b949101f011178bf58908c88491b943
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit cf0d016be5ed4eb97d140d07be45ff2bb42c5bd3 because it
broke home-assistant.tests.components.asuswrt.
---
 pkgs/development/python-modules/aioasuswrt/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/aioasuswrt/default.nix b/pkgs/development/python-modules/aioasuswrt/default.nix
index 5abdb5cff282..c34905445ac0 100644
--- a/pkgs/development/python-modules/aioasuswrt/default.nix
+++ b/pkgs/development/python-modules/aioasuswrt/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   asyncssh,
-  bcrypt,
   buildPythonPackage,
   fetchFromGitHub,
   pytest-cov-stub,
@@ -13,22 +12,19 @@
 
 buildPythonPackage rec {
   pname = "aioasuswrt";
-  version = "2.0.8";
+  version = "1.5.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kennedyshead";
     repo = "aioasuswrt";
     tag = "V${version}";
-    hash = "sha256-ax2XvZjZ1P8p80JW2WZAy2pdBKgwxuEaf6Erdna8E1s=";
+    hash = "sha256-tsvtOe3EX/Z7g6Z0MM2npYOTEJoKV9wUbhkhcROILxE=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [
-    asyncssh
-    bcrypt
-  ];
+  dependencies = [ asyncssh ];
 
   nativeCheckInputs = [
     pytest-asyncio
