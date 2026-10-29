From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.transformer-engine: add gpuCheck
Date: Thu, 29 Oct 2026 17:51:43 +0000
Message-ID: <580609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580609
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `passthru.gpuCheck` to `python3Packages.transformer-engine`, a follow-up to #577950. Almost all of upstream's tests need a GPU, so `doCheck` stays off. The gpuCheck runs some of upstream's PyTorch tests against the built package, without rebuilding it.

- **What it runs**, from `tests/pytorch`:
  - `attention/test_attention.py::test_dot_product_attention`: fused attention checked against the unfused implementation;
  - `test_cuda_graphs.py::test_make_graphed_callables_with_dot_product_attention` and `attention/test_attention.py::test_fused_attn_graph_cache`: fused attention captured in a CUDA graph, and the cache of cuDNN graphs fused attention uses;
  - `test_torch_compile.py`.
- **FusedAttention is required on sm80+.** Without it, those tests would skip or run on another backend instead of failing. So a preCheck first asserts that FusedAttention is available for a BF16 config on GPUs with compute capability 8.0 and newer.
- **A crash at process exit fails the check.** pytestCheckHook fails when pytest dies from a signal. The selected tests share one pytest process, whose exit tears down the graph caches and NVRTC modules most of them created. #577950 fixed crashes like that, with the backport of NVIDIA/TransformerEngine#3733 and cudnn-frontend 1.32.0.
- **Test order:** `test_dot_product_attention` comes last, because it leaves `NVTE_{FLASH,FUSED,UNFUSED}_ATTN` set for the last backend it ran. Upstream runs each test file in its own pytest process.
- **Only with `withPytorch`**, since the tests need PyTorch. `withPytorch = false` has no gpuCheck.

Tested at master 0f52999c, with CUDA 13.4, cuDNN 9.27.0.42, torch 2.14.1 and Python 3.14.8:

| | x86_64-linux, `cudaCapabilities = [ "8.9" ]`, RTX 4090 | aarch64-linux, `[ "12.1" ]`, GB10 |
|---|---|---|
| gpuCheck | 120 passed, 95 skipped, 1 xpassed | 148 passed, 79 skipped, 1 xpassed |

- **Where it ran:** on aarch64-linux the check ran outside the sandbox, from its `nix print-dev-env`.
- **Skips** (x86_64-linux / aarch64-linux):
  - 23 / 23: the flash backend doesn't support the configuration;
  - 19 / 19: FusedAttention is an eager island and doesn't compile;
  - 5 / 5: flash-attn is not installed;
  - 21 / 7: the format isn't supported on this hardware;
  - 1 / 1: MXFP8 needs compute capability 10.0 on x86_64-linux and is "not supported on 12.0+ architectures yet" on the GB10;
  - 1 / 0: FP8 block-scaled GEMM needs compute capability 9.0;
  - 1 / 0: NVFP4 needs compute capability 10.0;
  - 24 / 24: `pad_between_seqs` only applies to the THD format.
- **The xpass** on both is `test_te_linear_compile_train_eval_switch`, an upstream xfail for pytorch/pytorch#187041.
- **Test count:** the GB10 collects 228 tests to the 4090's 216. I haven't traced which parametrizations differ.
- **Control, outside the PR:** with `get_fused_attn_backend` patched to return `NVTE_No_Backend`, the preCheck fails on both platforms with "FusedAttention is unavailable for a BF16 config it supports on sm80+", before pytest starts.
- **Evaluation:** on x86_64-linux and aarch64-linux these evaluate to the same derivations as on master:
  - `transformer-engine`, also with default `cudaCapabilities` and with `withPytorch = false`;
  - its six `passthru.tests`.

  aarch64-darwin evaluates, broken without CUDA as on master.

Not tested: nixpkgs-review; a second run of the same derivation; anything on darwin, which has no CUDA.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580609
base-commit: 8d871e9b829c00ceb0d998e1f30e28ed52d0c688
