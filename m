From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pcl: split dev output
Date: Thu, 01 Oct 2026 03:26:16 +0000
Message-ID: <568869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568869
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Splits a `dev` output out of `pcl` (headers, `PCLConfig.cmake` and the pkg-config files), so
consumers' runtime closures stop carrying pcl's headers and its propagated build inputs. #137222
made pcl propagate boost, flann, libpng, libtiff, qhull and vtk, which is right for downstream
builds, but with a single output `nix-support/propagated-build-inputs` sits in the runtime output
and pulls those dev outputs into every closure that links pcl.

`PCLConfig.cmake` is installed to `share/pcl-<version>` rather than `lib/cmake`, and the
destination isn't a cache variable, so it's moved to `dev` in `postInstall`. PCLConfig finds its
prefix two levels above itself, which is then `dev`: right for headers, so `postFixup` only points
`PCL_LIBRARY_DIRS` back at `$out/lib`, and the pkg-config files' `includedir` at `$dev/include`.
rtabmap took its include path from `${pcl}` and now uses `lib.getDev`; cloudcompare needs no
change.

Companion to #568868 (vtk: split dev output). The two are independent and either can land first,
but most of the closure win needs both: together they take [nix-ros-overlay][ros]'s jazzy
`desktop_full` runtime-only closure from 7139 to 5012 MiB. FYI @wentasah

[ros]: https://github.com/lopsided98/nix-ros-overlay

## Validation

1. `pcl` builds; `out` references no `-dev` path (nor `pcl-dev`), and an ldd sweep of `out/lib`
   and `out/bin` finds nothing missing.
2. A CMake consumer (`find_package(PCL COMPONENTS common filters)`) and a pkg-config consumer
   (`pcl_filters`) build and run a VoxelGrid filter; both reference only pcl's `out`.
3. With #568868 applied as well, a `find_package(PCL COMPONENTS common io visualization)`
   consumer resolves `VTK_DIR` to vtk's `dev`, links 62 vtk libraries from vtk's `out`, and
   runs; the consumers from 2 also pass.
4. cloudcompare (with the qPCL plugin) builds, with and without #568868; its ldd sweep matches
   the unsplit build from cache.nixos.org.
5. rtabmap fails on master because g2o doesn't build against fmt 12, unrelated to this
   change; #569004 fixes it. With #569004, rtabmap builds against this PR and
   `rtabmap-console --version` runs, with nothing missing from ldd. rtabmap's own output still
   references `pcl-dev` through its installed `RTABMap_coreTargets.cmake`, since rtabmap is
   single-output; #569009 splits it.
6. Rebuilds are pcl, rtabmap and cloudcompare (plus the cloudcompare NixOS test, which I
   didn't run), hence master.

|                              | unsplit                   | pcl split                 | pcl + vtk split           |
|------------------------------|---------------------------|---------------------------|---------------------------|
| pcl runtime closure          | 3327 MiB, 33 `-dev` paths | 3317 MiB, 33 `-dev` paths | 3247 MiB, 15 `-dev` paths |
| cloudcompare runtime closure | 3978 MiB, 38 `-dev` paths | 3968 MiB, 38 `-dev` paths | 3898 MiB, 20 `-dev` paths |

Alone, the pcl split removes little here because 31 of those `-dev` paths reach the closure
through the single-output vtk; with both splits, the 13 left in vtk's closure come from vtk's own
single-output dependencies, as noted in #568868.

As a possible upstream follow-up, making PCL's `PCLCONFIG_INSTALL_DIR` a cache variable and
writing `PCL_LIBRARY_DIRS` from `CMAKE_INSTALL_FULL_LIBDIR` would let packagers place the config
at install time instead of moving and patching it.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/568869
base-commit: 2e32022d403aeaa43bfcd8377d24db7eab8c1f53
