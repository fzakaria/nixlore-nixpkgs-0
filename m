From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-markdown-builder: remove superfluous dependencies
Date: Wed, 18 Mar 2026 02:30:28 +0000
Message-ID: <500903.patch.016be4bbe4d5@nixpkgs.nixlore.dev>
In-Reply-To: <500903@nixpkgs.nixlore.dev>
References: <500903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500903/commits/016be4bbe4d56d4f404995abf36e90839fe92e29
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinx-markdown-builder/default.nix       | 36 +------------------
 1 file changed, 1 insertion(+), 35 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-markdown-builder/default.nix b/pkgs/development/python-modules/sphinx-markdown-builder/default.nix
index 2b5477295a76..10b206c89783 100644
--- a/pkgs/development/python-modules/sphinx-markdown-builder/default.nix
+++ b/pkgs/development/python-modules/sphinx-markdown-builder/default.nix
@@ -6,7 +6,6 @@
 
   # build system
   setuptools,
-  wheel,
 
   # deps
   docutils,
@@ -15,19 +14,7 @@
 
   # tests
   pytestCheckHook,
-
-  # optional deps
-  black,
-  bumpver,
-  coveralls,
-  flake8,
-  isort,
-  pip-tools,
-  pylint,
-  pytest,
-  pytest-cov,
   sphinxcontrib-httpdomain,
-  sphinxcontrib-plantuml,
 }:
 
 buildPythonPackage rec {
@@ -44,7 +31,6 @@ buildPythonPackage rec {
 
   build-system = [
     setuptools
-    wheel
   ];
 
   dependencies = [
@@ -53,35 +39,15 @@ buildPythonPackage rec {
     tabulate
   ];
 
-  optional-dependencies = {
-    dev = [
-      black
-      bumpver
-      coveralls
-      flake8
-      isort
-      pip-tools
-      pylint
-      pytest
-      pytest-cov
-      sphinx
-      sphinxcontrib-httpdomain
-      sphinxcontrib-plantuml
-    ];
-  };
-
   pythonImportsCheck = [
     "sphinx_markdown_builder"
   ];
 
   nativeCheckInputs = [
     pytestCheckHook
+    sphinxcontrib-httpdomain
   ];
 
-  # NOTE: not sure why, but a `Missing dependencies: wheel` error happens when
-  # `black` is included here, with python3.13
-  checkInputs = lib.remove black optional-dependencies.dev;
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
