From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.gpytorch: 1.15.1 -> 1.15.2
Date: Wed, 15 Apr 2026 20:58:39 +0000
Message-ID: <510416.patch.c4082242072e@nixpkgs.nixlore.dev>
In-Reply-To: <510416@nixpkgs.nixlore.dev>
References: <510416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510416/commits/c4082242072ef6b171ae8fe1de4de065aa5d5008
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cornellius-gp/gpytorch/compare/v1.15.1...v1.15.2

Changelog: https://github.com/cornellius-gp/gpytorch/releases/tag/v1.15.2
---
 .../python-modules/gpytorch/default.nix       | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/gpytorch/default.nix b/pkgs/development/python-modules/gpytorch/default.nix
index 41df6ade307c..a6cacfc63e87 100644
--- a/pkgs/development/python-modules/gpytorch/default.nix
+++ b/pkgs/development/python-modules/gpytorch/default.nix
@@ -9,7 +9,6 @@
   setuptools-scm,
 
   # dependencies
-  jaxtyping,
   linear-operator,
   mpmath,
   scikit-learn,
@@ -22,31 +21,22 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gpytorch";
-  version = "1.15.1";
+  version = "1.15.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cornellius-gp";
     repo = "gpytorch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ftiAY02K0EwVQZufk8xR+/21A+2ONWchuWPF3a5lRW0=";
+    hash = "sha256-1CavS+qrV8YqnsT87GjmJV2LOtvExFYQE5YpYZEw9ts=";
   };
 
-  # AttributeError: module 'numpy' has no attribute 'trapz'
-  postPatch = ''
-    substituteInPlace gpytorch/kernels/spectral_mixture_kernel.py \
-      --replace-fail \
-        "np.trapz(emp_spect, freq)" \
-        "np.trapezoid(emp_spect, freq)"
-  '';
-
   build-system = [
     setuptools
     setuptools-scm
   ];
 
   dependencies = [
-    jaxtyping
     linear-operator
     mpmath
     scikit-learn
@@ -67,6 +57,11 @@ buildPythonPackage (finalAttrs: {
     "test_optimization_optimal_error"
     # https://github.com/cornellius-gp/gpytorch/issues/2396
     "test_t_matmul_matrix"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # RuntimeError: Failed to initialize cpuinfo!
+    "test_dtype_value_context"
+    "test_half"
   ];
 
   disabledTestPaths = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
