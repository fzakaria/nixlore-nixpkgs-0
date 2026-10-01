From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vtk: split dev output
Date: Thu, 01 Oct 2026 03:19:55 +0000
Message-ID: <568868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568868
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Splits a `dev` output out of `vtk` (headers, CMake package files, and `lib/vtk`.

VTK hard-errors on an absolute CMake install destination, so the split happens after install: `vtk-prefix.cmake` then resolves
to `dev`, and the exported `*-targets-*.cmake` files have their `${_IMPORT_PREFIX}/lib/` and
`/bin/` entries pointed at `out`.

Motivation: together with the same split for pcl, this takes [nix-ros-overlay][ros]'s jazzy
`desktop_full` runtime-only closure from 7139 to 5012 MiB. FYI @wentasah

[ros]: https://github.com/lopsided98/nix-ros-overlay

## Validation

1. `vtk` and `vtk.passthru.tests.cmake-config` build and pass; `out` references no `-dev`
   path, and an ldd sweep of `out` finds nothing missing (200 ELF files).
2. f3d built against the split vtk renders a test mesh headless (EGL, llvmpipe)
   byte-identical to the unsplit f3d from cache.nixos.org.
3. pcl and opencascade-occt (`withVtk = true`) build. With pcl split too (#568869),
   `vtk-dev` is no longer in pcl's runtime closure.
4. nixpkgs-review (x86_64-linux): 78 built, including paraview. The 10 failures (python
   `itk`, `gdcm` and their dependents) also fail on master, from SWIG wrapper errors.
5. aarch64-linux (Jetson AGX Orin): `vtk` and `vtk.passthru.tests.cmake-config` build and
   pass; `out` references no `-dev` path and the ldd sweep is clean (200 ELF files), with
   the same 13 `-dev` paths left in its closure (2667 MiB).

|                     | unsplit                   | split                     |
|---------------------|---------------------------|---------------------------|
| vtk runtime closure | 2836 MiB, 31 `-dev` paths | 2766 MiB, 13 `-dev` paths |
| f3d runtime closure | 6680 MiB, 44 `-dev` paths | 6612 MiB, 27 `-dev` paths |

The remaining `-dev` paths in vtk's closure come from other single-output dependencies
(capnproto, pagmo2, c-blosc2, numpy, pdal, viskores), not from vtk itself.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux  (a Jetson Orin)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

AI disclosure: the change, the validation runs and this summary were done with Claude Code
(Claude Opus 5.5), and reviewed by me; the commit carries an `Assisted-by` trailer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568868
base-commit: 237b1e65803c68c11c3bdec4645c3e4efb1685ae
