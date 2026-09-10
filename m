From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pgmpy: skip failing test on aarch64-linux
Date: Thu, 10 Sep 2026 06:40:59 +0000
Message-ID: <561826.patch.3214b1ab54da@nixpkgs.nixlore.dev>
In-Reply-To: <561826@nixpkgs.nixlore.dev>
References: <561826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561826/commits/3214b1ab54daa345f6426a0bcdf8447884707084
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pgmpy/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/pgmpy/default.nix b/pkgs/development/python-modules/pgmpy/default.nix
index e43ed105cbd7..14c529fc2d41 100644
--- a/pkgs/development/python-modules/pgmpy/default.nix
+++ b/pkgs/development/python-modules/pgmpy/default.nix
@@ -148,6 +148,18 @@ buildPythonPackage (finalAttrs: {
     "test_forward_sample"
     "test_rejection_sample_basic"
   ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # Failures due to numeric precision differences on aarch64-linux
+    "test_fisher_z_residual"
+    "test_generalized_cov_approx"
+    "test_hotelling_approx"
+    "test_hotelling_no_cond"
+    "test_pearsonr_residual"
+    "test_roys_approx"
+    "test_roys_no_cond"
+    "test_wilks_approx"
+    "test_wilks_no_cond"
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Failures due to numeric precision differences on Darwin
     "test_generalized_cov_approx"
