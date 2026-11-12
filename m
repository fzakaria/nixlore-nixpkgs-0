From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.numpyro: skip failing tests
Date: Thu, 12 Nov 2026 15:09:25 +0000
Message-ID: <587229.patch.89f492de6cc9@nixpkgs.nixlore.dev>
In-Reply-To: <587229@nixpkgs.nixlore.dev>
References: <587229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587229/commits/89f492de6cc943b373eb6196bf4941eeb866550b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numpyro/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/numpyro/default.nix b/pkgs/development/python-modules/numpyro/default.nix
index c8a9b810bc1e..cbc3e1e55574 100644
--- a/pkgs/development/python-modules/numpyro/default.nix
+++ b/pkgs/development/python-modules/numpyro/default.nix
@@ -121,6 +121,15 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # AssertionError: Not equal to tolerance rtol=0.06, atol=0
     "test_functional_map"
+  ]
+  ++ lib.optionals (!tensorflow.meta.available) [
+    # ImportError: Please install `tensorflow_probability>=0.18`
+    "test_cdf_and_icdf"
+    "test_left_truncated_cdf"
+    "test_no_tracer_leak_at_lazy_property_sample"
+    "test_output_is_array"
+    "test_right_truncated_cdf"
+    "test_two_sided_truncated_cdf"
   ];
 
   disabledTestPaths = [
@@ -128,7 +137,9 @@ buildPythonPackage (finalAttrs: {
     "test/test_example_utils.py"
   ]
   ++ lib.optionals (!tensorflow.meta.available) [
-    # Requires tensorflow-probability
+    # Require tensorflow-probability
+    "test/contrib/hsgp/test_approximation.py"
+    "test/contrib/hsgp/test_spectral_densities.py"
     "test/contrib/test_tfp.py"
   ];
 
