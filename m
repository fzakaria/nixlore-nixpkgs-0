From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.vcrpy: 8.3.0 -> 9.4.2
Date: Mon, 02 Nov 2026 18:07:23 +0000
Message-ID: <582337.patch.24dc4829de39@nixpkgs.nixlore.dev>
In-Reply-To: <582337@nixpkgs.nixlore.dev>
References: <582337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582337/commits/24dc4829de39dd22174f6594fca2d6336d61e26e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kevin1024/vcrpy/compare/v8.3.0...v9.4.2

Changelog: https://github.com/kevin1024/vcrpy/blob/v9.4.2/docs/changelog.rst
---
 pkgs/development/python-modules/vcrpy/default.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/vcrpy/default.nix b/pkgs/development/python-modules/vcrpy/default.nix
index 9d80b8fc1620..1982f1028aa0 100644
--- a/pkgs/development/python-modules/vcrpy/default.nix
+++ b/pkgs/development/python-modules/vcrpy/default.nix
@@ -7,47 +7,40 @@
   pytest-httpbin,
   pytestCheckHook,
   pyyaml,
-  six,
   urllib3,
-  yarl,
   wrapt,
 }:
 
 buildPythonPackage rec {
   pname = "vcrpy";
-  version = "8.3.0";
+  version = "9.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kevin1024";
     repo = "vcrpy";
     tag = "v${version}";
-    hash = "sha256-WQLWUr1EgOibdAVVASxMzeFi1YikYAjjye/NtCEJ6Kk=";
+    hash = "sha256-Ya9hUxzfjIf7wtRey63SiCbdtiL8Msb7/o9B+1hFZ94=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     pyyaml
-    six
-    urllib3
     wrapt
-    yarl
   ];
 
   nativeCheckInputs = [
     pytest-asyncio
     pytest-httpbin
     pytestCheckHook
+    urllib3
   ];
 
   disabledTestPaths = [ "tests/integration" ];
 
   disabledTests = [
     "TestVCRConnection"
-    # https://github.com/kevin1024/vcrpy/issues/645
-    "test_get_vcr_with_matcher"
-    "test_testcase_playback"
   ];
 
   pythonImportsCheck = [ "vcr" ];
@@ -55,7 +48,7 @@ buildPythonPackage rec {
   meta = {
     description = "Automatically mock your HTTP interactions to simplify and speed up testing";
     homepage = "https://github.com/kevin1024/vcrpy";
-    changelog = "https://github.com/kevin1024/vcrpy/releases/tag/${src.tag}";
+    changelog = "https://github.com/kevin1024/vcrpy/blob/${src.tag}/docs/changelog.rst";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
