From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchao: disable failing tests on darwin due to differing FP types
Date: Mon, 02 Nov 2026 20:24:36 +0000
Message-ID: <582395.patch.9360aa7d8ea4@nixpkgs.nixlore.dev>
In-Reply-To: <582395@nixpkgs.nixlore.dev>
References: <582395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582395/commits/9360aa7d8ea4a3ea8259de26e98715e6b7a3959d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchao/default.nix         | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/development/python-modules/torchao/default.nix b/pkgs/development/python-modules/torchao/default.nix
index 1a072ccffc67..e02b0ecdb911 100644
--- a/pkgs/development/python-modules/torchao/default.nix
+++ b/pkgs/development/python-modules/torchao/default.nix
@@ -321,6 +321,24 @@ buildPythonPackage (finalAttrs: {
     # Wants network access
     "test/test_low_bit_optim.py::TestQuantize::test_bf16_stochastic_round_dtensor_device_mps_compile_False"
     "test/test_low_bit_optim.py::TestQuantize::test_bf16_stochastic_round_dtensor_device_mps_compile_True"
+
+    # TypeError: Cannot convert a MPS Tensor to float64 dtype as the MPS framework doesn't support float64
+    "test/float8/test_base.py::TestFloat8Linear"
+    "test/float8/test_base.py::TestFloat8TrainingTensor"
+    "test/float8/test_base.py::TestNumerics"
+    "test/float8/test_base.py::TestScaledMM"
+    "test/float8/test_compile.py::TestGraphBreaks::test_float8_graph_input"
+    "test/float8/test_compile.py::TestGraphBreaks::test_float8_with_graph_break_in_the_middle"
+    "test/float8/test_compile.py::test_aot_eager"
+    "test/float8/test_compile.py::test_dynamic_scale_numeric_parity"
+    "test/float8/test_compile.py::test_eager_only"
+    "test/float8/test_numerics_integration.py::TestFloat8NumericsIntegrationTest::test_encoder_fw_bw_from_config_params"
+    "test/float8/test_numerics_integration.py::TestFloat8NumericsIntegrationTest::test_encoder_fw_bw_from_recipe"
+
+    # torch._inductor.exc.InductorError: KeyError: torch.float8_e4m3fn
+    "test/float8/test_compile.py::TestGraphBreaks::test_float8_graph_output"
+    "test/float8/test_compile.py::test_inductor_from_config_params"
+    "test/float8/test_compile.py::test_inductor_from_recipe"
   ];
 
   __darwinAllowLocalNetworking = true;
