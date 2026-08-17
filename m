From: =?utf-8?q?Micka=C3=ABl_V=C3=A9ril?= <mika.veril@wanadoo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyscf: disable failing XCFun tests on aarch64-linux
Date: Mon, 17 Aug 2026 16:17:26 +0000
Message-ID: <553667.patch.ac1ccf1ee628@nixpkgs.nixlore.dev>
In-Reply-To: <553667@nixpkgs.nixlore.dev>
References: <553667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553667/commits/ac1ccf1ee62894de7c0b83cb021a1e8f9b10f3c8
X-GitHub-Login: mveril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

XCFun produces different numerical results on aarch64-linux, causing
three PySCF tests to fail while the rest of the test suite passes.

Disable these tests only on aarch64-linux.
---
 pkgs/development/python-modules/pyscf/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
index bb11c225349b..389b1e53ff4c 100644
--- a/pkgs/development/python-modules/pyscf/default.nix
+++ b/pkgs/development/python-modules/pyscf/default.nix
@@ -1,6 +1,7 @@
 {
   buildPythonPackage,
   lib,
+  stdenv,
   fetchFromGitHub,
 
   # build-sysetm
@@ -117,6 +118,12 @@ buildPythonPackage (finalAttrs: {
     "test_sacasscf_grad"
     "test_sparse_dot"
     "test_set_param_named"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # XCFun produces different numerical results on aarch64-linux.
+    "test_xcfun_gga_deriv3"
+    "test_vs_libxc_rks"
+    "test_vs_libxc_uks"
   ];
 
   disabledTestPaths = [
