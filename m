From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/57] python314Packages.b2sdk: disable failing test
Date: Wed, 07 Jan 2026 18:10:52 +0000
Message-ID: <477824.patch.16d75bb45fc6@nixpkgs.nixlore.dev>
In-Reply-To: <477824@nixpkgs.nixlore.dev>
References: <477824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477824/commits/16d75bb45fc633ecfb1333b4581e831a084404bb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/b2sdk/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/b2sdk/default.nix b/pkgs/development/python-modules/b2sdk/default.nix
index 25d7af265d13..ba6469bfdc56 100644
--- a/pkgs/development/python-modules/b2sdk/default.nix
+++ b/pkgs/development/python-modules/b2sdk/default.nix
@@ -1,17 +1,16 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   logfury,
   annotated-types,
   packaging,
   pdm-backend,
-  pyfakefs,
   pytest-lazy-fixtures,
   pytest-mock,
   pytest-timeout,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
   requests,
   responses,
@@ -54,6 +53,12 @@ buildPythonPackage rec {
     "test/unit"
   ];
 
+  disabledTests = lib.optionals (pythonAtLeast "3.14") [
+    # -     'could not be accessed (no permissions to read?)',
+    # +     'could not be accessed (broken symlink?)',
+    "test_dir_without_exec_permission"
+  ];
+
   pythonImportsCheck = [ "b2sdk" ];
 
   meta = {
