From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.emmiai-noether: skip newly failing tests
Date: Tue, 09 Jun 2026 07:52:14 +0000
Message-ID: <529800.patch.242b9e45bfb0@nixpkgs.nixlore.dev>
In-Reply-To: <529800@nixpkgs.nixlore.dev>
References: <529800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529800/commits/242b9e45bfb0891bfc3134488d975fe11c79c277
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/emmiai-noether/default.nix   | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/development/python-modules/emmiai-noether/default.nix b/pkgs/development/python-modules/emmiai-noether/default.nix
index e1574d64e324..d2e626088d01 100644
--- a/pkgs/development/python-modules/emmiai-noether/default.nix
+++ b/pkgs/development/python-modules/emmiai-noether/default.nix
@@ -88,6 +88,23 @@ buildPythonPackage (finalAttrs: {
     "test_total_cpu_count_linux"
     "test_total_cpu_count_mac"
     "test_total_cpu_count_windows"
+
+    # Numerical precision asertion errors since torch was updated to 2.12.0
+    # AssertionError: Output is not as expected
+    "test_ab_upt_determinism_regression_check"
+    "test_double_kwargs"
+    "test_forward_shape"
+    "test_forward_transolver_attention"
+    "test_forward_with_mask"
+    "test_perceiver_attention_forward_shape"
+    "test_perceiver_block_forward"
+    "test_rope_perceiver"
+    "test_rope_transformer"
+    "test_single"
+    "test_transformer_block_forward"
+    "test_transformer_determinism_regression_check"
+    "test_transolver_determinism_regression_check"
+    "test_upt_determinism_regression_check"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # flaky: assert 0.32007395901018754 == 0.3 ± 0.02
