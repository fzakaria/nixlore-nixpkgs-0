From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bitsandbytes: move env vars into env for structuredAttrs
Date: Thu, 26 Feb 2026 19:42:34 +0000
Message-ID: <492268.c3968805107@nixpkgs.nixlore.dev>
In-Reply-To: <492268@nixpkgs.nixlore.dev>
References: <492268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492268#issuecomment-3968805107
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 492268`
Commit: `b5add0060b0b28c8dd90ad6951121918435f0c42`

---
### `x86_64-linux`

  :x: 14 packages failed to build:

- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.torchao
- python313Packages.torchao.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.unsloth
- python313Packages.unsloth.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)

  :white_check_mark: 8 packages built:

- python313Packages.bitsandbytes
- python313Packages.bitsandbytes.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python314Packages.bitsandbytes
- python314Packages.bitsandbytes.dist

---

Error logs: `x86_64-linux`

python313Packages.torchao
<pre>test/prototype/test_structured_sparsifier.py::TestBaseStructuredSparsifier::test_complex_conv2d
  /nix/store/sdldbw3h1m8ss8rc7a76gdslvcm1mnaw-python3.13-torchao-0.15.0/lib/python3.13/site-packages/torchao/prototype/sparsity/pruner/prune_functions.py:347: UserWarning: Converting a tensor with requires_grad=True to a scalar may lead to unexpected behavior.
  Consider using tensor.detach() first. (Triggered internally at /build/pytorch/torch/csrc/autograd/generated/python_variable_methods.cpp:836.)
    flattened_pruned_biases = torch.tensor(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/quantization/pt2e/test_learnable_fake_quantize.py::TestLearnableFakeQuantizeComparison::test_numerical_consistency_per_tensor - execnet.gateway_base.DumpError: can&#x27;t serialize &lt;class &#x27;torch.dtype&#x27;&gt;

To execute this test, run the following from the base repo dir:
    python test/quantization/pt2e/test_learnable_fake_quantize.py TestLearnableFakeQuantizeComparison.test_numerical_consistency_per_tensor

This message can be suppressed by setting PYTORCH_PRINT_REPRO_ON_FAILURE=0
FAILED test/prototype/test_parq.py::TestTorchAoConfigIntegration::test_tied_weights_quantization - AttributeError: &#x27;list&#x27; object has no attribute &#x27;keys&#x27;

To execute this test, run the following from the base repo dir:
    python test/prototype/test_parq.py TestTorchAoConfigIntegration.test_tied_weights_quantization

This message can be suppressed by setting PYTORCH_PRINT_REPRO_ON_FAILURE=0
=== 2 failed, 1433 passed, 9055 skipped, 1112 warnings in 566.72s (0:09:26) ====</pre>
