From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.torchaudio: use cu130 wheels to match torch
Date: Mon, 31 Aug 2026 10:28:25 +0000
Message-ID: <558343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558343
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #552969 with the branch rebased onto current master and the issue reconfirmed against the current package versions and wheel metadata.

`torchaudio-bin` fetches its x86_64-linux wheels from the cu128 index while `torch-bin` and `torchvision-bin` use cu130. torchaudio checks this at import time and refuses to load:

```
RuntimeError: Detected that PyTorch and TorchAudio were compiled with different CUDA versions.
PyTorch has CUDA version 13.0 whereas TorchAudio has CUDA version 12.8.
Please install the TorchAudio version that matches your PyTorch version.
```

The cause is one line: the torch and torchvision prefetch scripts use `linux_cuda_version="cu130"`, while torchaudio's script still uses cu128. Regenerating `binary-hashes.nix` therefore produced cu128 URLs even though that file warns that it must be updated together with `torch-bin`.

This changes the script to cu130 and updates the five `x86_64-linux-*` entries for torchaudio 2.11.0. The Darwin and aarch64-linux entries use the CPU bucket and remain unchanged.

With the default package set, the binary package chain does not reach the import check because `cuda-bindings` 12.9.7 does not satisfy torch's `cuda-bindings>=13.0.3` requirement. Overriding the top-level CUDA package set with `cudaPackages_13` reaches the CUDA mismatch.

The previous revision was verified on x86_64-linux with `cudaPackages_13`: torch 2.12.0+cu130, torchaudio 2.11.0+cu130, and torchvision 0.27.0+cu130 imported together, and a CUDA matrix multiplication ran on an NVIDIA RTX 3060.

The branch has since been rebased onto current master, where torch-bin is 2.12.1 and torchvision-bin is 0.27.1. For the rebased revision, Nix evaluation confirms that master selects the cu128 torchaudio wheel while this change selects the existing cu130 wheel. Nix parsing, `nixfmt --check`, and `git diff --check` pass; CI will retest the rebased revision.

Assisted-by: Claude Code (claude-opus-5). I reviewed this description and take responsibility for it.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/558343
base-commit: ed57fecfa1e39b81112fcfabc8e5de6869c1c257
