From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [26.05] python3Packages.openusd: 25.05.01 -> 26.11.1
Date: Sat, 07 Nov 2026 12:07:53 +0000
Message-ID: <584455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584455
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #583758. Part of #583070.

Updates OpenUSD on release-26.05 from 25.05.01 to 26.11.1, using the same package expression as master. This fixes CVE-2026-92211 / [GHSA-75r4-2rhh-hrxw](https://github.com/PixarAnimationStudios/OpenUSD/security/advisories/GHSA-75r4-2rhh-hrxw) (double free in `CrateFile::_ReadPathsImpl` for crate files older than 0.4.0) and the other OpenUSD advisories fixed since 25.05.01:
GHSA-58p5-r2f6-g2cj, GHSA-grjp-54v3-c442, GHSA-q75h-g2h7-fgxg, GHSA-8878-wr6v-j5cm, GHSA-qgc5-vc49-x7jw and GHSA-5hf7-7jmm-gqcf (command injection in `usdview` / `usdedit`). GHSA-8wwg-27mq-f669 concerns libaom, which 25.05.01 bundles in its AVIF plugin; 26.11.1 picks up upstream's fix.

Why a version bump instead of patches: the CVE fix's behaviour change (crate files < 0.4.0 are rejected) applies either way, and backporting every advisory to 25.05.01 would mean carrying several hand-adapted patches. The previous stable update attempts didn't fail on reverse dependencies: #435178 was reverted in 87b82df76136 because openusd itself failed to build, and #497691 landed on master after the 26.05 branch-off.

Changelog: https://github.com/PixarAnimationStudios/OpenUSD/blob/v26.11.1/CHANGELOG.md

Commits:
- `python3Packages.openusd: 25.05.01 -> 26.11.1`: the expression from master. Compared to 25.05.01, the embree 4 patch is upstream now and dropped, so is the `distutils` dependency; the OpenImageIO plugin is enabled (required by `sdrOsl` since 26.11); `PXR_PYTHON_INSTALL_DIR` is set; and a `pxrConfig.cmake` patch plus propagated `openimageio`/`embree` keep `find_package(pxr)` working for consumers such as f3d.
- `blender: fix build with openusd 26.11`: same fix as on master (unused `glf/drawTarget.h` include removed upstream).
- `vtk_9_6: fix build`: backport of #571724 and its follow-up #572295, squashed so that no intermediate commit breaks vtk 9.5. vtk_9_6 links against openusd and otherwise clashes with openusd's exported `pegtl` target. Unlike master, `postPatch` is `null` (not `""`) for vtk < 9.6: vtk 9.5 had no `postPatch` on release-26.05, so an empty string would still change its derivation and rebuild everything depending on the default `vtk`.

Testing:
- x86_64-linux: see #583758 (nixpkgs-review: 11 built, 0 failed; Kitchen_set loads, renders with `usdrecord`, opens in `usdview`).
- aarch64-linux: nixpkgs-review on this branch (b6cdd316), 9 built, 1 failed. blendfarm fails in `configureNuget`, before anything touching openusd is built, with `System.IO.IOException: ... 'NuGet-Migrations'` from `System.Threading.Mutex`. That comes from the review environment (a Kubernetes pod without the Nix sandbox). blendfarm built fine in the sandboxed x86_64 review of #583758.

aarch64-linux nixpkgs-review report
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- blendfarm

  ✅ 9 packages built:

- blender
- f3d
- openusd
- python313Packages.f3d
- python313Packages.openusd
- exhibit
- python314Packages.f3d
- vtk_9_6
- python314Packages.openusd

This PR (code, commit messages and description) was prepared with the help of Claude Code (claude-opus-5-5); I reviewed the changes.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/584455
base-commit: d6fe82d3bfa9dfac36628b7ad186530e054fe252
