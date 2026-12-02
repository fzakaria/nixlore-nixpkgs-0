From: "Zirconium419122" <Zirconium419122@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openfoam-unwrapped: fix build on case-insensitive Darwin
Date: Wed, 02 Dec 2026 08:16:14 +0000
Message-ID: <596478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596478
X-GitHub-Login: Zirconium419122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the `openfoam-unwrapped` build on case-insensitive macOS filesystems. OpenFOAM’s `string.H` can shadow the system `<string.h>`, and names that differ only in case can collide during source extraction or header lookup. Build failure reported in [#593099](https://github.com/NixOS/nixpkgs/pull/593099).

- Rename colliding paths before extracting the source and update references to them.
- Use quote-only include paths in the Darwin Clang rules so libc++ finds the system `<string.h>`.
- Forward the requested `wmake` target to `addr2line` so the queued build handles the `objects` phase correctly.

Building the wrapped `openfoam` package on Darwin requires the VTK and ParaView fixes for libc++ 22. [#593101](https://github.com/NixOS/nixpkgs/pull/593101)

The `openfoam-unwrapped.tests.foamInstallation` package test passed on Apple Silicon with a case-insensitive Nix build directory. The same run also built `openfoam` with equivalent VTK and ParaView fixes applied on the test branch, here's the  [macOS GitHub Actions run](https://github.com/Zirconium419122/nixpkgs/actions/runs/46021299940/job/140581318447).

Codex assisted with the patch file generation and the generation of the python script as well as with the CI testing.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/596478
base-commit: b492917abd8f07e5766e242749aa8118bf6a9f0f
