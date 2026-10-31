From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.torchbenchmark: init at 0-unstable-2026-03-06
Date: Sat, 31 Oct 2026 00:55:54 +0000
Message-ID: <581212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581212
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [TorchBench](https://github.com/pytorch/benchmark), PyTorch's benchmark suite. It is a set of about 100 models plus the harness that runs them (`run.py`, `run_benchmark.py` and the userbenchmarks).

## Version

TorchBench has no releases or tags, and its `setup.py` has said `0.1` for years. PyTorch pins the TorchBench commit its CI runs against in `.ci/docker/ci_commit_pins/torchbench.txt`. For both v2.14.0 and v2.14.1 that pin is [`0fff8bf`](https://github.com/pytorch/benchmark/commit/0fff8bf35400ec7b733d5080628fc79551205e36) ([pin at v2.14.1](https://github.com/pytorch/pytorch/blob/v2.14.1/.ci/docker/ci_commit_pins/torchbench.txt)). That commit pairs with our `torch` 2.14.1, so it is the one packaged here. `passthru.updateScript` follows the same pin for whatever `torch.version` is, rather than `main`. It reads the pin and calls `update-source-version --rev`.

## Naming

- Upstream's distribution name is `torchbench`. On PyPI that name belongs to an unrelated project, which Nixpkgs already ships as `python3Packages.torchbench` (paperswithcode/sotabench).
- So the distribution is renamed in `setup.py` to its import name, `torchbenchmark`. The attribute and `pname` use the same name. This satisfies `pythonMetadataCheckHook`, and `pythonCatchConflictsHook` no longer sees two different `torchbench` dists if both packages end up in one environment.
- PyPI's `torchbenchmark` name is also taken, by a dormant unrelated project ([vibhatha/torchbenchmark](https://github.com/vibhatha/torchbenchmark), 0.0.7). Nixpkgs doesn't package it.

## Scope

The whole tree is installed: `torchbenchmark` (every model's source) and `userbenchmark`. `run.py` and `run_benchmark.py` are installed as `torchbench-run` and `torchbench-run-benchmark`.

Upstream's `install.py` is not used, and can't run here. It pip-installs each model's requirements, patches third-party packages in `site-packages` (fastNLP, effdet, pycocotools), and downloads input tarballs from S3 into the package directory. So:

- **Dependencies**: the harness dependencies from upstream's `requirements.txt` that the harness and the core model frameworks import: `torch`, `torchvision`, `timm`, `numpy`, `pyyaml`, `psutil`, `py-cpuinfo`, `distro`, and `numba` with `nvidia-ml-py` for the GPU model analyzer. `transformers` is in `optional-dependencies.huggingface`.
- **Models checked in the sandbox (19)**: models that need neither the network nor downloaded inputs: `BERT_pytorch`, `dcgan`, `functorch_dp_cifar10`, `hf_Bert`, `hf_BigBird`, `hf_Reformer`, `hf_Whisper`, `lennard_jones`, `llama`, `maml`, `microbench_unbacked_tolist_sum`, `nanogpt`, `nvidia_deeprecommender`, `phlippe_resnet`, `pyhpc_equation_of_state`, `pyhpc_isoneutral_mixing`, `pyhpc_turbulent_kinetic_energy`, `timm_vovnet`, `tts_angular`.
- **Models that download at runtime**: the torchvision models (`resnet50`, `alexnet`, ...), most `timm_*` models and most `hf_*` models download pretrained weights or configs on first use. They work with network access; I ran `resnet50`, `timm_resnest`, `hf_GPT2` and `hf_T5` in eval mode on the CPU outside the sandbox.
- **Not supported**:
  - Models whose inputs come from S3 at install time: `Background_Matting`, `yolov3`, `tacotron2`, `vision_maskrcnn`, `pytorch_stargan`, `LearningToPaint`, `pytorch_CycleGAN_and_pix2pix`, `Super_SloMo`, `speech_transformer`, `sam`, `drq`, `maml_omniglot`, `functorch_maml_omniglot`.
  - Models whose dependencies aren't in Nixpkgs, or are broken there: `detectron2_*`, `fastNLP_Bert`, `opacus_cifar10`, `torch_multimodal_clip`, `sam_fast`, `doctr_*`, `timm_efficientdet` (needs patched effdet/pycocotools), `basic_gnn_*` (`torchbenchmark.util.framework.gnn` imports the repository-root `utils` package, which is install-only, when the module loads).
  - Their inputs (`https://ossci-datasets.s3.amazonaws.com/torchbench/...`) aren't versioned or locked, so they can't be fixed-output fetches; these models stay unsupported.

## Source changes (all in `postPatch`)

Apart from the rename, these are all proposed upstream in https://github.com/pytorch/benchmark/pull/2716 (open, one commit per fix); each `postPatch` comment links its commit. On that PR's branch with only the rename applied, this package's checkPhase gives 88 passed, 11 skipped, 0 failed on x86_64-linux (with and without `cudaSupport`), and its gpuCheck passes on the RTX 4090.


- `setup.py`: rename the distribution (see above). Use `find_namespace_packages` and `package_data`, so model subdirectories without `__init__.py`, `metadata.yaml` and the other data files are installed. Upstream's `pip install .` drops them.
- `torchbenchmark/__init__.py` imports `utils` from the directory above the package. That directory is the repository root in a checkout, but `site-packages` once installed. It now imports the identical `get_pkg_versions` from `torchbenchmark.util.env_check`.
- `torchdynamo.py` used `distutils.util.strtobool`. distutils left the standard library in Python 3.12, so this only imports through setuptools' shim. It now uses `torchbenchmark.str_to_bool`.
- `huggingface/basic_configs.py` does `exec("from transformers import X")` and then `eval("X(...)")` inside a function. Since Python 3.13 ([PEP 667](https://peps.python.org/pep-0667/)), that raises `NameError` for every basic HF model. It now evaluates in an explicit namespace.
- The model analyzer's cores-per-SM table stops at Hopper, so every Blackwell GPU was skipped with "No GPU found". Added CC 10.0, 10.1, 10.3, 10.7, 11.0, 12.0 and 12.1, following NVIDIA's [cuda-samples `helper_cuda.h`](https://github.com/NVIDIA/cuda-samples/blob/5443602d89ed99aede2e4b7bf329daddeadb320e/Common/helper_cuda.h#L674-L680).
- Userbenchmark results go to `$PWD/.userbenchmark` instead of next to the installed package. Upstream keeps its location when writable and falls back to the working directory otherwise; in the store it never is writable.

Once the upstream PR is merged and PyTorch's pin moves past it, the `postPatch` shrinks to the rename.

## Tests

- `checkPhase` (CPU, sandbox) runs upstream's worker tests (`torchbenchmark/_components/test`, 23 tests). It also runs upstream's `test.py` (`example`/`train`/`eval`/`check_device`) for the 19 offline models listed above.
- `passthru.gpuCheck` (`requiredSystemFeatures = [ "cuda" ]`):
  - `torchbench-run` runs `hf_Bert` and `timm_vovnet` in train and eval mode.
  - `torchbench-run` runs `nanogpt` eval with `--torchdynamo inductor`.
  - `torchbench-run-benchmark test_bench --accuracy` runs `phlippe_resnet` and `nanogpt` in train and eval mode, and the check asserts that every result is `pass`. `test_bench` records errors as metric values and still exits 0, so the check reads its JSON. Its default latency/memory mode reads GPU memory through NVML. NVML returns `NotSupported` for `nvmlDeviceGetMemoryInfo` on GPUs with unified memory, such as GB10. So the check uses accuracy mode, and the latency path is still covered by the `torchbench-run` runs (those use the `torch` memory backend).

Results, on the previous base (`7f1e5199`, 2026-10-30). After rebasing onto `c0fee560` (2026-11-09), the x86_64-linux default build was rebuilt and its checkPhase again gave 88 passed, 11 skipped, 0 failed; evaluation was rechecked as below.

| Platform | Config | checkPhase |
| --- | --- | --- |
| x86_64-linux | default | 88 passed, 11 skipped, 0 failed |
| x86_64-linux | `cudaSupport`, `cudaCapabilities = [ "8.9" ]` | 88 passed, 11 skipped, 0 failed |
| aarch64-linux | default | 88 passed, 11 skipped, 0 failed |
| aarch64-linux | `cudaSupport`, `cudaCapabilities = [ "12.1a" ]` | 88 passed, 11 skipped, 0 failed |

The 88 passes are 23 worker tests and 65 `test.py` tests. All 11 skips are upstream's own: 4 by model metadata, and 7 `NotImplementedError` (train or `check_device` is not implemented for that model on CPU).

| GPU | gpuCheck |
| --- | --- |
| RTX 4090 (x86_64-linux, 8.9), in the sandbox | passed: 4 `torchbench-run` runs, 1 inductor run, 4/4 `test_bench` accuracy `pass` |
| GB10 (aarch64-linux, 12.1a), outside the sandbox via `nixglhost` | passed: same runs, 4/4 `pass` |

Also checked:

- Evaluation with `allowAliases = false; checkMeta = true;` for both platforms, with and without `cudaSupport`.
- `nix-build ci -A fmt.check` and `nixpkgs-vet` against master.
- The update script, run through `maintainers/scripts/update.nix`. Starting from a stale rev, it restores the pinned rev, version and hash exactly.

## Not tested

- Models that need network access, apart from the four run by hand above.
- darwin. torch on darwin isn't covered by this PR's testing.
- Distributed userbenchmarks (`ddp_experiments`, `distributed`; these need `submitit`), DCGM metrics, and `test_bench`'s default latency/memory mode on GB10 (NVML limitation, see above).
- `nixpkgs-review` (not run).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. Written with Claude Code; the commit carries an `Assisted-by` trailer.
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`. (`passthru.gpuCheck`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/581212
base-commit: df38a195cc22077cd29aac4bae8f29f8845d8599
