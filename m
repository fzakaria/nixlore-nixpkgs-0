From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.manuel: enable tests
Date: Wed, 10 Jun 2026 19:27:10 +0000
Message-ID: <530486.patch.1ca26aacba7d@nixpkgs.nixlore.dev>
In-Reply-To: <530486@nixpkgs.nixlore.dev>
References: <530486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530486/commits/1ca26aacba7dab29b7419bb5ab29dc172dc972cb
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/manuel/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/manuel/default.nix b/pkgs/development/python-modules/manuel/default.nix
index ba30e924dc93..bb619cb9e6b5 100644
--- a/pkgs/development/python-modules/manuel/default.nix
+++ b/pkgs/development/python-modules/manuel/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  python,
   setuptools,
   zope-testing,
 }:
@@ -22,6 +23,13 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [ zope-testing ];
 
+  # https://github.com/benji-york/manuel/issues/34#issuecomment-2016443027
+  checkPhase = ''
+    ${python.interpreter} -m unittest -vv manuel.tests.test_suite
+  '';
+
+  pythonImportsCheck = [ "manuel" ];
+
   meta = {
     description = "Documentation builder";
     homepage = "https://pypi.org/project/manuel/";
