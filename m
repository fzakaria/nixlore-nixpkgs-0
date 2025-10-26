From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-stringmatching: use unversioned numpy
Date: Sun, 26 Oct 2025 03:07:24 +0000
Message-ID: <455705.patch.241a0d2826b8@nixpkgs.nixlore.dev>
In-Reply-To: <455705@nixpkgs.nixlore.dev>
References: <455705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455705/commits/241a0d2826b821027854b1bbf9a9b615d9f8363f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python packages' dependencies may only contain unversioned attributes.
---
 .../development/python-modules/py-stringmatching/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-stringmatching/default.nix b/pkgs/development/python-modules/py-stringmatching/default.nix
index 4ec1fe9cfad0..e1b4f98718d7 100644
--- a/pkgs/development/python-modules/py-stringmatching/default.nix
+++ b/pkgs/development/python-modules/py-stringmatching/default.nix
@@ -8,7 +8,7 @@
   setuptools,
 
   # dependencies
-  numpy_1,
+  numpy,
   six,
 
   # tests
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    numpy_1
+    numpy
     six
   ];
 
@@ -47,6 +47,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "py_stringmatching" ];
 
   meta = with lib; {
+    broken = lib.versionAtLeast numpy.version "2";
     description = "Python string matching library including string tokenizers and string similarity measures";
     homepage = "https://github.com/anhaidgroup/py_stringmatching";
     changelog = "https://github.com/anhaidgroup/py_stringmatching/blob/v${version}/CHANGES.txt";
