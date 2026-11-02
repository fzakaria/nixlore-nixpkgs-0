From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.torch: fix AOTAutograd input-mutation aliasing
Date: Mon, 02 Nov 2026 19:36:51 +0000
Message-ID: <582373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582373
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `torch.compile` (or `aot_function(..., keep_inference_input_mutations=True)`), AOTAutograd can write one input's new value into another input. This happens when a function returns an input that it mutates inside the graph, and also mutates another input whose update AOTAutograd applies after the graph: a tensor that requires grad and is changed through `.data` or `.detach()`, or an input with a metadata mutation. The second input then silently gets the first one's value, or copying it back fails with a size mismatch:

```python
def f(x, m):            # x = torch.zeros(3, requires_grad=True), m = torch.full((3,), 10.0)
    m.add_(1)
    x.detach().sub_(1)
    return m
```

Eager gives `x = [-1, -1, -1]`. Compiled with `aot_eager` or `inductor`, 2.14.1 gives `x = [11, 11, 11]` (`m`'s value), and if `m` has 4 elements it raises `RuntimeError: The size of tensor a (3) must match the size of tensor b (4)`.

A real case is TorchBench's `tts_angular`, whose training step uses its own RAdam optimizer. It updates each parameter through `p.data.copy_` and keeps per-parameter state tensors, so under `torch.compile` one LSTM weight gets another's state, and the step fails:

```
  File ".../torch/_functorch/_aot_autograd/codegen.py:codegen(mutation_epilogue)", line 4, in _apply_mutations
RuntimeError: The size of tensor a (768) must match the size of tensor b (40) at non-singleton dimension 1
```

Upstream issue: https://github.com/pytorch/pytorch/issues/198609. The fix is https://github.com/pytorch/pytorch/pull/198622 (commit https://github.com/pytorch/pytorch/commit/acae41d5977f889dddf3a7b1b111bd2c9e1a99b3), a small change to `torch/_functorch/_aot_autograd/graph_capture_wrappers.py` (it offsets an output index by the number of inputs mutated outside the graph) plus a regression test. It is in 2.15.0 but not in any 2.14.x release, and `release/2.14` has no backport. This PR applies the upstream commit with `fetchpatch`. It applies to 2.14.1 without fuzz; only the test hunk is at a line offset.

This rebuilds `python3Packages.torch` and its dependents.

> This PR was prepared with Claude Code (Claude Opus 5.5): the change, this description, and the testing below. The commit has an `Assisted-by:` trailer.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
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

### Testing

On x86_64-linux:

- Built `python3Packages.torch` with the patch, both without CUDA and with `cudaSupport = true; cudaCapabilities = [ "8.9" ];`. The build log shows the patch applying with no fuzz. The CUDA checks below ran as a `requiredSystemFeatures = [ "cuda" ]` derivation on an RTX 4090.
- I ran three checks against torch from this branch and from its base commit (26a5d172), in the build sandbox:
  - the reproducer above, with `torch.compile` (`eager`, `aot_eager`, `inductor` backends) and `aot_function` (with and without `keep_inference_input_mutations`), for `m` with 3 and 4 elements;
  - a RAdam reproducer: `tts_angular`'s RAdam update rule on an `nn.LSTM(40, 768)`, three steps of `torch.compile(opt.step)` vs. eager, with `aot_eager` and `inductor`;
  - upstream's regression test, `test_input_mutation_is_output_after_mutated_inputs` (2.14.1's `test/functorch/test_aotdispatch.py` with the commit's test hunk; it runs in `TestAOTAutograd`, `TestAOTAutogradWithDynamo` and `TestAOTAutogradWithCache`).

  | torch | reproducer | RAdam reproducer | upstream test |
  |---|---|---|---|
  | CPU, unpatched | 6 of 10 cases wrong (`aot_eager`, `inductor` and `keep_inference_input_mutations=True`: `x` gets `m`'s value, or the size-mismatch error) | `aot_eager` and `inductor` fail with "768 vs 40" | 3 failed |
  | CPU, patched | all 10 match eager | both match eager | 3 passed |
  | CUDA build (RTX 4090), unpatched | 6 of 10 wrong, as on CPU | fails on CPU and CUDA devices, both backends | 3 failed |
  | CUDA build (RTX 4090), patched | all 10 match eager | matches eager on CPU and CUDA devices, both backends | 3 passed |

- For regressions nearby: `test_aotdispatch.py`'s `TestAOTAutograd`, `TestAOTAutogradWithDynamo`, `TestAOTAutogradWithCache`, `TestAOTModuleSimplified`, `TestAOTExport` and `TestPartitioning` classes, plus `test_codegen_mutation_epilogue.py` and `test_codegen_output_alias.py`, against the CPU build: 645 passed, 81 skipped, 5 xfailed with the patch. Without it, the only difference is the new test's 3 failures (3 failed, 642 passed).
- `nix-build ci -A fmt.check` passes, and so does nixpkgs-vet (`ci.nixpkgs-vet` with this commit as head and its parent as base).
- `nix-instantiate` of `python3Packages.torch` and `python3Packages.torch.tests.compileCpu` with `allowAliases = false; checkMeta = true;` succeeds on x86_64-linux and aarch64-linux, with and without `cudaSupport`.
- This change and https://github.com/NixOS/nixpkgs/pull/581462 both edit the `patches` list; I checked that they merge without conflicts in either order.

On aarch64-linux I built `python3Packages.torch` with the patch (without CUDA; the patch applies with no fuzz) and ran the same three checks on CPU. They fail against the base commit's torch exactly as on x86_64, and all pass with the patch.

The same upstream commit, applied to the torch that NVIDIA's NGC 26.09 and 26.10 containers are built from (pre-releases of 2.14 and 2.15 that also lack the fix), makes TorchBench's `tts_angular -d cuda -t train --torchdynamo inductor` pass. I ran that with both on an RTX 4090 and on a DGX Spark (GB10); without the commit, 26.10's fails with the error above on both. That was a different torch build, outside Nixpkgs.

### Not tested

- No CUDA build on aarch64-linux.
- Not built or run on aarch64-darwin. The patched code is pure Python and platform-independent.
- No `nixpkgs-review`.
- TorchBench isn't in Nixpkgs yet (https://github.com/NixOS/nixpkgs/pull/581212), so `tts_angular` itself didn't run against this package. The RAdam reproducer stands in for it.
- The wider test selection ran only against the x86_64 CPU build.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582373
base-commit: b83ec346f38cdfb28f96db49ad9000b324bae172
