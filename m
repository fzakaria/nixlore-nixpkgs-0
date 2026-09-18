From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] umpire: fix rocm build support
Date: Fri, 18 Sep 2026 08:11:44 +0000
Message-ID: <564480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564480
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nom-build . -A pkgs.pkgsRocm.umpire` currently fails with the following error on master:
```
umpire> CMake Error at /nix/store/c3bm9h7k398cmg00d4rss6hcxkl2zbl2-cmake-4.4.2/share/cmake-4.4/Modules/CMakeFindDependencyMacro.cmake:93 (find_package):
umpire>   Could not find a package configuration file provided by "AMDDeviceLibs"
umpire>   with any of the following names:
umpire>
umpire>     AMDDeviceLibs.cps
umpire>     amddevicelibs.cps
umpire>     AMDDeviceLibsConfig.cmake
umpire>     amddevicelibs-config.cmake
umpire>
umpire>   Add the installation prefix of "AMDDeviceLibs" to CMAKE_PREFIX_PATH or set
umpire>   "AMDDeviceLibs_DIR" to a directory containing one of the above files.  If
umpire>   "AMDDeviceLibs" provides a separate development package or SDK, be sure it
umpire>   has been installed.
umpire> Call Stack (most recent call first):
umpire>   /nix/store/c3bm9h7k398cmg00d4rss6hcxkl2zbl2-cmake-4.4.2/share/cmake-4.4/Modules/CMakeFindDependencyMacro.cmake:125 (__find_dependency_common)
umpire>   /nix/store/r9zdw45vjnbm1c5v94qa3vyvwakhlz9z-clr-7.2.3/lib/cmake/hip/hip-config-amd.cmake:66 (find_dependency)
umpire>   /nix/store/r9zdw45vjnbm1c5v94qa3vyvwakhlz9z-clr-7.2.3/lib/cmake/hip/hip-config.cmake:138 (include)
umpire>   blt/cmake/thirdparty/BLTSetupHIP.cmake:44 (find_package)
umpire>   blt/cmake/BLTSetupTargets.cmake:118 (include)
umpire>   blt/cmake/SetupThirdParty.cmake:6 (include)
umpire>   blt/SetupBLT.cmake:129 (include)
umpire>   CMakeLists.txt:101 (include)
umpire>
umpire>
umpire> -- Configuring incomplete, errors occurred!
```
This fixes that by supplying missing `rocmPackage` binaries and setting `ROCM_ROOT_DR`

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564480
base-commit: 9fc02ad42e892d6710316378f3d63ea79af87c8c
