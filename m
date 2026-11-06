From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] codelite: init at 18.5.0
Date: Fri, 06 Nov 2026 01:09:54 +0000
Message-ID: <583836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583836
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds codelite, an open source cross-platform C/C++/PHP/Node.js/Rust IDE built with wxWidgets. Supports C/C++, PHP, Node.js and Rust projects.

Homepage: https://codelite.org

Supersedes #570622, which was closed by accident. This PR is rebased on current `master` and addresses the review feedback from there:

- Split into two commits: `maintainers: add sincorchetes` and `codelite: init at 18.5.0`.
- `strictDeps` and `__structuredAttrs` are enabled.
- `fetchSubmodules` is no longer used. `yaml-cpp` comes from nixpkgs (the CMake files are patched to use it), and the remaining submodules that are not packaged in nixpkgs (mostly forks maintained by the codelite author) are fetched individually and pinned to the commits of the 18.5.0 tag. Submodules that map to nixpkgs packages (`hunspell`, `libssh`, `zlib`, `openssl`) or are only needed for tests (`doctest`, `websocketpp`) are not fetched.
- `/bin/bash` is hardcoded in several places that run on the local machine (the built-in terminal, the Claude Code plugin, custom builds, console launchers), and it does not exist on NixOS, so e.g. the Claude Code plugin closed right after opening. These are patched to use `bashInteractive`; the ones used for Docker, Remoty and SSH are left alone.
- `CMAKE_SKIP_INSTALL_RPATH` removed the RPATH entry for codelite's own libraries, so the binary failed with `libplugin.so: cannot open shared object file`. `-rpath $out/lib/codelite` is now passed through `NIX_LDFLAGS`.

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
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

## AI assistance disclosure

Claude Code (claude-sonnet-5-5) was used to help rework the package so that it no longer uses `fetchSubmodules`, to resolve the rebase conflict, to diagnose a missing RPATH to the plugin libraries, and to track down the hardcoded `/bin/bash` paths. All output was reviewed, understood, and tested before submission.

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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583836
base-commit: 93cdf2419ff36df3163d111fc65ff04fa5ccc67c
