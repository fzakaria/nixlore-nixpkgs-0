From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-constraint: use pyproject, unbreak
Date: Thu, 04 Sep 2025 00:32:49 +0000
Message-ID: <440021.patch.2a5ae6bf6e8b@nixpkgs.nixlore.dev>
In-Reply-To: <440021@nixpkgs.nixlore.dev>
References: <440021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440021/commits/2a5ae6bf6e8b9baa020ba6902b92cd68f4f893a2
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/305653184
---
 .../python-constraint/default.nix             | 25 +++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-constraint/default.nix b/pkgs/development/python-modules/python-constraint/default.nix
index 2ac55f35c9f1..1c402663a675 100644
--- a/pkgs/development/python-modules/python-constraint/default.nix
+++ b/pkgs/development/python-modules/python-constraint/default.nix
@@ -2,14 +2,20 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
+  poetry-core,
+  cython,
   # Check inputs
   pytestCheckHook,
+  pytest-cov-stub,
+  tomli,
+  pep440,
 }:
 
 buildPythonPackage rec {
   pname = "python-constraint";
   version = "2.4.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-constraint";
@@ -18,7 +24,22 @@ buildPythonPackage rec {
     sha256 = "sha256-Vi+dD/QmHfUrL0l5yTb7B1ILuXj3HYfT0QINdyfoqFo=";
   };
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  build-system = [
+    setuptools
+    poetry-core
+    cython
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    tomli
+    pep440
+  ];
+
+  disabledTestPaths = [
+    "tests/test_util_benchmark.py"
+  ];
 
   meta = with lib; {
     description = "Constraint Solving Problem resolver for Python";
