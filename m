From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.cle: 10.0.7 -> 10.0.8
Date: Thu, 03 Dec 2026 17:47:20 +0000
Message-ID: <597140.patch.7dfe14fb8815@nixpkgs.nixlore.dev>
In-Reply-To: <597140@nixpkgs.nixlore.dev>
References: <597140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597140/commits/7dfe14fb8815080e4fb4e85b83af6c73ddfdc47c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cle/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/cle/default.nix b/pkgs/development/python-modules/cle/default.nix
index f8ef6302daeb..3225292d41d2 100644
--- a/pkgs/development/python-modules/cle/default.nix
+++ b/pkgs/development/python-modules/cle/default.nix
@@ -12,7 +12,6 @@
   pyvex,
   pyxbe,
   pyxdia,
-  pythonOlder,
   setuptools,
   sortedcontainers,
   uefi-firmware,
@@ -23,16 +22,14 @@ buildPythonPackage (finalAttrs: {
   pname = "cle";
   # Keep angr-management, angr, archinfo, cle, and pyvex in sync.
   # nixpkgs-update: no auto update
-  version = "10.0.7";
+  version = "10.0.8";
   pyproject = true;
 
-  disabled = pythonOlder "3.12";
-
   src = fetchFromGitHub {
     owner = "angr";
     repo = "cle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c8c4cYf8faVbZAWWMTZp3fGxkS6CJeA/VgiSCssKBSY=";
+    hash = "sha256-hVBaTS2IeHJRv8f14i2jWCFCG+7x218gbOXiZZ4aQdA=";
   };
 
   pythonRelaxDeps = [ "arpy" ];
@@ -83,6 +80,7 @@ buildPythonPackage (finalAttrs: {
     # Missing file
     "test_relocatable_object_empty"
     "test_arm"
+    "test_line_program_file"
   ];
 
   pythonImportsCheck = [ "cle" ];
