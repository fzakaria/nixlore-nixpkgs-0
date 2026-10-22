From: "rosscarter154" <rosscarter154@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grpc: Split output derivation
Date: Thu, 22 Oct 2026 20:18:54 +0000
Message-ID: <577522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577522
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grpc was only building an out derivation which pulled along all the dev dependencies as well. This splits the derivation output so that we don't retain dev inputs in runtime closures, which will aid in cross compilation.
```
nix run .#nvd diff $(readlink old-grpc) $(readlink new-grpc)
<<< /nix/store/g10pynzgwpqnf66hi8ynryisg6l616h8-grpc-1.84.0
>>> /nix/store/vd04wwigzdh0k5n7ba9fxl3kfk7bbvpz-grpc-1.84.0
Version changes:
[C*]  #1  abseil-cpp  20260817.0, 20260817.0-dev -> 20260817.0
[C*]  #2  c-ares      1.34.8, 1.34.8-dev -> 1.34.8
[C*]  #3  icu4c       78.3, 78.3-dev -> 78.3
[C*]  #4  re2         2025-11-05, 2025-11-05-dev -> 2025-11-05
[C*]  #5  zlib        1.3.2, 1.3.2-dev, 1.3.2-static -> 1.3.2
Removed packages:
[R.]  #1  acl           2.4.0
[R.]  #2  attr          2.6.0
[R.]  #3  bash          5.3p20
[R.]  #4  coreutils     9.12
[R.]  #5  gmp-with-cxx  6.3.0
Closure size: 26 -> 15 (1 paths added, 12 paths removed, delta -11, disk usage -16.4MiB).
```
```
nix run .#nvd diff $(readlink old-grpc-cross) $(readlink new-grpc-cross)
<<< /nix/store/66pzda730qkxs24sxgg4ijzdlfzskjci-grpc-aarch64-unknown-linux-gnu-1.84.0
>>> /nix/store/fnmfdfdbj1d78f9dpw6n7n1qwm4js31c-grpc-aarch64-unknown-linux-gnu-1.84.0
Version changes:
[C*]  #1  abseil-cpp-aarch64-unknown-linux-gnu  20260817.0, 20260817.0-dev -> 20260817.0
[C*]  #2  c-ares-aarch64-unknown-linux-gnu      1.34.8, 1.34.8-dev -> 1.34.8
[C*]  #3  icu4c-aarch64-unknown-linux-gnu       78.3, 78.3-dev -> 78.3
[C*]  #4  re2-aarch64-unknown-linux-gnu         2025-11-05, 2025-11-05-dev -> 2025-11-05
[C*]  #5  zlib-aarch64-unknown-linux-gnu        1.3.2, 1.3.2-dev, 1.3.2-static -> 1.3.2
Removed packages:
[R.]  #01  acl           2.4.0
[R.]  #02  attr          2.6.0
[R.]  #03  bash          5.3p20
[R.]  #04  coreutils     9.12
[R.]  #05  gcc           16.2.0-lib, 16.2.0-libgcc
[R.]  #06  glibc         2.44-57
[R.]  #07  gmp-with-cxx  6.3.0
[R.]  #08  libidn2       2.3.8
[R.]  #09  libunistring  1.4.2
[R.]  #10  xgcc          16.2.0-libgcc
Closure size: 29 -> 12 (1 paths added, 18 paths removed, delta -17, disk usage -64.0MiB).
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/577522
base-commit: bc4166fd4a4852bd7d86127f4940eabb3f82d67d
