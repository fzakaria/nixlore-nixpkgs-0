From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.osqp: 0.6.7.post3 -> 1.0.4
Date: Mon, 22 Sep 2025 19:30:37 +0000
Message-ID: <445310.patch.e84a0ad49c59@nixpkgs.nixlore.dev>
In-Reply-To: <445310@nixpkgs.nixlore.dev>
References: <445310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445310/commits/e84a0ad49c592639bfad263527aee505988ba32c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/osqp/default.nix           | 112 +++++++++++-------
 .../python-modules/osqp/dont-fetch-osqp.patch |  14 +++
 .../osqp/dont-fetch-qdldl.patch               |  14 +++
 .../scikit-survival/default.nix               |   3 +
 4 files changed, 100 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/development/python-modules/osqp/dont-fetch-osqp.patch
 create mode 100644 pkgs/development/python-modules/osqp/dont-fetch-qdldl.patch

diff --git a/pkgs/development/python-modules/osqp/default.nix b/pkgs/development/python-modules/osqp/default.nix
index 84d7e34a3c0f..e2bcaa300c67 100644
--- a/pkgs/development/python-modules/osqp/default.nix
+++ b/pkgs/development/python-modules/osqp/default.nix
@@ -1,76 +1,102 @@
 {
   lib,
   buildPythonPackage,
+  fetchFromGitHub,
+  replaceVars,
+  applyPatches,
+
+  # build-system
   cmake,
-  cvxopt,
-  fetchPypi,
-  future,
+  ninja,
+  scikit-build-core,
+  pybind11,
+  setuptools-scm,
+
+  # dependencies
+  jinja2,
+  joblib,
   numpy,
-  oldest-supported-numpy,
-  pytestCheckHook,
-  pythonOlder,
-  qdldl,
   scipy,
-  setuptools-scm,
+
+  # tests
+  cvxopt,
+  pytestCheckHook,
+  torch,
 }:
 
+let
+  qdldl_src = fetchFromGitHub {
+    owner = "osqp";
+    repo = "qdldl";
+    tag = "v0.1.8";
+    hash = "sha256-qCeOs4UjZLuqlbiLgp6BMxvw4niduCPDOOqFt05zi2E=";
+  };
+
+  osqp_src = applyPatches {
+    src = fetchFromGitHub {
+      owner = "osqp";
+      repo = "osqp";
+      tag = "v1.0.0";
+      hash = "sha256-BOAytzJzHcggncQzeDrXwJOq8B3doWERJ6CKIVg1yJY=";
+    };
+    patches = [
+      (replaceVars ./dont-fetch-qdldl.patch {
+        inherit qdldl_src;
+      })
+    ];
+  };
+in
+
 buildPythonPackage rec {
   pname = "osqp";
-  version = "0.6.7.post3";
+  version = "1.0.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-sMXgpyHyHJckCXpP1QEIME0pZGjRJOFvNKxnBG9wIOE=";
+  src = fetchFromGitHub {
+    owner = "osqp";
+    repo = "osqp-python";
+    tag = "v${version}";
+    hash = "sha256-i39tphtGO//MS5sqwn6qx5ORR/A8moi0O8ltGGmkv2w=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "numpy >= 2.0.0" numpy
-  '';
-
-  dontUseCmakeConfigure = true;
+  patches = [
+    (replaceVars ./dont-fetch-osqp.patch {
+      inherit osqp_src;
+    })
+  ];
 
-  nativeBuildInputs = [
+  build-system = [
     cmake
-    numpy
-    oldest-supported-numpy
+    ninja
+    pybind11
+    scikit-build-core
     setuptools-scm
   ];
+  dontUseCmakeConfigure = true;
 
-  pythonRelaxDeps = [
-    "scipy"
-  ];
-
-  propagatedBuildInputs = [
+  dependencies = [
+    jinja2
+    joblib
     numpy
-    qdldl
     scipy
   ];
 
   nativeCheckInputs = [
     cvxopt
     pytestCheckHook
+    torch
   ];
 
   pythonImportsCheck = [ "osqp" ];
 
-  disabledTests = [
-    # Need an unfree license package - mkl
-    "test_issue14"
-  ]
-  # disable tests failing after scipy 1.12 update
-  # https://github.com/osqp/osqp-python/issues/121
-  # re-enable once unit tests fixed
-  ++ [
-    "feasibility_tests"
-    "polish_tests"
-    "update_matrices_tests"
+  disabledTestPaths = [
+    # CalledProcessError
+    # Try to invoke `python setup.py build_ext --inplace`
+    "src/osqp/tests/codegen_matrices_test.py"
+    "src/osqp/tests/codegen_vectors_test.py"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Operator Splitting QP Solver";
     longDescription = ''
       Numerical optimization package for solving problems in the form
@@ -81,7 +107,7 @@ buildPythonPackage rec {
     '';
     homepage = "https://osqp.org/";
     downloadPage = "https://github.com/oxfordcontrol/osqp-python/releases";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ drewrisinger ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ drewrisinger ];
   };
 }
diff --git a/pkgs/development/python-modules/osqp/dont-fetch-osqp.patch b/pkgs/development/python-modules/osqp/dont-fetch-osqp.patch
new file mode 100644
index 000000000000..07ba18f37185
--- /dev/null
+++ b/pkgs/development/python-modules/osqp/dont-fetch-osqp.patch
@@ -0,0 +1,14 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 3334931..64220c4 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -27,8 +27,7 @@ message(STATUS "Fetching/configuring OSQP")
+ list(APPEND CMAKE_MESSAGE_INDENT "  ")
+ FetchContent_Declare(
+   osqp
+-  GIT_REPOSITORY https://github.com/osqp/osqp.git
+-  GIT_TAG v1.0.0
++  URL @osqp_src@
+ )
+ list(POP_BACK CMAKE_MESSAGE_INDENT)
+ FetchContent_MakeAvailable(osqp)
diff --git a/pkgs/development/python-modules/osqp/dont-fetch-qdldl.patch b/pkgs/development/python-modules/osqp/dont-fetch-qdldl.patch
new file mode 100644
index 000000000000..5c4e363f4e94
--- /dev/null
+++ b/pkgs/development/python-modules/osqp/dont-fetch-qdldl.patch
@@ -0,0 +1,14 @@
+diff --git a/algebra/_common/lin_sys/qdldl/qdldl.cmake b/algebra/_common/lin_sys/qdldl/qdldl.cmake
+index ac777bd0..3e419097 100644
+--- a/algebra/_common/lin_sys/qdldl/qdldl.cmake
++++ b/algebra/_common/lin_sys/qdldl/qdldl.cmake
+@@ -5,8 +5,7 @@ list(APPEND CMAKE_MESSAGE_INDENT "  ")
+ 
+ FetchContent_Declare(
+   qdldl
+-  GIT_REPOSITORY https://github.com/osqp/qdldl.git
+-  GIT_TAG v0.1.8
++  URL @qdldl_src@
+   )
+ 
+ # Make QDLDL use the same types as OSQP
diff --git a/pkgs/development/python-modules/scikit-survival/default.nix b/pkgs/development/python-modules/scikit-survival/default.nix
index 9075dafe84aa..f1f6400bb390 100644
--- a/pkgs/development/python-modules/scikit-survival/default.nix
+++ b/pkgs/development/python-modules/scikit-survival/default.nix
@@ -51,6 +51,9 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
+  pythonRelaxDeps = [
+    "osqp"
+  ];
   dependencies = [
     ecos
     joblib
