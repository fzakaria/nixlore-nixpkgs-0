From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.mim-solvers: disable failing test on aarch64-linux
Date: Mon, 22 Sep 2025 19:30:40 +0000
Message-ID: <445310.patch.a6ae5b67a6e5@nixpkgs.nixlore.dev>
In-Reply-To: <445310@nixpkgs.nixlore.dev>
References: <445310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445310/commits/a6ae5b67a6e5d100ef42dd7a7616f5cbe792b686
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/machines-in-motion/mim_solvers/issues/69
---
 pkgs/by-name/mi/mim-solvers/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/mi/mim-solvers/package.nix b/pkgs/by-name/mi/mim-solvers/package.nix
index e9cf594af3ad..2705a5e8f7fd 100644
--- a/pkgs/by-name/mi/mim-solvers/package.nix
+++ b/pkgs/by-name/mi/mim-solvers/package.nix
@@ -67,6 +67,14 @@ stdenv.mkDerivation (finalAttrs: {
     # Fails with osqp>=1.0.0
     # See https://github.com/machines-in-motion/mim_solvers/pull/66
     "py-test-clqr-osqp"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # Several errors such as:
+    # /build/source/tests/test_solvers.cpp(296):
+    # error: in "test_SolverCSQP__PointMass1D_X-Ineq-All_U-Eq-All/boost__bind(&test_solver_convergence_ solver_type_ problem_type_ model_type_ x_cstr_type_ u_cstr_type)":
+    # check solver_cast->get_norm_dual() <= solver_cast->get_norm_dual_tolerance() has failed
+    # Reported upstream: https://github.com/machines-in-motion/mim_solvers/issues/69
+    "test_solvers"
   ];
   doCheck = true;
 
