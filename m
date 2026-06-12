From: "harvidsen" <hakon.arvidsen@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bumpver: 2021.1110 -> 2026.1143
Date: Fri, 12 Jun 2026 06:14:57 +0000
Message-ID: <530935.patch.5701362722ab@nixpkgs.nixlore.dev>
In-Reply-To: <530935@nixpkgs.nixlore.dev>
References: <530935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530935/commits/5701362722abca4ef07a2592c3661c4c1e14e147
X-GitHub-Login: harvidsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove now unnecessary deps.
Previous failing test now works.
Fix shebangs in hooks. These are required for some tests.
---
 pkgs/by-name/bu/bumpver/package.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/bu/bumpver/package.nix b/pkgs/by-name/bu/bumpver/package.nix
index 2c503ecce5a0..045173383159 100644
--- a/pkgs/by-name/bu/bumpver/package.nix
+++ b/pkgs/by-name/bu/bumpver/package.nix
@@ -8,12 +8,12 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "bumpver";
-  version = "2021.1110";
+  version = "2026.1132";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    sha256 = "b6a0ddb78db7e00ae7ffe895bf8ef97f91e6310dfc1c4721896bdfd044b1cb03";
+    sha256 = "sha256-gLIjwj/Km8ndVpt6RGgJSdNL7iOnOIYNmps28avjsOA=";
   };
 
   prePatch = ''
@@ -21,6 +21,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       --replace-fail "if any(arg.startswith(\"bdist\") for arg in sys.argv):" ""\
       --replace-fail "import lib3to6" ""\
       --replace-fail "package_dir = lib3to6.fix(package_dir)" ""
+
+    patchShebangs test/fixtures/hooks
   '';
 
   build-system = with python3.pkgs; [
@@ -28,12 +30,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   dependencies = with python3.pkgs; [
-    pathlib2
     click
     toml
     lexid
     colorama
-    setuptools
   ];
 
   nativeCheckInputs = [
@@ -42,11 +42,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     mercurial
   ];
 
-  disabledTests = [
-    # fails due to more aggressive setuptools version specifier validation
-    "test_parse_default_pattern"
-  ];
-
   meta = {
     description = "Bump version numbers in project files";
     homepage = "https://pypi.org/project/bumpver/";
