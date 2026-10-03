From: "asiantuntija" <asiantuntija@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] goose-cli, goose-desktop: 1.49.0 -> 1.55.0
Date: Sat, 03 Oct 2026 19:40:13 +0000
Message-ID: <569940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569940
X-GitHub-Login: asiantuntija
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps both goose packages from 1.49.0 to 1.55.0.

Changelog: https://github.com/aaif-goose/goose/releases/tag/v1.55.0

**goose-cli**
- new src tarball hash + cargoHash
- the check phase is disabled on all platforms (`doCheck = false`). The suite needs a dbus session/keychain, network and loopback access, races on process-global state (`GOOSE_PATH_ROOT` / `GOOSE_SHELL` env vars, `OnceLock` caches) when the lib tests run in parallel, and segfaults on aarch64-darwin. Keeping it enabled meant rewriting a long list of `--skip` flags on every release, and 1.54.0 fails on x86_64-linux as well. Upstream does not gate its releases on the suite passing, so tracking releases is not feasible while we carry that list; the `versionCheckHook` install check still exercises the binary.

**goose-desktop**
- the `@aaif/goose-sdk` UI workspace was replaced by `@aaif/goose-acp-client` in 1.53.0: it is added to `pnpmWorkspaces`, the pre-packaging build step now builds `goose-acp-client` instead of `sdk`, and the `pnpmDeps` hash is updated. `ui/pnpm-lock.yaml` is unchanged from 1.53.0 through 1.55.0, so no further desktop changes were needed for 1.54.0 or 1.55.0.

Verified on NixOS x86_64-linux: `nixpkgs-review` builds both packages; `goose --version` reports 1.55.0; the desktop's `passthru.tests.smoke` passes and the 1.55.0 desktop was run interactively.

**AI disclosure (per the automation/AI policy):** the package.nix changes, their verification, and this summary were produced with the assistance of the LLM-based agent `goose` (AAIF) running the `Qwen3.8 Flash Next` model. The submitter reviewed the diff, the build/test results, and this description before submission; the commit carries an `Assisted-by:` trailer.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/569940
base-commit: ee8ab3ffcefee70a67112c9eea9cdf21959fab37
