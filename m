From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cudaPackages.cuda_cudart: fix libcuda stub path in cuda.pc for CUDA 13.4
Date: Thu, 22 Oct 2026 20:37:25 +0000
Message-ID: <577528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577528
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cuda_cudart`'s `cuda.pc` has been unusable since CUDA 13.4: linking `libcuda` through `pkg-config cuda` fails with `cannot find -lcuda`.

NVIDIA's `cuda-XX.Y.pc` used to set `libdir=${cudaroot}/targets/<arch>/lib` and link with `-L${libdir} -lcuda`, although `libcuda.so` only exists in `lib/stubs`. Since cfa07014b6af (https://github.com/NixOS/nixpkgs/pull/275921, 2023), `postPatch` has worked around that by pointing `libdir` at the stubs directory. In CUDA 13.4 (added in https://github.com/NixOS/nixpkgs/pull/561644), NVIDIA changed `Libs` to `-L${libdir}/stubs -lcuda` (12.6 through 13.3 still have the old form, on both x86_64 and sbsa). With both changes the search path became `lib/stubs/stubs`:
```
libdir=/nix/store/…-cuda13.4-cuda_cudart-13.4.92/lib/stubs
Libs:  -L${libdir}/stubs -lcuda -Wl,-rpath,/run/opengl-driver/lib
```
Since `cudaPackages` is `cudaPackages_13_4`, this affects the default package set.

This drops the extra `/stubs`. `cuda_cudart`'s install check now links a trivial program through the installed `cuda` and `cudart` package config files (`$CC … $(pkg-config --libs cuda cudart)`), so a future format change that breaks the library paths fails the build.

Found while building `xpra` with `withNvenc = true`, whose nvjpeg modules link against `pkg-config cuda`.

## Testing

Rebased onto master (9e05b47e).

- `cuda_cudart` from `cudaPackages_12_6`, `12_9`, `13_0`, `13_3` and `13_4` builds, including the new install check, on x86_64-linux and aarch64-linux.
- With the fix's substitution turned into a no-op, `cudaPackages_13_4.cuda_cudart` fails its install check with `cannot find -lcuda`.
- Before this revision (same `.pc` changes, with a separate test derivation instead of the install check): `xpra` with `withNvenc = true` (and a libs-only `nvidia_x11`) built on x86_64-linux; without the fix, it fails with `cannot find -lcuda`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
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

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577528
base-commit: b80bf6ae2788fdbcde46e2c9b901bcaebe0e65e2
