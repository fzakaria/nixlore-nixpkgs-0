From: "sghng" <sghng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencode: 2.2.6 -> 2.3.0
Date: Fri, 13 Nov 2026 18:02:38 +0000
Message-ID: <587786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587786
X-GitHub-Login: sghng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `opencode` to 2.3.0 and follows the theme schema relocation to `services/site/public/v1/docs/theme.json`. `opencode-desktop` inherits the updated version, source, and `node_modules` derivation.

Changelog: https://github.com/anomalyco/opencode/releases/tag/v2.3.0
Diff: https://github.com/anomalyco/opencode/compare/v2.2.6...v2.3.0
Resolves #587778.

**Darwin verification:** review CI on the previous head supplied the Darwin `node_modules` fixed-output hash `sha256-LVqM4EJpSYmAFOJpyXwj0YySJx/ip2aXR8SrufVOHtE=`. Both packages were then built locally on aarch64-darwin from PR head `0208cdf`: the fixed-output hash matched, `opencode --version` and the desktop package's embedded `opencode-cli --version` report 2.3.0, the installed `cli.json`/`config.json`/`theme.json` parse, `theme.json` is byte-identical to the upstream v2.3.0 file, and `codesign --verify --deep --strict` passes on `OpenCode.app`. The local builder ran with `sandbox = false`, so a sandboxed review-CI confirmation is still welcome.

Automation disclosure: Hermes Agent (Kimi k3.1-pro) assisted with the change and this summary. `nix-update -u` updated the version, source hash, and Linux dependency hash; review CI supplied the Darwin dependency hash. The builds and checks below were actually executed.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux (`opencode`, `opencode-desktop`, and `vimPlugins.opencode-nvim` through local `nixpkgs-review`; both OpenCode packages also passed review CI)
  - [x] aarch64-linux (`opencode` and `opencode-desktop` through review CI)
  - [x] aarch64-darwin (`opencode` and `opencode-desktop` built locally from PR head `0208cdf` and smoke-tested; see "Darwin verification" above)
- Tested, as applicable:
  - [x] Basic functionality of the binary files: `opencode --version` and the desktop package's embedded `opencode-cli --version` report 2.3.0; the GUI launcher was started under Xvfb with `--disable-gpu`, and its local DevTools endpoint reported an `OpenCode` page.
  - [x] Ran `nixpkgs-review` on this PR: `nixpkgs-review pr 587786 --no-shell --systems x86_64-linux --eval local --checkout commit --print-result` built all three packages successfully.
  - [x] Verified the installed JSON schemas parse and the installed theme is byte-identical to the upstream 2.3.0 file.
- Additional test coverage: both derivations' `doInstallCheck` version checks ran during their builds. No `passthru.tests`, global package tests, or NixOS tests are defined for these packages.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/587786
base-commit: b2a4f8fbde007812db146865c78ce6bf19a87294
