From: "AIBlizzard" <AIBlizzard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] apollo: init at 0.5.1
Date: Mon, 07 Sep 2026 09:28:57 +0000
Message-ID: <560817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560817
X-GitHub-Login: AIBlizzard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add **Apollo** 0.5.1, a self-hosted game stream host for Moonlight, Artemis and
Hestia clients. It is a maintained fork of Sunshine with its own low-latency
KMS/DRM capture path, so it is a distinct package rather than a duplicate of
`sunshine`. Homepage: https://github.com/MrOz59/Hermes (GPL-3.0-only).

Adds:
- `pkgs.apollo` (CUDA off by default), auto-discovered via by-name.
- `pkgs.apollo-cuda`: NVIDIA variant (NVENC hardware encoding + NvFBC
  zero-copy frame capture), using the same `cudaSupport` idiom as `sunshine`,
  `btop` and `colmap`.
- `services.apollo` NixOS module (user service, udev rules, uinput, avahi,
  optional firewall ports and a `cap_sys_admin` wrapper for DRM/KMS capture).
- `nixos/tests/apollo.nix`: a NixOS module test, exposed as
  `apollo.passthru.tests.apollo`.

Built and tested on x86_64-linux (`nix build nixpkgs#apollo`; `bin/apollo
--help` runs; the NixOS module test passes in a KVM VM). The CUDA variant
builds with `allowUnfree`. All Nix files pass `nixfmt`.

This contribution was prepared with the assistance of an LLM-based tool (Hermes
Agent by Nous Research, model Qwen 3.8). The accountable human reviewer
(NCBlizzard) reviewed every change and verified the builds and the module test
before submission, per the automation/AI policy.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/560817
base-commit: 496ad958a0a2f2c1e55edff7a8a4e597da49e029
