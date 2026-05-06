From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_libfyaml:_Fix_C11_atomics_detection_and_buggy_macro?= =?utf-8?q?s_for_C++_compatib=E2=80=A6?=
Date: Wed, 06 May 2026 11:17:11 +0000
Message-ID: <517279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517279
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the following build failure that I experience in nix-ros-overlay:

    In file included from /nix/store/siismk0v9aifm29q8qy5v02zy9s2006a-libfyaml-0.9.6-dev/include/libfyaml.h:83,
                     from /build/mrpt_ros-release-release-lyrical-mrpt_libbase-2.15.14-3/build/mrpt-build/src/mrpt/libs/containers/src/yaml.cpp:24:
    /nix/store/siismk0v9aifm29q8qy5v02zy9s2006a-libfyaml-0.9.6-dev/include/libfyaml/libfyaml-atomics.h:431:33: error: expected primary-expression before ')' token
      431 | fy_atomic_get_and_clear_counter(FY_ATOMIC(uint64_t) *ptr)
          |                                 ^~~~~~~~~

See https://github.com/pantoniou/libfyaml/pull/267.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/517279
base-commit: eeb97ee38d5b71936aa5ce5ec9b9526beffafe09
