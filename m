From: "asiantuntija" <asiantuntija@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] goose-cli, goose-desktop: 1.55.0 -> 1.57.0
Date: Sun, 25 Oct 2026 07:34:56 +0000
Message-ID: <578652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578652
X-GitHub-Login: asiantuntija
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps both goose packages from 1.55.0 to 1.56.0.

Changelog: https://github.com/aaif-goose/goose/releases/tag/v1.56.0

**goose-cli**
- new src tarball hash + `cargoHash`.
- upstream replaced the vendored PCTX/v8 code-mode runtime with the Boa JavaScript engine ([#12952](https://github.com/aaif-goose/goose/pull/12952)), so the `v8` and `pctx_*` crates are gone from `Cargo.lock`. The `librusty_v8` argument, `RUSTY_V8_ARCHIVE` and the now unreferenced `librusty_v8.nix` / `fetchers.nix` are dropped as dead weight. That also removes a `binaryNativeCode` `fetchurl` from the `x86_64-linux`, `aarch64-linux` and `aarch64-darwin` evaluation paths, together with the per-release chore of refreshing its version and three platform hashes. Packages that still need v8 (codex, brioche, mistral-vibe) keep their own private copy of the fetcher.
- `cmake` is kept: it is still required by `aws-lc-sys`, `llama-cpp-sys-2` and `zstd-sys`.

**goose-desktop**
- the version and src are inherited from `goose-cli`, so only the `pnpmDeps` hash is updated.

Verified on NixOS x86_64-linux: `nixpkgs-review` builds both packages; `goose --version` reports 1.56.0; the desktop's `passthru.tests.smoke` passes; the 1.56.0 desktop was launched on native Wayland and renders its UI (window class `goose`). The binary links `boa_engine` and contains no `rusty_v8` symbols, and `ldd` reports no missing deps. `aarch64-linux` and `aarch64-darwin` were only evaluated, not built.

**AI disclosure (per the automation/AI policy):** the package.nix changes, their verification, and this summary were produced with the assistance of the LLM-based agent `goose` (AAIF) running the `Qwen3.8 Flash Next` model. The submitter reviewed the diff, the build/test results, and this description before submission; the commits carry an `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578652
base-commit: 2649abdbd13ef9c2daa0f943a32094ac64f3b263
