From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchao: 0.15.0 -> 0.16.0
Date: Sun, 15 Feb 2026 00:57:34 +0000
Message-ID: <490525.c3902932441@nixpkgs.nixlore.dev>
In-Reply-To: <490525@nixpkgs.nixlore.dev>
References: <490525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490525#issuecomment-3902932441
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 490525`
Commit: `a9c6f3bd777fbc5b328dd3d6180e52bceec7f3a9`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

  :white_check_mark: 2 packages built:

- python313Packages.torchao
- python313Packages.torchao.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.torchtune
- python313Packages.torchtune.dist

  :white_check_mark: 2 packages built:

- python313Packages.torchao
- python313Packages.torchao.dist

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python313Packages.torchao
- python313Packages.torchao.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python313Packages.torchao
- python313Packages.torchao.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

---

Error logs: `x86_64-linux`

python313Packages.torchtune
<pre>ERROR tests/torchtune/modules/model_fusion/test_fusion_layers.py
ERROR tests/torchtune/modules/peft/test_dora.py
ERROR tests/torchtune/modules/peft/test_lora.py
ERROR tests/torchtune/modules/test_attention.py
ERROR tests/torchtune/modules/test_feed_forward.py
ERROR tests/torchtune/modules/test_layernorm.py
ERROR tests/torchtune/modules/test_position_embeddings.py
ERROR tests/torchtune/modules/test_rms_norm.py
ERROR tests/torchtune/modules/test_transformer_decoder.py
ERROR tests/torchtune/training/checkpointing/test_checkpointer.py
ERROR tests/torchtune/training/checkpointing/test_distributed_checkpointer.py
ERROR tests/torchtune/training/test_activation_offloading.py
ERROR tests/torchtune/training/test_distributed.py
ERROR tests/torchtune/training/test_memory.py
ERROR tests/torchtune/training/test_metric_logging.py
ERROR tests/torchtune/training/test_profiler.py
ERROR tests/torchtune/training/test_seed.py
!!!!!!!!!!!!!!!!!!! Interrupted: 37 errors during collection !!!!!!!!!!!!!!!!!!!
================ 17 deselected, 6 warnings, 37 errors in 2.46s =================
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

---

Error logs: `aarch64-linux`

python313Packages.torchtune
<pre>ERROR tests/torchtune/modules/model_fusion/test_fusion_layers.py
ERROR tests/torchtune/modules/peft/test_dora.py
ERROR tests/torchtune/modules/peft/test_lora.py
ERROR tests/torchtune/modules/test_attention.py
ERROR tests/torchtune/modules/test_feed_forward.py
ERROR tests/torchtune/modules/test_layernorm.py
ERROR tests/torchtune/modules/test_position_embeddings.py
ERROR tests/torchtune/modules/test_rms_norm.py
ERROR tests/torchtune/modules/test_transformer_decoder.py
ERROR tests/torchtune/training/checkpointing/test_checkpointer.py
ERROR tests/torchtune/training/checkpointing/test_distributed_checkpointer.py
ERROR tests/torchtune/training/test_activation_offloading.py
ERROR tests/torchtune/training/test_distributed.py
ERROR tests/torchtune/training/test_memory.py
ERROR tests/torchtune/training/test_metric_logging.py
ERROR tests/torchtune/training/test_profiler.py
ERROR tests/torchtune/training/test_seed.py
!!!!!!!!!!!!!!!!!!! Interrupted: 37 errors during collection !!!!!!!!!!!!!!!!!!!
================ 14 deselected, 6 warnings, 37 errors in 4.90s =================
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

---

Error logs: `x86_64-darwin`

python313Packages.torchao
<pre>test/kernel/test_autotuner.py::TestQuantFlow::test_int_scaled_mm_1_cpu
test/kernel/test_autotuner.py::TestQuantFlow::test_int_scaled_mm_3_cpu
  /nix/var/nix/builds/nix-13431-3783046944/source/test/kernel/test_autotuner.py:96: FutureWarning: `torch.testing.assert_allclose()` is deprecated since 1.12 and will be removed in a future release. Please use `torch.testing.assert_close()` instead. You can find detailed upgrade instructions in https://github.com/pytorch/pytorch/issues/61844.
    torch.testing.assert_allclose(out32_1, out32_2)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_low_bit_optim.py::TestQuantize::test_bf16_stochastic_round_dtensor_device_cpu_compile_False - torch.distributed.DistNetworkError: The server socket has failed to bind. port: 29500, useIpv6: 0, code: -1, name: EPERM, message: operation not permitted

To execute this test, run the following from the base repo dir:
    python test/test_low_bit_optim.py TestQuantize.test_bf16_stochastic_round_dtensor_device_cpu_compile_False

This message can be suppressed by setting PYTORCH_PRINT_REPRO_ON_FAILURE=0
FAILED test/test_low_bit_optim.py::TestQuantize::test_bf16_stochastic_round_dtensor_device_cpu_compile_True - torch.distributed.DistNetworkError: The server socket has failed to bind. port: 29500, useIpv6: 0, code: -1, name: EPERM, message: operation not permitted

To execute this test, run the following from the base repo dir:
    python test/test_low_bit_optim.py TestQuantize.test_bf16_stochastic_round_dtensor_device_cpu_compile_True

This message can be suppressed by setting PYTORCH_PRINT_REPRO_ON_FAILURE=0
==== 2 failed, 930 passed, 7079 skipped, 137 warnings in 1104.12s (0:18:24) ====</pre>

---

Error logs: `aarch64-darwin`

python313Packages.torchao
<pre>FAILED test/quantization/quantize_/workflows/float8/test_float8_tensor.py::TestFloat8Tensor::test_fp8_linear_variants_bfloat16_mode_dynamic_compile_True_granularity2_kernel_preference_KernelPreference_TORCH_sizes0_bias_True - AssertionError: Float8 1x128 activation and 128x128 weight scaling requires CUDA compute capability ≥8.9.

To execute this test, run the following from the base repo dir:
    python test/quantization/quantize_/workflows/float8/test_float8_tensor.py TestFloat8Tensor.test_fp8_linear_variants_bfloat16_mode_dynamic_compile_True_granularity2_kernel_preference_KernelPreference_TORCH_sizes0_bias_True

This message can be suppressed by setting PYTORCH_PRINT_REPRO_ON_FAILURE=0
FAILED test/quantization/quantize_/workflows/float8/test_float8_tensor.py::TestFloat8Tensor::test_fp8_linear_variants_bfloat16_mode_dynamic_compile_True_granularity2_kernel_preference_KernelPreference_TORCH_sizes1_bias_False - AssertionError: Float8 1x128 activation and 128x128 weight scaling requires CUDA compute capability ≥8.9.

To execute this test, run the following from the base repo dir:
    python test/quantization/quantize_/workflows/float8/test_float8_tensor.py TestFloat8Tensor.test_fp8_linear_variants_bfloat16_mode_dynamic_compile_True_granularity2_kernel_preference_KernelPreference_TORCH_sizes1_bias_False

This message can be suppressed by setting PYTORCH_PRINT_REPRO_ON_FAILURE=0
FAILED test/quantization/quantize_/workflows/float8/test_float8_tensor.py::TestFloat8Tensor::test_fp8_linear_variants_bfloat16_mode_weight-only_compile_False_granularity1_kernel_preference_KernelPreference_AUTO_sizes0_bias_False
FAILED test/integration/test_integration.py::TestSaveLoadMeta::test_save_load_dqtensors_4
FAILED test/integration/test_integration.py::TestSubclass::test_aq_int8_dynamic_quant_subclass_3
FAILED test/integration/test_integration.py::TestAutoQuant::test_autoquant_mha_3
FAILED test/integration/test_integration.py::TestExport::test_export_10
FAILED test/quantization/quantize_/workflows/float8/test_float8_tensor.py::TestFloat8Tensor::test_fp8_linear_variants_float32_mode_weight-only_compile_False_granularity1_kernel_preference_KernelPreference_AUTO_sizes1_bias_False
FAILED test/quantization/quantize_/workflows/float8/test_float8_tensor.py::TestFloat8Tensor::test_fp8_linear_variants_float32_mode_weight-only_compile_True_granularity1_kernel_preference_KernelPreference_AUTO_sizes0_bias_False
=== 100 failed, 1980 passed, 5577 skipped, 869 warnings in 143.66s (0:02:23) ===</pre>
