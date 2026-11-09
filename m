From: "Seeker0472" <Seeker0472@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] taskwarrior3: fix build with system SQLite
Date: Mon, 09 Nov 2026 07:32:32 +0000
Message-ID: <585295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585295
X-GitHub-Login: Seeker0472
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provide SQLite and `pkg-config` for `libsqlite3-sys` when the Cargo setup hook requests system libraries.

Use the fix merged upstream in [GothenburgBitFactory/taskwarrior#4223](https://github.com/GothenburgBitFactory/taskwarrior/pull/4223), fetched from commit `bd86de7a6e99b1bc8d1a8f5704a08571afd2cdef`. It propagates system SQLite through `taskchampion_lib-static` to the C++ consumers when `LIBSQLITE3_SYS_USE_PKG_CONFIG` selects the system library.

Related: #570940; system-library migration: #537108.

Validation:
- `nix build -f . taskwarrior3 --no-link` passed on x86_64-linux with sandboxing enabled; all 177 install-check tests passed, including the version check.
- `task --version` succeeded and the executable links to Nixpkgs SQLite.
- The existing Taskchampion/Taskwarrior synchronization test passed in QEMU VMs, using the server fix already merged in #585293. The VM harness reuses the existing machine configurations and test script; the original nspawn runner requires the `uid-range` feature unavailable on this builder.
- Derivation evaluation passed on aarch64-linux and aarch64-darwin; those platforms were not built.

Assisted by Codex (GPT-6), also disclosed in the commit trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/585295
base-commit: a7e23d9c99bf5ca0f5c149d76a69bb7aaf1551d6
