From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.torchrl: skip failing tests on aarch64-linux
Date: Mon, 07 Dec 2026 16:29:28 +0000
Message-ID: <598815.patch.48e48c604ca9@nixpkgs.nixlore.dev>
In-Reply-To: <598815@nixpkgs.nixlore.dev>
References: <598815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598815/commits/48e48c604ca922f4bf2ceec194f166a0a44cb27f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchrl/default.nix        | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
index e8e0b1d594f8..aa4407442d3a 100644
--- a/pkgs/development/python-modules/torchrl/default.nix
+++ b/pkgs/development/python-modules/torchrl/default.nix
@@ -366,6 +366,28 @@ buildPythonPackage (finalAttrs: {
 
     # torch._dynamo.exc.FailOnRecompileLimitHit: Hard failure due to fullgraph=True
     "test/transforms/test_observation_transforms.py::TestObservationNorm::test_compile_fullgraph[True]"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
+    # RuntimeError: Failed to initialize cpuinfo!
+    "test/modules/test_actor.py::TestDiffusionActor::test_reduced_precision_schedule"
+    "test/modules/test_actor.py::TestDiffusionActor::test_timestep_dtype_resolution"
+    "test/objectives/test_dreamer_v3.py::TestDreamerV3::test_dreamer_v3_two_hot_decode_half_precision_computes_in_float32"
+    "test/objectives/test_loss_module.py::TestBuffer::test_module_cast"
+    "test/objectives/test_loss_module.py::test_shared_params"
+    "test/test_specs.py::TestComposite::"
+    "test/test_specs.py::TestRanges::test_ndbounded"
+    "test/transforms/test_observation_transforms.py::TestNextObservationDelta::test_collector_compressed"
+    "test/transforms/test_observation_transforms.py::TestNextObservationDelta::test_compose_with_downstream_transform"
+    "test/transforms/test_observation_transforms.py::TestNextObservationDelta::test_env_rollout_hook_fires"
+    "test/transforms/test_observation_transforms.py::TestNextObservationDelta::test_env_rollout_nonstop_hook_fires"
+    "test/transforms/test_observation_transforms.py::TestNextObservationDelta::test_multi_in_keys_explicit"
+    "test/transforms/test_observation_transforms.py::TestNextObservationDelta::test_reset_between_steps"
+    "test/transforms/test_observation_transforms.py::TestNextObservationDeltaForward::test_drop_delta_false_keeps_key"
+    "test/transforms/test_observation_transforms.py::TestNextObservationDeltaForward::test_end_to_end_env_to_rb"
+    "test/transforms/test_observation_transforms.py::TestNextObservationDeltaForward::test_no_boundary_nan"
+    "test/transforms/test_observation_transforms.py::TestNextObservationDeltaForward::test_restore_dtype_explicit"
+    "test/transforms/test_observation_transforms.py::TestNextObservationDeltaForward::test_round_trip_basic"
   ];
 
   meta = {
