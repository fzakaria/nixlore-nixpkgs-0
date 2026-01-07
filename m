From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/57] python3Packages.pyinsteon: 1.6.3 -> 1.6.4
Date: Wed, 07 Jan 2026 18:10:15 +0000
Message-ID: <477824.patch.3af98eb0f911@nixpkgs.nixlore.dev>
In-Reply-To: <477824@nixpkgs.nixlore.dev>
References: <477824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477824/commits/3af98eb0f9110c9d597af87388cf25e68277c5e8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyinsteon/pyinsteon/compare/1.6.3...1.6.4

Changelog: https://github.com/pyinsteon/pyinsteon/releases/tag/1.6.4
---
 .../python-modules/pyinsteon/default.nix      | 21 ++++---------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/pyinsteon/default.nix b/pkgs/development/python-modules/pyinsteon/default.nix
index 38bab408d31e..1a585027c692 100644
--- a/pkgs/development/python-modules/pyinsteon/default.nix
+++ b/pkgs/development/python-modules/pyinsteon/default.nix
@@ -8,26 +8,23 @@
   fetchFromGitHub,
   pypubsub,
   pyserial,
-  pyserial-asyncio,
+  pyserial-asyncio-fast,
   pytestCheckHook,
   pythonAtLeast,
-  pythonOlder,
   setuptools,
   voluptuous,
 }:
 
 buildPythonPackage rec {
   pname = "pyinsteon";
-  version = "1.6.3";
+  version = "1.6.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "pyinsteon";
     repo = "pyinsteon";
     tag = version;
-    hash = "sha256-SyhPM3NS7iJX8jwTJ4YWZ72eYLn9JT6eESekPf5eCKI=";
+    hash = "sha256-iC0qeiTHtrdzQtJ3R01nJDCfdBKBg0jw1v49ZII24/4=";
   };
 
   build-system = [ setuptools ];
@@ -38,7 +35,7 @@ buildPythonPackage rec {
     async-timeout
     pypubsub
     pyserial
-    pyserial-asyncio
+    pyserial-asyncio-fast
     voluptuous
   ];
 
@@ -47,16 +44,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # RuntimeError: BUG: Dead Listener called, still subscribed!
-    "test_linking_with_i1_device"
-  ];
-
-  disabledTestPaths = lib.optionals (pythonAtLeast "3.12") [
-    # Tests are blocking or failing
-    "tests/test_handlers/"
-  ];
-
   pythonImportsCheck = [ "pyinsteon" ];
 
   meta = {
