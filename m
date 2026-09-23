From: "ytausch" <ytausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] octo-sts: init at 0.12.0
Date: Wed, 23 Sep 2026 15:32:21 +0000
Message-ID: <566237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566237
X-GitHub-Login: ytausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [octo-sts](https://github.com/octo-sts/app), a GitHub App that acts as a Security Token Service (STS) for the GitHub API, letting OIDC-capable workloads federate into short-lived GitHub tokens instead of using PATs.

Mirrors what upstream ships as container images (`ko build ./cmd/app` and `./cmd/webhook` in `.github/workflows/container.yaml`):

- `bin/octo-sts` (from `cmd/app`), the STS service
- `bin/octo-sts-webhook` (from `cmd/webhook`), the policy-validation webhook

Notes:
- Upstream requires Go 1.27, so this uses `buildGoLatestModule`.
- The full upstream test suite runs; only `TestCompile` (`pkg/maxsize`) is skipped because it fetches OIDC discovery documents over the network.
- `__darwinAllowLocalNetworking` is needed because some tests use `httptest` servers.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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

Assisted-by: Claude Code (Claude Opus 5.5). The package and this PR description were drafted with AI assistance.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566237
base-commit: 20e76755c8383ac12ff6ebb58c303951f76d9840
