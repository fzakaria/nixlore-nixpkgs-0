From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.astroid: re-enable some tests
Date: Sun, 26 Apr 2026 18:43:00 +0000
Message-ID: <513760.patch.cbc1a1b2422b@nixpkgs.nixlore.dev>
In-Reply-To: <513760@nixpkgs.nixlore.dev>
References: <513760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513760/commits/cbc1a1b2422bcfa381444053cbe90dba7ead7bb3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/astroid/default.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/development/python-modules/astroid/default.nix b/pkgs/development/python-modules/astroid/default.nix
index 23957f31892e..62f7eaeb5db7 100644
--- a/pkgs/development/python-modules/astroid/default.nix
+++ b/pkgs/development/python-modules/astroid/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  pip,
   pylint,
   pytestCheckHook,
 }:
@@ -23,20 +22,9 @@ buildPythonPackage (finalAttrs: {
   build-system = [ setuptools ];
 
   nativeCheckInputs = [
-    pip
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html.
-    "test_identify_old_namespace_package_protocol"
-  ];
-
-  disabledTestPaths = [
-    # requires mypy
-    "tests/test_raw_building.py"
-  ];
-
   passthru.tests = {
     inherit pylint;
   };
