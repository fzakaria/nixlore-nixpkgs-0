From: "asinglesprinkle" <asinglesprinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] warlock: init at 0.1.2
Date: Wed, 07 Oct 2026 23:57:41 +0000
Message-ID: <571547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571547
X-GitHub-Login: asinglesprinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [warlock](https://github.com/Genetic-Pottery/warlock), a terminal UI that keeps per-directory, AI-readable documentation of a codebase current. It writes a `.warlock.md` for each directory, tracks which ones are still true of the code beside them, and can file briefs to Linear and work tickets to pull requests.

I'm the upstream author and will maintain the package.

Warlock runs the `claude` CLI at runtime. The package doesn't provide it, because `claude-code` is unfree; `longDescription` says so.

**AI disclosure:** I wrote this package with Claude Code (Claude Opus 5.5), and both commits carry an `Assisted-by:` trailer. I reviewed the package, the build and the test results before submitting.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin (not built from this derivation; upstream CI builds and tests the same source on Apple silicon macOS with Nix)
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

The build runs upstream's full test suite (3,042 tests pass), and `versionCheckHook` confirms `warlock --version` prints 0.1.2.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/571547
base-commit: 3b0b5677de739a706322fdbc74f81db073ab5d98
