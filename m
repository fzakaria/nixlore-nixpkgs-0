From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.vllm: 0.10.1.1 -> 0.10.2
Date: Wed, 01 Oct 2025 12:40:44 +0000
Message-ID: <447722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447722
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notably adds Python 3.13 support (see https://github.com/vllm-project/vllm/pull/13164) among many other things (https://github.com/vllm-project/vllm/releases/tag/v0.10.2).

Supersedes existing PR #442802 from @r-ryantm.

Python 3.13 support is also needed for vLLM to appear in the builds on the new (and fantastic initiative, btw) [nixos-cuda](https://github.com/nixos-cuda) [Hydra](https://hydra.nixos-cuda.org/), configured by @GaetanLepage.

For reference I share part of my engineer's log re: the nixos-cuda builder herein:
The new [hydra.nixos-cuda.org](https://hydra.nixos-cuda.org/) instance is building the [cuda-packages jobset](https://hydra.nixos-cuda.org/jobset/cuda/cuda-packages/evals), which is defined by [`release-cuda.nix`](https://github.com/NixOS/nixpkgs/blob/db8556be0060cd2f57e58010f95b710b0f4021c7/pkgs/top-level/release-cuda.nix#L168). While `python3Packages.vllm` is explicitly listed in that file, it doesn't appear in any evaluation results.

This is because vLLM is being filtered out during the evaluation phase:
1. The nixpkgs revision being evaluated defaults to Python 3.13 (as of writing, [eval 53](https://hydra.nixos-cuda.org/eval/53) uses [`b6f6c61`](https://github.com/NixOS/nixpkgs/commit/b6f6c613838dd776620c34e8f15fe4d8a9cdf9c0), see below)
2. Our Nixpkgs derivation currently has vLLM 0.10.1.1 with [`disabled = pythonAtLeast "3.13";`](https://github.com/NixOS/nixpkgs/blob/a77b87719ff11d3d7ea2439c406361b6b0c4c56a/pkgs/development/python-modules/vllm/default.nix#L273) in its package definition
3. This causes evaluation to fail with: `error: vllm-0.10.1.1 not supported for interpreter python3.13`

To check which nixpkgs revision the new nixos-cuda Hydra is currently using:
```console
[daniel@laptop:~]$ # Get the nixpkgs revision used in the latest evaluation (53; as above)
curl -sH "Accept: application/json" https://hydra.nixos-cuda.org/eval/53 | \
  jq -r '.jobsetevalinputs.nixpkgs.revision'
b6f6c613838dd776620c34e8f15fe4d8a9cdf9c0
```
To reproduce the evaluation failure:
```console
[daniel@laptop:~]$ # This will fail with the Python 3.13 error
nix-instantiate --eval --expr '
  let
    pkgs = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/b6f6c613838dd776620c34e8f15fe4d8a9cdf9c0.tar.gz") {
      config = {
        allowUnfree = true;
        cudaSupport = true;
        inHydra = true;
        allowAliases = false;
      };
    };
  in
    pkgs.python3Packages.vllm.drvPath
'
error:
       … while evaluating the attribute 'python3Packages.vllm.drvPath'
         at /nix/store/w2l3qlg0bvkhiy34dkgdmhwq68qk1y8f-source/lib/customisation.nix:429:7:
          428|     // {
          429|       drvPath =
             |       ^
          430|         assert condition;

       … while evaluating the attribute 'drvPath'
         at /nix/store/w2l3qlg0bvkhiy34dkgdmhwq68qk1y8f-source/lib/customisation.nix:429:7:
          428|     // {
          429|       drvPath =
             |       ^
          430|         assert condition;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: vllm-0.10.1.1 not supported for interpreter python3.13
```
And to verify vLLM is missing from the evaluation:
```console
[daniel@laptop:~]$ # Check which python3Packages are actually in the latest evaluation
curl -sH "Accept: application/json" https://hydra.nixos-cuda.org/eval/53/builds | \
  jq -r 'to_entries[] | .value.job' | grep python3Packages | sort
python3Packages.cupy.x86_64-linux
python3Packages.faiss.x86_64-linux
python3Packages.faster-whisper.x86_64-linux
python3Packages.flashinfer.x86_64-linux
python3Packages.flax.x86_64-linux
python3Packages.gpt-2-simple.x86_64-linux
python3Packages.grad-cam.x86_64-linux
python3Packages.jaxlib.x86_64-linux
python3Packages.jax.x86_64-linux
python3Packages.keras.x86_64-linux
python3Packages.kornia.x86_64-linux
python3Packages.mmcv.x86_64-linux
python3Packages.mxnet.x86_64-linux
python3Packages.numpy.x86_64-linux
python3Packages.onnx.x86_64-linux
python3Packages.openai-whisper.x86_64-linux
python3Packages.opencv4.x86_64-linux
python3Packages.opensfm.x86_64-linux
python3Packages.pycuda.x86_64-linux
python3Packages.pyrealsense2WithCuda.x86_64-linux
python3Packages.pytorch-lightning.x86_64-linux
python3Packages.scikit-image.x86_64-linux
python3Packages.scikit-learn.x86_64-linux
python3Packages.scipy.x86_64-linux
python3Packages.spacy-transformers.x86_64-linux
python3Packages.tensorflow.x86_64-linux
python3Packages.tesserocr.x86_64-linux
python3Packages.tiny-cuda-nn.x86_64-linux
python3Packages.torchaudio.x86_64-linux
python3Packages.torchvision.x86_64-linux
python3Packages.torch.x86_64-linux
python3Packages.transformers.x86_64-linux
python3Packages.triton.x86_64-linux
python3Packages.ttstokenizer.x86_64-linux
python3Packages.vidstab.x86_64-linux
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/447722
base-commit: 91bdb74cffb8a816fb338612b8462a121d1400d7
