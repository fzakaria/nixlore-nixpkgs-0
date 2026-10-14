From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cudaPackages.cudnn_jit: init at 9.27.0.42
Date: Wed, 14 Oct 2026 19:09:35 +0000
Message-ID: <574104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574104
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[cuDNN JIT](https://docs.nvidia.com/deeplearning/cudnn/latest/developer/graph-api.html#cudnn-jit) is a smaller configuration of cuDNN with only the runtime fusion engines. It's in the cuDNN manifest as `cudnn_jit`.

It substitutes for `cudnn`: the libraries share sonames and headers, and cuDNN picks the JIT configuration when only these are present. Consumers opt in with `cudnn = cudaPackages.cudnn_jit`. It requires compute capability 8.0 or newer.

`passthru.gpuCheck` runs the cudnn-frontend samples within JIT's scope, without the two that need precompiled engines.

## Testing

- Builds on aarch64-linux and x86_64-linux with CUDA 12.9 and 13.4.
- `gpuCheck` on a GB10 (SM 12.1), CUDA 12.9 and 13.4: 48 passed and 20 skipped of 68 test cases, the same as full `cudnn`.
- `gpuCheck` on an RTX 4090 (SM 8.9, x86_64-linux), CUDA 12.9 and 13.4: 41 passed and 27 skipped of 68 test cases (769/769 assertions).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574104
base-commit: bee34696c780fc81f0558eb69d3ddb86b5c4a421
