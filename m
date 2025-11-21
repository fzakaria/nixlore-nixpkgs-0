From: "veighnsche" <veighnsche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] progress-tracker: 1.6 -> 1.7.2
Date: Fri, 21 Nov 2025 10:57:16 +0000
Message-ID: <463715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463715
X-GitHub-Login: veighnsche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates `progress-tracker` from 1.6 to 1.7.2 to match the latest upstream release and align the build with the upstream Linux build instructions.

Changes:

- Bump `progress-tracker` from **1.6 → 1.7.2**
- Switch `src` to `fetchSubmodules = true;` so the `subprojects/crossguid` submodule is fetched and builds correctly
- Add `gettext`, `libuuid`, and `spdlog` to match upstream’s documented build dependencies
- Add CMake flags `-DDEVELOPMENT=OFF` and `-DBUILD_APP=ON` to build the release application without tests
- Drop the old `postPatch` that rewrote `/usr/bin` and `/usr/share` paths, which is no longer needed for 1.7.2 and failed against the updated CMakeLists

Upstream:

- Repo: https://github.com/smolBlackCat/progress-tracker
- Release: https://github.com/smolBlackCat/progress-tracker/releases/tag/v1.7.2

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/463715
base-commit: 022b04a403171012a7de12a5c1fc9cbf1893a7f3
