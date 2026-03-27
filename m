From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mutatormath: modernize
Date: Fri, 27 Mar 2026 22:00:20 +0000
Message-ID: <504235.patch.9a5310e26fc1@nixpkgs.nixlore.dev>
In-Reply-To: <504235@nixpkgs.nixlore.dev>
References: <504235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504235/commits/9a5310e26fc1d1b354f0186736bc3a67b5e88c01
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mutatormath/default.nix    | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/mutatormath/default.nix b/pkgs/development/python-modules/mutatormath/default.nix
index 3aa52ea26af1..521951e2f1f2 100644
--- a/pkgs/development/python-modules/mutatormath/default.nix
+++ b/pkgs/development/python-modules/mutatormath/default.nix
@@ -4,14 +4,14 @@
   fetchPypi,
   defcon,
   fontmath,
+  setuptools,
   unicodedata2,
-  fs,
 }:
 
 buildPythonPackage rec {
   pname = "mutatormath";
   version = "3.0.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "MutatorMath";
@@ -20,15 +20,21 @@ buildPythonPackage rec {
     extension = "zip";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     fontmath
     unicodedata2
     defcon
   ];
-  nativeCheckInputs = [
-    unicodedata2
-    fs
-  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    python Lib/mutatorMath/test/run.py
+
+    runHook postCheck
+  '';
 
   meta = {
     description = "Piecewise linear interpolation in multiple dimensions with multiple, arbitrarily placed, masters";
