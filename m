From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.parsnip: enable tests
Date: Wed, 10 Jun 2026 23:36:20 +0000
Message-ID: <530546.patch.dcd2c2674e34@nixpkgs.nixlore.dev>
In-Reply-To: <530546@nixpkgs.nixlore.dev>
References: <530546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530546/commits/dcd2c2674e3480503210c0ab28bac6634c4ea79e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/parsnip/default.nix        | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/development/python-modules/parsnip/default.nix b/pkgs/development/python-modules/parsnip/default.nix
index bcbebaa0e6e2..daaa23db5702 100644
--- a/pkgs/development/python-modules/parsnip/default.nix
+++ b/pkgs/development/python-modules/parsnip/default.nix
@@ -5,6 +5,12 @@
   setuptools,
   more-itertools,
   numpy,
+  ase,
+  gemmi,
+  pycifrw,
+  pytest-doctestplus,
+  pytestCheckHook,
+  sympy,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -30,10 +36,24 @@ buildPythonPackage (finalAttrs: {
     numpy
   ];
 
+  nativeCheckInputs = [
+    ase
+    gemmi
+    pycifrw
+    pytest-doctestplus
+    pytestCheckHook
+    sympy
+  ];
+
   pythonImportsCheck = [
     "parsnip"
   ];
 
+  disabledTestPaths = [
+    # Don't test docs
+    "doc/source/"
+  ];
+
   meta = {
     description = "Lightweight, performant library for parsing CIF files in Python";
     homepage = "https://github.com/glotzerlab/parsnip";
