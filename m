From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.torch: fix inductor on darwin
Date: Mon, 29 Jun 2026 03:42:01 +0000
Message-ID: <535046.c4828782031@nixpkgs.nixlore.dev>
In-Reply-To: <535046@nixpkgs.nixlore.dev>
References: <535046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535046#issuecomment-4828782031
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535046`
Commit: `46790ce3706e2e19a790323278d951b2fd8decde`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python313Packages.smolagents
- python314Packages.compressed-tensors
- python314Packages.smolagents

  :white_check_mark: 41 packages built:

- exo
- heretic (python313Packages.heretic-llm)
- libretranslate (python313Packages.libretranslate)
- obliteratus
- openllm
- python313Packages.accelerate
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.cleanlab
- python313Packages.cltk
- python313Packages.compressed-tensors
- python313Packages.docling-ibm-models
- python313Packages.k-diffusion
- python313Packages.lerobot
- python313Packages.lm-eval
- python313Packages.mlx-lm
- python313Packages.mlx-vlm
- python313Packages.peacasso
- python313Packages.peft
- python313Packages.skorch
- python313Packages.stanza
- python313Packages.translatehtml
- python313Packages.trl
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unstructured-inference
- python314Packages.accelerate
- python314Packages.docling-ibm-models
- python314Packages.heretic-llm
- python314Packages.k-diffusion
- python314Packages.lm-eval
- python314Packages.mlx-lm
- python314Packages.mlx-vlm
- python314Packages.peacasso
- python314Packages.peft
- python314Packages.skorch
- python314Packages.stanza
- python314Packages.trl
- python314Packages.unstructured-inference
- ramalama
- unstructured-api

---

python314Packages.compressed-tensors
<pre>E                      0.2243, -0.1692,     nan,     nan,  0.0730, -0.1191,  0.1282,  0.0542],
E                    grad_fn=&lt;ViewBackward0&gt;))

tests/test_quantization/lifecycle/test_enabled.py:45: AssertionError
=============================== warnings summary ===============================
../../nix/store/69p9gf18mdg771fxbpj010gvx2h9ilxw-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/jit/_script.py:359: 14 warnings
  /nix/store/69p9gf18mdg771fxbpj010gvx2h9ilxw-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/jit/_script.py:359: DeprecationWarning: `torch.jit.script_method` is not supported in Python 3.14+ and may break. Please switch to `torch.compile` or `torch.export`.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_quantization/lifecycle/test_enabled.py::test_quantization_enabled_disabled - assert tensor(False)
 +  where tensor(False) = &lt;built-in method all of type object at 0x7ffff5118aa0&gt;(tensor([-0.04...iewBackward0&gt;) == tensor([-0.04...iewBackward0&gt;)
 +    where &lt;built-in method all of type object at 0x7ffff5118aa0&gt; = torch.all

    Full diff:
      tensor([-0.0407,  0.1171, -0.2174, -0.1343,     nan,     nan, -0.2060,  0.1233,
               0.2243, -0.1692,     nan,     nan,  0.0730, -0.1191,  0.1282,  0.0542],
             grad_fn=&lt;ViewBackward0&gt;))
=== 1 failed, 644 passed, 102 skipped, 22 deselected, 14 warnings in 16.11s ====</pre>
