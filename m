From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.mim-solvers: disable failing test
Date: Mon, 22 Sep 2025 19:30:39 +0000
Message-ID: <445310.patch.1622a525fedd@nixpkgs.nixlore.dev>
In-Reply-To: <445310@nixpkgs.nixlore.dev>
References: <445310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445310/commits/1622a525feddc695a8e65b2b6041d20a4791e476
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/machines-in-motion/mim_solvers/pull/66
---
 pkgs/by-name/mi/mim-solvers/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/mi/mim-solvers/package.nix b/pkgs/by-name/mi/mim-solvers/package.nix
index 46d62d1a8677..e9cf594af3ad 100644
--- a/pkgs/by-name/mi/mim-solvers/package.nix
+++ b/pkgs/by-name/mi/mim-solvers/package.nix
@@ -1,6 +1,7 @@
 {
   cmake,
   crocoddyl,
+  ctestCheckHook,
   fetchFromGitHub,
   lib,
   llvmPackages,
@@ -59,7 +60,16 @@ stdenv.mkDerivation (finalAttrs: {
     lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" "--exclude-regex;'test_solvers'"
   );
 
+  nativeCheckInputs = [
+    ctestCheckHook
+  ];
+  disabledTests = [
+    # Fails with osqp>=1.0.0
+    # See https://github.com/machines-in-motion/mim_solvers/pull/66
+    "py-test-clqr-osqp"
+  ];
   doCheck = true;
+
   pythonImportsCheck = [ "mim_solvers" ];
 
   passthru.updateScript = nix-update-script { };
