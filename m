From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] enlightenment.efl: fix cross compilation
Date: Tue, 20 Oct 2026 12:20:37 +0000
Message-ID: <576380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576380
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes cross compilation. Tested by building:
- [x] `pkgs.enlightenment.efl` (no-op)
- [x] `pkgsCross.riscv64.enlightenment.efl`
```
Configuring eina_config.h using configuration
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency libunwind-generic found: NO  (tried pkg-config and cmake)
Run-time dependency iconv found: YES
src/lib/eina/meson.build:365: WARNING: Project targets '>= 0.50' but uses feature introduced in '0.60.0': dep 'iconv' custom lookup. consider checking for `iconv_open` with and without `find_library('iconv')`
Library execinfo found: NO
Found pkg-config: YES (/nix/store/nqaypw7dl4jx00c42hk3v4iqa62ccnbx-riscv64-unknown-linux-gnu-pkg-config-wrapper-0.29.2/bin/riscv64-unknown-linux-gnu-pkg-config) 0.29.2
Program eolian_gen found: NO

src/bin/eolian/meson.build:25:20: ERROR: Program 'eolian_gen' not found or not executable

A full log can be found at /build/efl-1.28.1/build/meson-logs/meson-log.txt
```
## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/576380
base-commit: 1af2d89b848f83a19c5add8ead6e37ce71b05961
