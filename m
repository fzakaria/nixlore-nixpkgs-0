From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bitsandbytes: 0.46.1 -> 0.47.0
Date: Mon, 25 Aug 2025 02:09:22 +0000
Message-ID: <436594.c3218605530@nixpkgs.nixlore.dev>
In-Reply-To: <436594@nixpkgs.nixlore.dev>
References: <436594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436594#issuecomment-3218605530
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436594`
Commit: `930252f697b23052f91af2d46d110c58826be0e3`

---
### `x86_64-linux`

  :x: 14 packages failed to build:

- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.torchao
- python312Packages.torchao.dist
- python312Packages.unsloth
- python312Packages.unsloth.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.torchao
- python313Packages.torchao.dist

  :white_check_mark: 4 packages built:

- python312Packages.bitsandbytes
- python312Packages.bitsandbytes.dist
- python313Packages.bitsandbytes
- python313Packages.bitsandbytes.dist

---

Error logs: `x86_64-linux`

python312Packages.torchao
<pre>test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn2d::test_qat_preserve_source_fn_stack
test/quantization/pt2e/test_x86inductor_quantizer.py::TestQuantizePT2EX86Inductor::test_qat_conv2d_binary2
test/quantization/pt2e/test_x86inductor_quantizer.py::TestQuantizePT2EX86Inductor::test_qat_conv2d_binary2
test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn1d::test_qat_preserve_source_fn_stack
  /nix/store/xx9ynr56inlrngcmwgyf3jgsnnh1rhr4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/fx/graph.py:1179: UserWarning: erase_node(batch_norm_5) on an already erased node
    warnings.warn(f"erase_node({to_erase}) on an already erased node")

test/quantization/pt2e/test_x86inductor_quantizer.py::TestQuantizePT2EX86Inductor::test_set_module_name_and_module_type_with_mixed_configs
  /nix/store/mi627ra7z6zh370289a7bqw3r5c9g2dx-python3.12-ao-0.11.0/lib/python3.12/site-packages/torchao/quantization/pt2e/quantizer/x86_inductor_quantizer.py:484: UserWarning: Mixed dynamic and static quantization config is not supported.
    warnings.warn(

test/quantization/pt2e/test_x86inductor_quantizer.py::TestQuantizePT2EX86Inductor::test_set_module_name_and_module_type_with_mixed_configs
  /nix/store/mi627ra7z6zh370289a7bqw3r5c9g2dx-python3.12-ao-0.11.0/lib/python3.12/site-packages/torchao/quantization/pt2e/quantizer/x86_inductor_quantizer.py:383: UserWarning: Skip the quantization config for <class 'torch.nn.modules.linear.Linear'>.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR test/kernel/test_fused_kernels.py
ERROR test/kernel/test_galore_downproj.py
==== 647 passed, 2145 skipped, 210 warnings, 2 errors in 420.82s (0:07:00) =====</pre>

python313Packages.torchao
<pre>test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn1d::test_qat_conv_bn_fusion_no_conv_bias
test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn1d::test_qat_conv_bn_fusion_no_conv_bias
test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn2d::test_qat_conv_bn_fusion_no_conv_bias
test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn2d::test_qat_conv_bn_fusion_no_conv_bias
  /nix/store/s2za22cy646yz9frcafgq0b73d4jlfl4-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/fx/graph.py:1179: UserWarning: erase_node(batch_norm_7) on an already erased node
    warnings.warn(f"erase_node({to_erase}) on an already erased node")

test/quantization/pt2e/test_x86inductor_quantizer.py::TestQuantizePT2EX86Inductor::test_set_module_name_and_module_type_with_mixed_configs
  /nix/store/wxfcb613plnzi8rm43yc3k8nwdfhp4h7-python3.13-ao-0.11.0/lib/python3.13/site-packages/torchao/quantization/pt2e/quantizer/x86_inductor_quantizer.py:484: UserWarning: Mixed dynamic and static quantization config is not supported.
    warnings.warn(

test/quantization/pt2e/test_x86inductor_quantizer.py::TestQuantizePT2EX86Inductor::test_set_module_name_and_module_type_with_mixed_configs
  /nix/store/wxfcb613plnzi8rm43yc3k8nwdfhp4h7-python3.13-ao-0.11.0/lib/python3.13/site-packages/torchao/quantization/pt2e/quantizer/x86_inductor_quantizer.py:383: UserWarning: Skip the quantization config for <class 'torch.nn.modules.linear.Linear'>.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR test/kernel/test_fused_kernels.py
ERROR test/kernel/test_galore_downproj.py
==== 647 passed, 2145 skipped, 210 warnings, 2 errors in 371.94s (0:06:11) =====</pre>
