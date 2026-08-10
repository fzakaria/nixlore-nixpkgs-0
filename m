From: "stig" <stig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] circleci-cli: 0.1.38646 -> 1.0.48571
Date: Mon, 10 Aug 2026 16:13:17 +0000
Message-ID: <551184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551184
X-GitHub-Login: stig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/CircleCI-Public/circleci-cli/releases/tag/v1.0.47571

The 1.x release is a significant rewrite of the CLI. Beyond the version and hash updates, the recipe needed a few structural fixes:

- Added `subPackages = [ "./cmd/circleci" ]` — the new repo layout includes unrelated command packages (`cloudsmith`, `packagecloud`, `virustotal`) that would otherwise also be installed.
- Simplified `ldflags` — the version variable moved to `main.version`; the old `Commit` and `packageManager` vars no longer exist in the new codebase.
- Dropped the `mv circleci-cli → circleci` in `postInstall` — the binary is now built directly as `circleci`.
- Updated `homepage` to `https://cli.circleci.com`.
- Added fish completion and man page generation — both are new capabilities in 1.x.
- Updated `homepage` to `https://cli.circleci.com`.

Release notes: https://github.com/CircleCI-Public/circleci-cli/releases/tag/v1.0.48571

Tested: built on aarch64-darwin, ran `circleci version` and `circleci --help`.

Assisted-by: [Eca](https://eca.dev), in Emacs, with model: anthropic/claude-sonnet-4-5

NB: the branch name is inconsistent with the package version, since a new version was released before anyone had a chance to review this.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/551184
base-commit: 16eb6303c954e9450cebe12da1fc57d0924e3dab
