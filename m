From: "szhekpisov" <szhekpisov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] diffyml: init at 1.7.0
Date: Fri, 26 Jun 2026 10:46:54 +0000
Message-ID: <535583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535583
X-GitHub-Login: szhekpisov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [diffyml](https://github.com/szhekpisov/diffyml) 1.7.0, a structural YAML diff tool written in Go (single runtime dependency, `go.yaml.in/yaml/v3`). It compares YAML semantically — understanding key ordering, list identity, multi-document YAML, and Kubernetes resources — and supports several CI-friendly output formats.

- Homepage: https://github.com/szhekpisov/diffyml
- Changelog: https://github.com/szhekpisov/diffyml/releases/tag/v1.7.0

### Packaging notes

- `excludedPackages` skips `bench/compare` and `doc/gen-cli-ref`, which are internal dev tools, so only the `diffyml` binary is installed.
- `preCheck` removes `test/`, which holds e2e (kind/kubectl) and repo-health suites that require network access and external tooling and are unsuitable for the sandbox. The upstream Go unit tests still run in `checkPhase`.
- Requires Go ≥ 1.26.4 (now on `master`).

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Upstream Go unit tests run during `checkPhase`.
- [ ] Ran `nixpkgs-review` on this PR. (No local Nix toolchain available; relying on ofborg.)
- [x] Tested basic functionality of all binary files — `result/bin/diffyml --version` reports `1.7.0`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking. (N/A — new leaf package.)
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module. (N/A)
  - [ ] Module update: when the change is significant. (N/A)
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## AI usage disclosure

This package was authored with AI assistance (Claude Code). I reviewed the derivation and verified the build, `checkPhase`, and `diffyml --version` in an `aarch64-linux` Nix sandbox (a `nixos/nix` container on an Apple Silicon host). I take responsibility for this contribution.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/535583
base-commit: 55cde3dcc128eb28ddb41a28a418ec105e249959
