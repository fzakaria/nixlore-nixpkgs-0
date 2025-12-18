From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gpytorch: disable tests that hang forever on x86_64-darwin
Date: Thu, 18 Dec 2025 20:48:02 +0000
Message-ID: <472166.patch.b6777dccdf98@nixpkgs.nixlore.dev>
In-Reply-To: <472166@nixpkgs.nixlore.dev>
References: <472166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472166/commits/b6777dccdf98dbd704ff7cb5bf68f0186ac37148
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gpytorch/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/gpytorch/default.nix b/pkgs/development/python-modules/gpytorch/default.nix
index e6ac8ecadd65..0a880c23842a 100644
--- a/pkgs/development/python-modules/gpytorch/default.nix
+++ b/pkgs/development/python-modules/gpytorch/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -60,6 +61,14 @@ buildPythonPackage rec {
     "test_t_matmul_matrix"
   ];
 
+  disabledTestPaths = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
+    # Hang forever
+    "test/examples/test_spectral_mixture_gp_regression.py"
+    "test/kernels/test_spectral_mixture_kernel.py"
+    "test/utils/test_nearest_neighbors.py"
+    "test/variational/test_nearest_neighbor_variational_strategy.py"
+  ];
+
   meta = {
     description = "Highly efficient and modular implementation of Gaussian Processes, with GPU acceleration";
     homepage = "https://gpytorch.ai";
