From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.vllm: tidy dependencies
Date: Fri, 28 Aug 2026 23:07:38 +0000
Message-ID: <557539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557539
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Tidy inputs grouping
* Move `psutil` to unconditional dependencies instead of Linux only, so it works on Darwin (upstream it is in [common.txt](https://github.com/vllm-project/vllm/blob/v0.24.0/requirements/common.txt#L3))
* Move `amd-quark` to ROCm-only dependencies (upstream in [rocm.txt](https://github.com/vllm-project/vllm/blob/v0.24.0/requirements/rocm.txt#L24))
* Remove `gguf`. The support for the format has been moved to an optional plugin in vllm-project/vllm#39612 that we should package if we want to continue offering the feature
* Moved `xformers` to CUDA and ROCm only. The dependency was officially removed in vllm-project/vllm#29262. It only remains [without requirements for the Pixtral model](https://github.com/vllm-project/vllm/blob/v0.24.0/vllm/model_executor/models/pixtral.py#L89-L99), where with CPU support, it would erroneously be able to import `xformers` and crash because the `memory_efficient_attention` operation is not implemented for the CPU backend
* Remove `apache-tvm-ffi` for consistency with the current omission of `tilelang`. vLLM does not depend on it directly, its version is only pinned for compatibility with `tilelang`. If we decide to add `tilelang`, they could be both limited to CUDA and ROCm.
* Remove `tokenspeed-mla` from `pythonRemoveDeps`, ROCm does not depend on it (not in `rocm.txt`), it is unnecessary

Reducing the diff in #553128

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/557539
base-commit: c4b9bc05cf2f90d47ad15630e7678d4419605784
