From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gvisor: build with Bazel and install the sidecar binaries, 20261116.0 -> 20261130.0
Date: Thu, 03 Dec 2026 22:53:39 +0000
Message-ID: <597243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597243
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current gVisor package is broken, because as of 20261116.0, `--sidecar-usage-policy` is no longer accepted and the `go`-branch build does not build the sidecars, which are now required. While several of them are Go based and in theory could be made to work with the previous `buildGoModule` approach, three are freestanding C binaries, and therefore I have rewritten the package to use the same `bazel_9` build as upstream.

The toolchain and all build-time tools come from nixpkgs instead of Bazel.

`update.sh` was correspondingly rewritten to follow the standard release tags and update all relevant hashes and pins for Bazel.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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

## AI assistance disclosure

Claude Opus 5.5 in Claude Code helped substantially with patching upstream's Bazel configuration to work with native nixpkgs dependencies and wrote the new `package.nix` and all of the `nixpkgs-tools.BUILD.bazel` file.

I've reviewed all of the code myself and ran the relevant package/NixOS tests, as well as testing the new package in practice against our gVisor-based test suites at Synapdeck.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597243
base-commit: 65d1a6de7b79b9b3769ac99134e8e89b929b54d3
