From: "joe-saronic" <joe-saronic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] otb: fix build with gdal 3.13
Date: Fri, 28 Aug 2026 22:20:48 +0000
Message-ID: <557530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557530
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OTB is currently broken on `master`:
```
$ nix build .#otb
error: build of '/nix/store/9cfha8k77r323vwigfbiqm5gq027w90r-otb-10.0-unstable-2025-12-11.drv' on 'ssh...' failed: Cannot build '/nix/store/9cfha8k77r323vwigfbiqm5gq027w90r-otb-10.0-unstable-2025-12-11.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/w1gz6j5r0dl1bkzv8mg4i7wvxw8na5zv-otb-10.0-unstable-2025-12-11
       Last 25 log lines:
       > 
       > -- Found Boost components: unit_test_framework
       > -- Found GDAL: /nix/store/r03kr3gn9srv03r6nqmrhlczxjmw853h-gdal-3.13.2/lib/libgdal.so (found version "3.13.2")
       > -- Performing Test GDAL_VERSION
       > -- Performing Test GDAL_VERSION - Success
       > -- Performing Test COMPILE_GDAL_HAS_OGR - Success
       > -- Performing Test GDAL_FORMATS_LIST
       > -- Performing Test GDAL_FORMATS_LIST - Success
       > -- Performing Test GDAL_HAS_JPEG
       > -- Performing Test GDAL_HAS_JPEG - Success
       > -- Performing Test GDAL_HAS_GTiff
       > -- Performing Test GDAL_HAS_GTiff - Success
       > -- Performing Test GDAL_CAN_CREATE_GTiff
       > Setting GDAL_CONFIG_CHECKING to ON. (all GDAL tests will run again)
       > CMake Error at Modules/ThirdParty/GDAL/otb-module-init.cmake:51 (message):
       >   Compiling Test GDAL_CAN_CREATE_GTiff - Failed
       >
       > Call Stack (most recent call first):
       >   Modules/ThirdParty/GDAL/otb-module-init.cmake:66 (error_message)
       >   Modules/ThirdParty/GDAL/otb-module-init.cmake:125 (gdal_try_run)
       >   CMake/OTBModuleEnablement.cmake:290 (include)
       >   CMakeLists.txt:288 (include)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/9cfha8k77r323vwigfbiqm5gq027w90r-otb-10.0-unstable-2025-12-11.drv
```
This branch fixes the errors. Looks like the update here https://github.com/NixOS/nixpkgs/pull/544627 or maybe even earlier broke `otb`, which builds without `-fpermissive`. I kept that convention and just replaced the few places where the updated interface doesn't match usage.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/557530
base-commit: d7811303c5d4668082588d79c13abe8b9ec108f7
