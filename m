From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv-linux: accept an independent Coreutils bootstrap seed
Date: Fri, 27 Nov 2026 07:29:51 +0000
Message-ID: <593998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593998
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This draft adds an opt-in Linux stdenv configuration for an independently supplied, static Coreutils seed on x86_64 and i686. It carries the selected seed from minimal bootstrap through the final stdenv. The full Coreutils attribute and bootstrap OpenSSL use the seed. The prefixed attribute builds uutils with the existing `g` prefix. The default remains unchanged.

[#439351](https://github.com/NixOS/nixpkgs/pull/439351) adds a custom stdenv that selects uutils after bootstrap. This draft addresses the earlier bootstrap stages.

Evaluation against master `013da27ec1c1` produced identical stock derivation paths for stdenv, Coreutils and systemd with the option unset. With both uutils 0.12.0 musl seeds configured, each x86 stdenv evaluated and selected its corresponding seed. Neither stdenv derivation graph contained a GNU Coreutils output by name. Native systemd and prefixed uutils also evaluated with no such outputs in their derivation graphs.

A cold build is pending. Review is requested on the seed trust model and on access to an isolated builder for both x86 architectures. The upstream release seeds used for evaluation lack `chcon`, `runcon` and `stdbuf`. A clean builder should check the command surface used during bootstrap and trace Coreutils invocations in addition to inspecting the derivation graph. The release binaries are experimental inputs and are supplied by the caller.

OpenAI Codex (GPT-6) assisted with the patch, evaluation and this draft description.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/593998
base-commit: a364c84969f4619b47052d70e265871f399494ee
