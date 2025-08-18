From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mlx: 0.26.3 -> 0.28.0
Date: Mon, 18 Aug 2025 12:04:19 +0000
Message-ID: <432032.c3196368196@nixpkgs.nixlore.dev>
In-Reply-To: <432032@nixpkgs.nixlore.dev>
References: <432032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432032#issuecomment-3196368196
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 432032`
Commit: `448a5d124c93968aa80a9c2f957be17c0659372e`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.mlx-lm
- python312Packages.mlx-lm.dist
- python313Packages.mlx-lm
- python313Packages.mlx-lm.dist

  :white_check_mark: 4 packages built:

- python312Packages.mlx
- python312Packages.mlx.dist
- python313Packages.mlx
- python313Packages.mlx.dist

---

Error logs: `aarch64-darwin`

python312Packages.mlx-lm
<pre>/nix/store/dm4fl983hky9lxj9bw3l7i0jnb4j408m-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_evaluate.py:8: in <module>
    from mlx_lm.evaluate import MLXLM
mlx_lm/evaluate.py:17: in <module>
    import lm_eval
E   ModuleNotFoundError: No module named 'lm_eval'
____________________ ERROR collecting tests/test_losses.py _____________________
tests/test_losses.py:7: in <module>
    from mlx_lm.tuner.losses import can_run_metal, js_div_loss, kl_div_loss
mlx_lm/tuner/losses.py:336: in <module>
    _kl_forward_kernel = _make_kl_forward_kernel()
mlx_lm/tuner/losses.py:168: in _make_kl_forward_kernel
    return mx.fast.metal_kernel(
E   RuntimeError: [metal_kernel] No GPU back-end.
=========================== short test summary info ============================
ERROR tests/test_evaluate.py
ERROR tests/test_losses.py - RuntimeError: [metal_kernel] No GPU back-end.
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
======================= 6 deselected, 2 errors in 2.58s ========================</pre>

python313Packages.mlx-lm
<pre>/nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_evaluate.py:8: in <module>
    from mlx_lm.evaluate import MLXLM
mlx_lm/evaluate.py:17: in <module>
    import lm_eval
E   ModuleNotFoundError: No module named 'lm_eval'
____________________ ERROR collecting tests/test_losses.py _____________________
tests/test_losses.py:7: in <module>
    from mlx_lm.tuner.losses import can_run_metal, js_div_loss, kl_div_loss
mlx_lm/tuner/losses.py:336: in <module>
    _kl_forward_kernel = _make_kl_forward_kernel()
mlx_lm/tuner/losses.py:168: in _make_kl_forward_kernel
    return mx.fast.metal_kernel(
E   RuntimeError: [metal_kernel] No GPU back-end.
=========================== short test summary info ============================
ERROR tests/test_evaluate.py
ERROR tests/test_losses.py - RuntimeError: [metal_kernel] No GPU back-end.
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
======================= 6 deselected, 2 errors in 2.31s ========================</pre>
