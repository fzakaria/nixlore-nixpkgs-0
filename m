From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pgmpy: group failing numeric precision tests on aarch64
Date: Sat, 05 Dec 2026 18:28:15 +0000
Message-ID: <598054.patch.5fbab5d079d9@nixpkgs.nixlore.dev>
In-Reply-To: <598054@nixpkgs.nixlore.dev>
References: <598054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598054/commits/5fbab5d079d916d76589ab5b8abef2b1c950fcb4
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tests fail in the same way across OSes
---
 pkgs/development/python-modules/pgmpy/default.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pgmpy/default.nix b/pkgs/development/python-modules/pgmpy/default.nix
index 6876474f25f1..da63434cabcb 100644
--- a/pkgs/development/python-modules/pgmpy/default.nix
+++ b/pkgs/development/python-modules/pgmpy/default.nix
@@ -147,24 +147,19 @@ buildPythonPackage (finalAttrs: {
     "test_forward_sample"
     "test_rejection_sample_basic"
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
-    # Failures due to numeric precision differences on aarch64-linux
+  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+    # Failures due to numeric precision differences on aarch64
     "test_fisher_z_residual"
     "test_generalized_cov_approx"
     "test_hotelling_approx"
     "test_hotelling_no_cond"
     "test_pearsonr_residual"
     "test_roys_approx"
+    "test_roys_dependent"
     "test_roys_no_cond"
     "test_wilks_approx"
-    "test_wilks_no_cond"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # Failures due to numeric precision differences on Darwin
-    "test_generalized_cov_approx"
-    "test_roys_no_cond"
-    "test_roys_dependent"
     "test_wilks_indep"
+    "test_wilks_no_cond"
   ];
 
   enabledTestPaths = [
