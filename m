From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rtabmap: split dev output
Date: Thu, 01 Oct 2026 12:23:41 +0000
Message-ID: <569009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569009
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Splits a `dev` output out of `rtabmap` (headers and the CMake package in `lib/rtabmap-<ver>`), so
consumers' runtime closures stop carrying rtabmap's headers and, through its exported targets,
the include dirs of everything it builds against (pcl, opencv, eigen, ...).

rtabmap installs its headers to a hardcoded `include/` path, and its exported targets set
`_IMPORT_PREFIX` to `$out`, so moving the headers after install would leave the targets pointing
at a missing `$out/include`. Instead `postPatch` installs them under `CMAKE_INSTALL_INCLUDEDIR`,
which lands them in `dev` with the targets naming it directly. The CMake package is moved to `dev`
in `postInstall`; its `IMPORTED_LOCATION`s are absolute `$out/lib` paths, so they still resolve.

Depends on #568869 (pcl: split dev output), whose two commits are included here; only the last
commit is new. Without the pcl split there's little to gain, since rtabmap's targets would pin
all of pcl. rtabmap also fails to build on master until #569004 (g2o: fix build with fmt 12)
lands. With #568868 (vtk: split dev output) too, this takes rtabmap's runtime closure from
4102 to 3840 MiB.

## Validation

1. Built on top of #568869, #568868 and #569004: `rtabmap` builds; `out` references no `-dev`
   path (`pcl` only via its `out`), an ldd sweep of `out/bin` and `out/lib` finds nothing
   missing, and `rtabmap-console --version` runs (PCL 1.15.1, VTK 9.5.2).
2. Every store path named in `dev`'s CMake files exists, and a small downstream CMake project
   doing `find_package(RTABMap)` and linking `rtabmap::core` builds and runs.
3. rtabmap has no in-tree consumers, so the only rebuild is rtabmap itself, hence master.

| (with #568868, #568869, #569004) | unsplit rtabmap | split |
|---|---|---|
| rtabmap runtime closure | 4102 MiB, 95 `-dev` paths | 3840 MiB, 15 `-dev` paths |

For reference, on master with only #569004 it's 4102 MiB and 93 `-dev` paths. The 15 left after
the split all come in through other single-output dependencies' runtime outputs (pagmo2, cgns,
numpy, c-blosc2 and flann via vtk/pcl, qtbase, mesa-libgbm), not from rtabmap.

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
(Claude Opus 5.5) on my behalf; the commits carry an `Assisted-by` trailer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569009
base-commit: 91ce40489d0d2fee1f6d05bf3e4034d3c1afb62c
