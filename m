From: "sghng" <sghng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencode: 2.3.0 -> 2.3.2
Date: Wed, 18 Nov 2026 15:03:51 +0000
Message-ID: <589950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589950
X-GitHub-Login: sghng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `opencode` to 2.3.2. `opencode-desktop` inherits the updated version, source, and `node_modules` derivation.

Changelogs: https://github.com/anomalyco/opencode/releases/tag/v2.3.1 and https://github.com/anomalyco/opencode/releases/tag/v2.3.2
Diff: https://github.com/anomalyco/opencode/compare/v2.3.0...v2.3.2

**Darwin verification:** the aarch64-darwin `node_modules` `outputHash` (`sha256-s/PGE0dN3KoZEaF6x5oSmCx8MVh+TiQ45CquxNxHR8s=`) was obtained and verified by building `opencode` and `opencode-desktop` locally on aarch64-darwin from head `5f7c87f`. Note: an empty `outputHash` fails at eval time ("empty hash requires explicit hash algorithm"), so it was filled before any Darwin build could run. Local builder ran with `sandbox = false`; review-CI confirmation still welcome.

Automation disclosure: Hermes Agent (Kimi k3.1-pro) assisted with the change and this summary. `nix-update -u` updated the version, source hash, and Linux dependency hash. The builds and checks below were actually executed.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux (`opencode`, `opencode-desktop`, and `vimPlugins.opencode-nvim` built directly from the PR head)
  - [ ] aarch64-linux
  - [x] aarch64-darwin (`opencode` and `opencode-desktop` built locally from head `5f7c87f`; see "Darwin verification" above)
- Tested, as applicable:
  - [x] Basic CLI functionality: `opencode --version` and the desktop package's embedded `opencode-cli --version` both report 2.3.2.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - [x] Verified the installed `cli.json`, `config.json`, and `theme.json` parse, and the installed theme is byte-identical to the upstream 2.3.2 file.
- Additional test coverage: `opencode`'s `doInstallCheck` version check ran during its build, and all `vimPlugins.opencode-nvim` module require checks passed. No `passthru.tests`, global package tests, or NixOS tests are defined for these packages.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/589950
base-commit: 4893b184dce0e118ead3b43a95b638257009c120
