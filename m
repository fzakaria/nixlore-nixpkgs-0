From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ipatool: 2.7.0 -> 2.8.0
Date: Mon, 09 Nov 2026 06:03:43 +0000
Message-ID: <585276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585276
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/majd/ipatool/releases/tag/v2.8.0: the new release restores App Store authentication locally, uses current store request user agents, uses Apple frameworks for store operations, adds macOS 27 / arm64 SAP support, allows redownloads of delisted iOS apps, accepts legacy iOS packages, adds an `mcp` command (serves App Store tools over MCP on stdio) and updates the Go toolchain and dependencies. Build changes: new vendorHash; `subPackages = [ "." ]` because upstream now has a second main package (`profilegen`, a developer tool) that would otherwise be installed in `$out/bin`; the `passthru.tests.version` (`testers.testVersion`) is replaced by `versionCheckHook`.

Adds `versionCheckHook`, so the build checks that the binary prints the new version. Second commit: adds me as maintainer (the package had none).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. nix-build -A ipatool on x86_64-linux (about 28 s); versionCheckHook ran `ipatool --version` -> `ipatool version 2.8.0`; ran `ipatool --help` (lists auth, download, search, mcp, ...); bash/fish/zsh completions are still generated.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. Result on x86_64-linux: 1 built, 0 failed (ipatool).
  - [x] Version check in `installCheckPhase` (`versionCheckHook`).
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

This change was prepared with help from an AI assistant (Claude Code); I reviewed and tested it.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/585276
base-commit: f8ff9897c56316226bbbb69542ddc50dc4eea63c
