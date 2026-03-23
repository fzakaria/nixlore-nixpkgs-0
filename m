From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codechecker: update dependencies
Date: Mon, 23 Mar 2026 00:48:24 +0000
Message-ID: <502361.patch.4e2609324723@nixpkgs.nixlore.dev>
In-Reply-To: <502361@nixpkgs.nixlore.dev>
References: <502361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502361/commits/4e260932472324bcd241d7bbb3f8a3ca14839f0e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codechecker/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/co/codechecker/package.nix b/pkgs/by-name/co/codechecker/package.nix
index 0ef2581ad3ad..305e2aa8b8e4 100644
--- a/pkgs/by-name/co/codechecker/package.nix
+++ b/pkgs/by-name/co/codechecker/package.nix
@@ -62,12 +62,11 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-ftZACUf2lAHokcUXj45LRA7/3goOcIy521cGl6qhR98=";
   };
 
-  nativeBuildInputs = with python3Packages; [
+  build-system = with python3Packages; [
     setuptools
-    pythonRelaxDepsHook
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     distutils # required in python312 to call subcommands (see https://github.com/Ericsson/codechecker/issues/4350)
     lxml
     sqlalchemy
@@ -77,13 +76,9 @@ python3Packages.buildPythonApplication rec {
     multiprocess
     thrift
     gitpython
+    pyyaml
     types-pyyaml
     sarif-tools
-    pytest
-    pycodestyle
-    pylint
-    mkdocs
-    coverage
   ];
 
   pythonRelaxDeps = [
