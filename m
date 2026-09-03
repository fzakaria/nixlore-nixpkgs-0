From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zvec-grep: init at 0.2.0
Date: Thu, 03 Sep 2026 08:48:56 +0000
Message-ID: <559437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559437
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add zvec-grep 0.2.0, a local-first hybrid workspace search CLI.

The upstream npm distribution bundles native Node addons for zvec, ONNX Runtime, llama.cpp, sharp, and reflink. Node.js already provides the compiler runtime libraries, while the bundled shared-library dependencies use `$ORIGIN`, so this derivation does not need `autoPatchelfHook`. The package is still marked with `binaryNativeCode` source provenance because these native binaries are distributed by npm.

The CUDA postinstall download is disabled so the dependency installation remains offline; the CPU runtime is bundled and CUDA is optional.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR; it is not available in the local environment.
- [x] Tested basic functionality of the CLI and all x86_64 native modules bundled by the package.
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

AI assistance was used for research, implementation, and verification; the commit includes the required `Assisted-by: OpenAI Codex (GPT-5)` trailer. The contribution is submitted as a draft for responsible-person review.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/559437
base-commit: bce5e520d5f0b34448f4d49466f4ade2ebdb038a
