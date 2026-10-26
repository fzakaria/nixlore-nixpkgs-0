From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] viskores: add kokkosSupport; kokkos: add rocmSupport
Date: Mon, 26 Oct 2026 14:48:26 +0000
Message-ID: <579254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579254
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds GPU support to Viskores (the successor of VTK-m) through its Kokkos device adapter, and a HIP backend to Kokkos. Both are opt-in. The default `kokkos` and `viskores` derivations do not change: all Kokkos/HIP flags are only emitted when `rocmSupport`/`kokkosSupport` is set, and the upstream CI labels read 0 rebuilds on Linux and Darwin.

- `kokkos`: builds the HIP backend when `rocmSupport` is set (default `false`). Kokkos compiles for exactly one AMD GPU because the wavefront size of the target is compiled into the installed headers, and its CMake rejects a second architecture. The target is selected by `hipTarget`, which defaults to `gfx908` as in `cp2k`. The HIP build is shared so that all consumers use one Kokkos runtime, and the unit tests are disabled because they need a GPU.
- `viskores`: new `kokkosSupport` option (default `false`). The backend follows the `kokkos` input, so passing a ROCm `kokkos` builds with the ROCm stdenv, enables HIP and sets `CMAKE_HIP_ARCHITECTURES` to match.
- `rocmSupport` deliberately does not follow `config.rocmSupport`: that would turn `pkgsRocm.kokkos` into a gfx908-only build, and `rocmPackages/release-attrPaths.json` is not regenerated in this PR. Likewise `kokkosSupport` is not tied to `config.rocmSupport`, because `pkgsRocm.viskores` already feeds `pkgsRocm.vtk` and `pkgsRocm.paraview` on Hydra, and those do not build VTK's Kokkos path.
- `viskores.tests.kokkos-rocm` is `viskores` overridden with `kokkosSupport = true` and a gfx1100 ROCm `kokkos`, only on x86_64-linux. Building it is the test; it is a build smoke test because running kernels needs a GPU. On x86_64-linux, `kokkos`, `viskores` and `viskores.tests.kokkos-rocm` all build at b53a6eed ([run](https://github.com/caniko/nixpkgs-review-gha/actions/runs/41214030616), nixpkgs-review-gha with its build timeout raised, since the HIP build takes several hours there). The HIP build of viskores disables its OpenMP device, because the unwrapped hipClang does not find `omp.h`; the Kokkos HIP device is used instead.

Known limitations:
- Upstream Viskores CI only tests the HIP backend against Kokkos 3.7 and 4.3. This PR builds it against the packaged Kokkos 5.2.2.
- `rocmPackages/release-attrPaths.json` is not regenerated in this PR. Regenerating it would add `kokkos`.

Usage:
```nix
viskores.override {
  kokkosSupport = true;
  kokkos = kokkos.override {
    rocmSupport = true;
    hipTarget = "gfx1100";
  };
}
```
## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/579254
base-commit: ea5b310f83d8071cc109b438311422037e3b2940
