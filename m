From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] deskflow: 1.26.0 -> 1.27.0
Date: Sun, 11 Oct 2026 22:08:05 +0000
Message-ID: <572984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572984
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates deskflow to 1.27.0.

Upstream reworked a few things between 1.26.0 and 1.27.0 that required manual fixes beyond the usual hash/version bump:

- The `substituteInPlace` for the hardcoded `/usr/share/X11/xkb/rules/evdev.xml` path in `src/lib/deskflow/unix/AppUtilUnix.cpp` no longer applies — that file reference isn't present in v1.27.0 — so the patch (and the now-unused `xkeyboard_config` input) is dropped in its own commit ahead of the version bump.
- The standalone `legacytests` binary invoked in `checkPhase` no longer exists; its cases are now covered by `ctest` directly (30/30 passing).
- `README.md` and `doc/user/configuration.md` moved to `docs/Readme.md` and `docs/Configuration.md`, which upstream's CMake install now installs automatically, so the manual `postInstall` step is removed as redundant/broken.

Changelog: https://github.com/deskflow/deskflow/releases/tag/v1.27.0

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/572984
base-commit: fb0668bb4d2471e1aaa767652a520c35ac0048f3
