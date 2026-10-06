From: "chemonke" <chemonke@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.qiskit-aer: add maintainer, add tests, replace rec with finalAttrs
Date: Tue, 06 Oct 2026 23:23:46 +0000
Message-ID: <571099.patch.8abd35a8c44e@nixpkgs.nixlore.dev>
In-Reply-To: <571099@nixpkgs.nixlore.dev>
References: <571099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571099/commits/8abd35a8c44e2abcbe6f22f61f0364d58dc5cc1e
X-GitHub-Login: chemonke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qiskit-aer/default.nix     | 70 ++++++++++++++++---
 1 file changed, 60 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/qiskit-aer/default.nix b/pkgs/development/python-modules/qiskit-aer/default.nix
index 34985288ac20..f4691c9d6620 100644
--- a/pkgs/development/python-modules/qiskit-aer/default.nix
+++ b/pkgs/development/python-modules/qiskit-aer/default.nix
@@ -3,21 +3,36 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  blas,
+  fetchpatch,
+
+  # build
   cmake,
+  setuptools,
+  scikit-build,
+  pybind11,
   ninja,
+  blas,
   nlohmann_json,
   spdlog,
-  numpy,
-  pybind11,
-  scikit-build,
+
+  # runtime dependencies
   qiskit,
-  psutil,
+  numpy,
   scipy,
+  psutil,
   python-dateutil,
+
+  # test dependencies
+  stestrCheckHook,
+  ddt,
+  fixtures,
+  ipython,
+  sympy,
+  matplotlib,
+  seaborn,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "qiskit-aer";
   version = "0.17.2";
   pyproject = true;
@@ -25,7 +40,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Qiskit";
     repo = "qiskit-aer";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-aVmGoLMnDjV3iB9s4tvcL62zKvH/p70mqeGsxHzi3nc=";
   };
 
@@ -36,6 +51,22 @@ buildPythonPackage rec {
     sed -i -e '/conan/d' pyproject.toml
   '';
 
+  patches = [
+    # required for tests in qiskit
+    (fetchpatch {
+      name = "fix-json-conversion.patch";
+      url = "https://github.com/Qiskit/qiskit-aer/pull/2418.patch";
+      hash = "sha256-AGy+i6Rqj9WID8NxBxUR8SihqGfNtcBH1dLRFEoPGMI=";
+    })
+    # required for tests in qiskit-aer
+    (fetchpatch {
+      name = "fix-numpy-cross.patch";
+      url = "https://github.com/Qiskit/qiskit-aer/commit/fc8dcafd1afa59ed7a837f0b6d39a95399f9afd7.patch";
+      includes = [ "test/terra/states/test_aer_statevector.py" ];
+      hash = "sha256-Nnr7+Fy+4b2B2fPkAzHg/6ZwE/fNfY1ko5AkGqutZTk=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     ninja
@@ -44,6 +75,7 @@ buildPythonPackage rec {
   build-system = [
     pybind11
     scikit-build
+    setuptools
   ];
 
   dependencies = [
@@ -72,7 +104,25 @@ buildPythonPackage rec {
     "qiskit_aer.backends.controller_wrappers"
   ];
 
-  doCheck = false;
+  nativeCheckInputs = [
+    ddt
+    fixtures
+    stestrCheckHook
+    ipython
+    matplotlib
+    sympy
+    seaborn
+  ];
+
+  # required for test_fusion_parallelization test
+  env.OMP_NUM_THREADS = "2";
+
+  # optional test; qiskit_qasm3_import dependency is not in nixpkgs yet
+  disabledTestsRegex = [ "test_save_statevector_for_qasm3_circuit" ];
+
+  preCheck = ''
+    mv qiskit_aer qiskit_aer-source
+  '';
 
   meta = {
     description = "High performance simulators for Qiskit";
@@ -82,6 +132,6 @@ buildPythonPackage rec {
     downloadPage = "https://github.com/QISKit/qiskit-aer/releases";
     changelog = "https://qiskit.github.io/qiskit-aer/release_notes.html";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ chemonke ];
   };
-}
+})
