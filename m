From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.torchaudio: use cu130 wheels to match torch
Date: Sat, 15 Aug 2026 12:51:28 +0000
Message-ID: <552969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552969
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`torchaudio-bin` fetches its x86_64-linux wheels from the cu128 index while `torch-bin` and `torchvision-bin` are on cu130. torchaudio checks this at import time and refuses to load:
```
RuntimeError: Detected that PyTorch and TorchAudio were compiled with different CUDA versions.
PyTorch has CUDA version 13.0 whereas TorchAudio has CUDA version 12.8.
Please install the TorchAudio version that matches your PyTorch version.
```
The cause is one line: `torch/bin/prefetch.sh` and `torchvision/prefetch.sh` moved to `linux_cuda_version="cu130"` and torchaudio's did not, so the next regeneration of `binary-hashes.nix` produced cu128 URLs. `binary-hashes.nix` opens with `# Warning: Need to update at the same time as torch-bin`, which is exactly the invariant that slipped.

This fixes the script and regenerates the five `x86_64-linux-*` entries for 2.11.0 with it. The darwin and aarch64-linux entries come from the cpu bucket and are byte-identical to the ones already in the tree, which is also the check that the rerun was faithful.

Why CI did not catch it, despite `pythonImportsCheck = [ "torchaudio" ]` and no `hydraPlatforms` exclusion on this package: with the default `cudaPackages` (12.9) the whole `-bin` chain refuses to evaluate, because `torch/bin/default.nix` raises `torch.unsupported-cuda-version` demanding `cuda-bindings>=13.0.3`. The import check therefore never runs, and only someone who follows that message and overrides `cudaPackages` to 13 reaches the mismatch. #488766 would make this reachable by default.

Verified on x86_64-linux with `cudaPackages = cudaPackages_13`: `torch 2.12.0+cu130`, `torchaudio 2.11.0+cu130` and `torchvision 0.27.0+cu130` import together and a CUDA matmul runs on the GPU.

*Assisted-by: Claude Code (claude-opus-5). The commands above were run on my own machine and I have reviewed the report.*

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/552969
base-commit: 2ef96b340a8d429cab55b4f76354390a1abba24f
