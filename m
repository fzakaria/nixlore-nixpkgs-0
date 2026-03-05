From: "miruku" <miruku@miruku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3Packages.claripy: 9.2.193 -> 9.2.204
Date: Thu, 05 Mar 2026 12:05:51 +0000
Message-ID: <496866.patch.1ca94cddc9bc@nixpkgs.nixlore.dev>
In-Reply-To: <496866@nixpkgs.nixlore.dev>
References: <496866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496866/commits/1ca94cddc9bc9afc0fd34d4d118365c347a95b39
X-GitHub-Login: misaka18931
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../claripy/Z3_fpa_get_numeral_sign.patch     | 40 ++++++++++++++++
 .../python-modules/claripy/default.nix        | 48 +++++++++++++++----
 2 files changed, 80 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/python-modules/claripy/Z3_fpa_get_numeral_sign.patch

diff --git a/pkgs/development/python-modules/claripy/Z3_fpa_get_numeral_sign.patch b/pkgs/development/python-modules/claripy/Z3_fpa_get_numeral_sign.patch
new file mode 100644
index 000000000000..e762fa449aac
--- /dev/null
+++ b/pkgs/development/python-modules/claripy/Z3_fpa_get_numeral_sign.patch
@@ -0,0 +1,40 @@
+From 4f77533f73bcb1e58413e1a0710489e151dd8a82 Mon Sep 17 00:00:00 2001
+From: miruku <miruku@miruku.moe>
+Date: Thu, 5 Mar 2026 17:53:50 +0800
+Subject: [PATCH] fix: api change in Z3_fpa_get_numeral_sign
+
+---
+ claripy/backends/backend_z3.py | 8 ++++----
+ 1 file changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/claripy/backends/backend_z3.py b/claripy/backends/backend_z3.py
+index 5d71b45..93b225a 100644
+--- a/claripy/backends/backend_z3.py
++++ b/claripy/backends/backend_z3.py
+@@ -702,9 +702,9 @@ class BackendZ3(Backend):
+             # TODO: do better than this
+             fp_mantissa = float(z3.Z3_fpa_get_numeral_significand_string(ctx, ast))
+             fp_exp = int(z3.Z3_fpa_get_numeral_exponent_string(ctx, ast, False))
+-            fp_sign_c = ctypes.c_int()  # pylint: disable=no-value-for-parameter
++            fp_sign_c = ctypes.c_bool()  # pylint: disable=no-value-for-parameter
+             z3.Z3_fpa_get_numeral_sign(ctx, ast, ctypes.byref(fp_sign_c))
+-            fp_sign = -1 if fp_sign_c.value != 0 else 1
++            fp_sign = -1 if fp_sign_c.value else 1
+             return fp_sign * fp_mantissa * (2**fp_exp)
+         if op_name == "MinusZero":
+             return -0.0
+@@ -731,9 +731,9 @@ class BackendZ3(Backend):
+             # TODO: do better than this
+             fp_mantissa = int(z3.Z3_fpa_get_numeral_significand_string(ctx, ast))
+             fp_exp = int(z3.Z3_fpa_get_numeral_exponent_string(ctx, ast, True))
+-            fp_sign_c = ctypes.c_int()  # pylint: disable=no-value-for-parameter
++            fp_sign_c = ctypes.c_bool()  # pylint: disable=no-value-for-parameter
+             z3.Z3_fpa_get_numeral_sign(ctx, ast, ctypes.byref(fp_sign_c))
+-            fp_sign = 1 if fp_sign_c.value != 0 else 0
++            fp_sign = 1 if fp_sign_c.value else 0
+         elif op_name == "MinusZero":
+             fp_sign = 1
+             fp_exp = 0
+-- 
+2.52.0
+
diff --git a/pkgs/development/python-modules/claripy/default.nix b/pkgs/development/python-modules/claripy/default.nix
index e48bc9bfa047..5aefdcb34862 100644
--- a/pkgs/development/python-modules/claripy/default.nix
+++ b/pkgs/development/python-modules/claripy/default.nix
@@ -2,44 +2,73 @@
   lib,
   buildPythonPackage,
   cachetools,
-  decorator,
   fetchFromGitHub,
-  pysmt,
   pytestCheckHook,
+  pytest-xdist,
   setuptools,
+  wheel,
   typing-extensions,
   z3-solver,
+  # docs
+  sphinxHook,
+  furo,
+  myst-parser,
+  sphinx-autodoc-typehints,
 }:
 
 buildPythonPackage rec {
   pname = "claripy";
-  version = "9.2.193";
+  version = "9.2.204";
   pyproject = true;
 
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
+
   src = fetchFromGitHub {
     owner = "angr";
     repo = "claripy";
     tag = "v${version}";
-    hash = "sha256-nZ7ORbhi0R79pcHpkx/lRVdfUsoutCqU+zHX8AICTUE=";
+    hash = "sha256-Si//mgOHVsNFE/KeqxhmJ2+Nwn9mk9rAztnavBhVe6U=";
   };
 
+  patches = [
+    ./Z3_fpa_get_numeral_sign.patch
+  ];
+
   # z3 does not provide a dist-info, so python-runtime-deps-check will fail
   pythonRemoveDeps = [ "z3-solver" ];
 
   build-system = [
     setuptools
+    wheel
   ];
 
   dependencies = [
     cachetools
-    decorator
-    pysmt
     typing-extensions
     z3-solver
   ]
   ++ z3-solver.requiredPythonModules;
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeBuildInputs = [
+    sphinxHook
+    furo
+    myst-parser
+    sphinx-autodoc-typehints
+  ];
+
+  sphinxBuilders = [
+    "html"
+    "man"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-xdist
+  ];
 
   pythonImportsCheck = [ "claripy" ];
 
@@ -47,6 +76,9 @@ buildPythonPackage rec {
     description = "Python abstraction layer for constraint solvers";
     homepage = "https://github.com/angr/claripy";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ fab ];
+    maintainers = with lib.maintainers; [
+      fab
+      misaka18931
+    ];
   };
 }
