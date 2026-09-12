From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.native-sparse-attention-pytorch: init at 0.2.3
Date: Sat, 12 Sep 2026 04:17:36 +0000
Message-ID: <559690.c5643403281@nixpkgs.nixlore.dev>
In-Reply-To: <559690@nixpkgs.nixlore.dev>
References: <559690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559690#issuecomment-5643403281
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 559690 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --additional-package pkgsCuda.python3Packages.native-sparse-attention-pytorch.gpuCheck`
Commit: `15bbeb70ef4eb355d79cf6705c7f18ac4f4459d2`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pkgsCuda.python3Packages.native-sparse-attention-pytorch.gpuCheck

  :white_check_mark: 2 packages built:

- python313Packages.native-sparse-attention-pytorch
- python314Packages.native-sparse-attention-pytorch

---

pkgsCuda.python3Packages.native-sparse-attention-pytorch.gpuCheck
<pre>&lt;frozen os&gt;:226: in makedirs
    ???
&lt;frozen os&gt;:236: in makedirs
    ???
E   PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
=============================== warnings summary ===============================
../../nix/store/wpwbjqqg7hx0njk21s0rj537vcan0421-python3.14-torch-2.13.0/lib/python3.14/site-packages/torch/jit/_script.py:359: 14 warnings
  /nix/store/wpwbjqqg7hx0njk21s0rj537vcan0421-python3.14-torch-2.13.0/lib/python3.14/site-packages/torch/jit/_script.py:359: DeprecationWarning: `torch.jit.script_method` is not supported in Python 3.14+ and may break. Please switch to `torch.compile` or `torch.export`.
    warnings.warn(

native_sparse_attention_pytorch/native_sparse_attention.py:78
  /build/source/native_sparse_attention_pytorch/native_sparse_attention.py:78: DeprecationWarning: _compile flag on create_block_mask was originally added to work around a torch.compile limitation. That limitation has since been addressed. So, to compile create_block_mask, we suggest doing torch.compile(create_block_mask). This still works for now, but will be removed in the future.
    block_mask = create_block_mask(compress_mask, B = None, H = None, Q_LEN = seq_len, KV_LEN = kv_seq_len + mem_kv_len, _compile = True)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR test_flex_masks.py - torch._inductor.exc.InductorError: PermissionError: [Errno 13] Permission d...
ERROR test_triton_nsa.py - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
======================= 15 warnings, 2 errors in 10.51s ========================</pre>
