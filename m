From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.compressed-tensors: 0.18.0 -> 0.20.1
Date: Wed, 02 Dec 2026 08:37:18 +0000
Message-ID: <593310.c7339699382@nixpkgs.nixlore.dev>
In-Reply-To: <593310@nixpkgs.nixlore.dev>
References: <593310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593310#issuecomment-7339699382
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593310`
Commit: `7e695e177309ded5a7f7d364668a2daf1818f3c0`

---
### `x86_64-linux`

  ✅ 6 packages built:

- python314Packages.compressed-tensors
- python313Packages.compressed-tensors
- vllm
- python313Packages.vllm
- python313Packages.kserve
- python313Packages.torchrl

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- python314Packages.compressed-tensors
- python313Packages.compressed-tensors

---
### `aarch64-darwin`

  ✅ 2 packages built:

- python314Packages.compressed-tensors
- python313Packages.compressed-tensors

---

python314Packages.compressed-tensors
<pre>        # Dequantize: weight_bf16 = weight_fp8 * weight_scale_inv
        dequantized_blocks = (
            weight_blocks.to(torch.float32) * scale_inv_expanded.to(torch.float32)
&gt;       ).to(self.dtype)
          ^^^^^^^^^^^^^^
E       RuntimeError: Failed to initialize cpuinfo!

/nix/store/vc00kdiz626xxfw5l6aj2pdxk8g00an6-python3.14-compressed-tensors-0.20.1/lib/python3.14/site-packages/compressed_tensors/entrypoints/convert/converters/fp8block_dequantizer.py:194: RuntimeError
=============================== warnings summary ===============================
tests/test_entrypoints/convert/converters/test_autoawq.py::test_autoawq_converter_update_config_merges
tests/test_entrypoints/convert/converters/test_chained_converters.py::test_config_chain_two_requantizers_merge
tests/test_entrypoints/convert/converters/test_modelopt_nvfp4.py::test_modelopt_nvfp4_update_config_merges
tests/test_quantization/test_quant_config.py::test_quantization_config_merge
  /nix/store/vc00kdiz626xxfw5l6aj2pdxk8g00an6-python3.14-compressed-tensors-0.20.1/lib/python3.14/site-packages/compressed_tensors/quantization/quant_config.py:335: UserWarning: Attempting to merge quantization configs. This is not a straightforward task and can lead to quantization configs that fail to load. For best results, use complex targets lists instead of complex ingore lists
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_entrypoints/convert/converters/test_fp8block_dequantizer.py::test_fp8_block_converter_from_pretrained - RuntimeError: Failed to initialize cpuinfo!
==== 1 failed, 898 passed, 68 skipped, 194 deselected, 4 warnings in 32.42s ====</pre>

python313Packages.compressed-tensors
<pre>        # Dequantize: weight_bf16 = weight_fp8 * weight_scale_inv
        dequantized_blocks = (
            weight_blocks.to(torch.float32) * scale_inv_expanded.to(torch.float32)
&gt;       ).to(self.dtype)
          ^^^^^^^^^^^^^^
E       RuntimeError: Failed to initialize cpuinfo!

/nix/store/6vqp4z568f9rk34xql6nsb39wbrf6sk3-python3.13-compressed-tensors-0.20.1/lib/python3.13/site-packages/compressed_tensors/entrypoints/convert/converters/fp8block_dequantizer.py:194: RuntimeError
=============================== warnings summary ===============================
tests/test_entrypoints/convert/converters/test_autoawq.py::test_autoawq_converter_update_config_merges
tests/test_entrypoints/convert/converters/test_chained_converters.py::test_config_chain_two_requantizers_merge
tests/test_entrypoints/convert/converters/test_modelopt_nvfp4.py::test_modelopt_nvfp4_update_config_merges
tests/test_quantization/test_quant_config.py::test_quantization_config_merge
  /nix/store/6vqp4z568f9rk34xql6nsb39wbrf6sk3-python3.13-compressed-tensors-0.20.1/lib/python3.13/site-packages/compressed_tensors/quantization/quant_config.py:335: UserWarning: Attempting to merge quantization configs. This is not a straightforward task and can lead to quantization configs that fail to load. For best results, use complex targets lists instead of complex ingore lists
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_entrypoints/convert/converters/test_fp8block_dequantizer.py::test_fp8_block_converter_from_pretrained - RuntimeError: Failed to initialize cpuinfo!
==== 1 failed, 898 passed, 68 skipped, 194 deselected, 4 warnings in 10.76s ====</pre>
