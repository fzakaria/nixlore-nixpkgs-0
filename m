From: "tvi" <tvi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] envoy: enable aarch64-darwin
Date: Sat, 10 Oct 2026 16:21:29 +0000
Message-ID: <572537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572537
X-GitHub-Login: tvi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable Envoy on `aarch64-darwin`, keeping the default Wasmtime runtime and extensions.

Use Darwin C++/Rust toolchains and the Nix tool PATH, restrict Linux dependencies and linker options to Linux, and set the deployment target for both target and host tools. Work around Abseil's module-map issue with Nix Clang on ARM. Add the Darwin dependency hash, normalize temporary build paths in generated metadata, and keep Bazel's dependency sync within the build directory.

Add native version and HTTP proxy tests, and retain the existing NixOS tests on Linux.

Validation:

- Full native Darwin compilation, version output, configuration validation and an HTTP request through Envoy passed under `nixpkgs-review`, using the PR merged into current upstream `master`.
- The normalized dependency hash was verified with a fresh fetch. The dependency store-reference test also passed under `nixpkgs-review`.
- Both existing Linux derivations evaluated successfully. Linux builds and NixOS tests have not been run.
- Nix formatting, Python lint/format checks and `git diff --check` passed.

This remains a draft pending Linux validation and full contributor review.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572537 --systems aarch64-darwin --tests --no-shell --print-result --eval local --num-eval-workers 2 --option cores 16 --option max-jobs 2 --build-graph nix --no-pr-info`\
Commit: `1de4f54e7f471a2024aa2832caf803d97f00db3b`

Checkout: merge commit `2130d471a4efb2fab7c10cff1506a118b69f9e20` against `master` (`fa7678c95d0341d131da82885b8abde7279f03e7`).

---

### `aarch64-darwin`

  ✅ 3 tests built:

- envoy.tests.deps-store-free
- envoy.tests.version
- envoy.tests.proxy

  ✅ 1 package built:

- envoy

## Things done

- Built on platform (see validation scope above):
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests` (Darwin version, proxy and dependency store-reference tests; see validation scope above).
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and core functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of the Envoy binary.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy] (full contributor review pending before marking ready).

AI disclosure: Codex (GPT-6) assisted with the code, test implementation, commit message and this PR description, and ran `nixpkgs-review` and the Nix, Bazel, formatting and lint checks described above. The commit includes an `Assisted-by` trailer.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/572537
base-commit: fa7678c95d0341d131da82885b8abde7279f03e7
