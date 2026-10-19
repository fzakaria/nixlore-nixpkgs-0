From: "jonasdedden-bfl" <jonasdedden-bfl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kubelogin: 0.2.14 -> 0.2.21
Date: Mon, 19 Oct 2026 13:12:19 +0000
Message-ID: <575995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575995
X-GitHub-Login: jonasdedden-bfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Azure/kubelogin/releases (v0.2.15 – v0.2.21)

- Since v0.2.15 the repo contains `hack/changelog-generator`, which is its own Go module (own `go.mod`); building all sub-packages fails with `main module (github.com/Azure/kubelogin) does not contain package github.com/Azure/kubelogin/hack/changelog-generator`. Set `subPackages = [ "." ]` so only the CLI is built.
- Switched `sha256 =` to `hash =` in `fetchFromGitHub`.
- `disable-nix-incompatible-test.patch` still applies; tests pass.
- `passthru.tests.version` passes (`kubelogin --version` reports `v0.2.21`); shell completions are still generated.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

**AI disclosure:** this change and this description were prepared with Claude Code (claude-opus-5-5): finding the new versions, computing hashes, building on aarch64-darwin and drafting the text. The commit carries an `Assisted-by:` trailer. Opened as a draft until I've reviewed it myself.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575995
base-commit: b501b3774725275375077eb5babd38ed4a688a94
