From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/mesh-llm: init module
Date: Fri, 30 Oct 2026 23:26:47 +0000
Message-ID: <581183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581183
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `services.mesh-llm` to run a MeshLLM node as a NixOS system service, building on the `mesh-llm` package that's been on master since #571722.

Under the hood, it runs hardened with `DynamicUser`, gets GPU access via `render`/`video` (plus `nvidia-smi` when NVIDIA is on), and generates `config.toml` from `settings` via RFC 42 with runtime downloads disabled by default. Secrets go through `environmentFiles` and systemd credentials for `ownerKeyFile` and `joinTokenFile` so the files stay root-only (rotating a token just needs a service restart), while the GPU backend follows `nixpkgs.config` with Vulkan available via override.

Tested via an x86_64 VM test alongside a control run confirming the old token route fails. Skipped an aarch64 VM test since GitHub's ARM runners don't have KVM.

VM test: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/44631710768
control: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/44631787396

Written with assistance from Claude Code (claude-opus-5-5) and Antigravity (Gemini 4 Carbon)
I have reviewed, understood, and tested all changes

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581183
base-commit: 9184bda47c0b8b75012613b3783084fd58283fd4
