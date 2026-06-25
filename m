From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.dpcontracts: enable tests
Date: Thu, 25 Jun 2026 12:34:45 +0000
Message-ID: <535264.patch.4204175122a0@nixpkgs.nixlore.dev>
In-Reply-To: <535264@nixpkgs.nixlore.dev>
References: <535264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535264/commits/4204175122a053e92d4d83549dddcf044015cb0b
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dpcontracts/default.nix     | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dpcontracts/default.nix b/pkgs/development/python-modules/dpcontracts/default.nix
index e11f41ebb77f..6844f28ebf13 100644
--- a/pkgs/development/python-modules/dpcontracts/default.nix
+++ b/pkgs/development/python-modules/dpcontracts/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  pytestCheckHook,
 }:
 
 buildPythonPackage {
@@ -19,12 +20,25 @@ buildPythonPackage {
     hash = "sha256-FygJPXo7lZ9tlfqY6KmPJ3PLIilMGLBr3013uj9hCEs=";
   };
 
+  # Replacements in README.rst are necessary to check it with doctest
+  postPatch = ''
+    substituteInPlace README.rst \
+      --replace-fail " PreconditionError" " dpcontracts.PreconditionError" \
+      --replace-fail " PostconditionError" " dpcontracts.PostconditionError" \
+      --replace-fail ">>> class Counter:" $'>>> from dpcontracts import preserve\n    >>> class Counter:'
+  '';
+
   build-system = [
     setuptools
   ];
 
-  # package does not have any tests
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [
+    "README.rst"
+  ];
 
   pythonImportsCheck = [ "dpcontracts" ];
 
