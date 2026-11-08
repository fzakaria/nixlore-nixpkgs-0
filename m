From: "paolobarbolini" <paolobarbolini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kdePackages.plasma-workspace: fix unsandboxed build on Ubuntu hosts
Date: Sun, 08 Nov 2026 12:30:40 +0000
Message-ID: <584932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584932
X-GitHub-Login: paolobarbolini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Ubuntu-based build hosts with the sandbox disabled, plasma-workspace fails to configure:

    CMake Error at CMakeLists.txt:309 (message):
      (UBUNTU_PACKAGEKIT || GLIBC_LOCALE_GEN) and
      GLIBC_LOCALE_PREGENERATED both enabled

The Region & Language KCM [defaults `UBUNTU_PACKAGEKIT` to ON](https://invent.kde.org/plasma/plasma-workspace/-/blob/30beb0095873364c6b34ebcfd292ecafd4db7f61/CMakeLists.txt#L270-282) when the build host's `/etc/os-release` has `ID=ubuntu` or `ubuntu` in `ID_LIKE`. With packagekit-qt as a dependency, that conflicts with the `GLIBC_LOCALE_PREGENERATED=ON` we already set. The sandbox has no os-release, so Hydra builds already get OFF; this sets it explicitly so configure no longer depends on the build host.

Affects 26.05 (6.6.6) as well, which uses the same CMake logic. Please backport.

AI disclosure: investigation, commit, and this description were drafted with Claude Code (claude-opus-5-5). I reviewed and tested the change.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/584932
base-commit: fcda6596ec65c91ab0268af8f0e69c4f19596f24
