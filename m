From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/58] linuxPackages: add kernelModuleInstallHook, apply hook to appropriate packages
Date: Fri, 23 Oct 2026 19:21:49 +0000
Message-ID: <578004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #571181 the kernel signs every module it installs with the deterministic `kmodigest`, which also emits a per-module `<module>.ko.cer` certificate next to the module — the certificate the NixOS kmod module aggregator expects next to every external module. Out-of-tree module packages must therefore install through the kernel's own `modules_install` (install → strip → sign → compress); manually copying `.ko` files leaves modules unsigned and certificate-less.

Doing this per package required a block of hand-crafted `installFlags`/`installTargets` boilerplate that repeated the kernel build directory, `M=$(PWD)` kbuild paths and `INSTALL_MOD_PATH` in 50+ packages, each a chance to get the details subtly wrong.

This adds `linuxPackages.kernelModuleInstallHook`, a setup hook built per kernel that removes that boilerplate:

- Derivations without custom install-time configuration get the module install as their default `installPhase`; `preInstall`/`postInstall` hooks  still run.
- The kernel build directory and `kernelModuleMakeFlags` (including  `cmd_sign`) are baked into the hook per kernel, so packages no longer  hand-craft store paths or re-declare make flags for the install step.
- Installation is configured declaratively via derivation attributes:
  - `kernelModuleDirs` — kbuild directories (`M=`) relative to the build    directory; defaults to the build directory itself, supports multiple    modules per package (e.g. vmware-modules).
  - `kernelModuleInstallDir` — `INSTALL_MOD_DIR` below    `lib/modules/${kernel.modDirVersion}/`, defaults to kbuild's `updates`.
  - `kernelModuleSkipMissingDirs` — skip missing `kernelModuleDirs` entries    instead of failing, for packages whose module set differs between    releases.
  - `dontInstallKernelModules` — keep the standard `installPhase` and call    the `installKernelModules` function manually instead (e.g. from    `postInstall`), for packages that install more than modules.
- The hook replaces the `installFlags`/`installTargets` pattern without  touching `makeFlags`: build-time flags (`KERNEL_BUILD`, `KDIR`, wrapped  toolchain overrides for daemon builds, …) stay untouched.
- Documented in the Nixpkgs manual  (`doc/packages/linux.section.md`, "Out-of-tree kernel modules").

### Package changes

- **55 packages** switched from `installFlags`/`installTargets` boilerplate  or hand-written `install -D`/`make -C … modules_install` phases to the hook  (including multi-module packages like vmware-modules and openrazer, and
  sysdig, which keeps cmake's `make install` for its userspace parts and  calls `installKernelModules` manually).
- **3 packages** (corefreq, linux-gpib, yt6801) keep their existing  Makefile-driven install and only pass `kernelModuleMakeFlags` so their  modules get signed. (not necessarily part of this PR, but )
- Modules are installed to the same `lib/modules/<version>/…` directories as  before; the install layout of every converted package is unchanged.

### Verification

All packages were built against `linuxPackages.kernel` 6.18.58:

- **54 packages** built successfully (51 hook conversions plus the 3  sign-only packages); **123 kernel modules**, every one installed stripped,  signed (signature appended) and compressed, with a matching `.ko.cer`  certificate next to it (0 orphans). The layout and module paths were  compared byte-for-byte against the previous per-package builds and are  unchanged.
- **4 packages were skipped** (converted but not buildable on the default  kernel, unchanged by this PR): `can-isotp` (meta.broken since 5.16,  mainlined), `rust-out-of-tree-module` (requires `kernel.withRust`),
  `ethercat` and `lttng-modules` (pre-existing compile failures against  6.18, verified to fail in the compile step before the install phase).
- `nvidia-x11` is not covered: unfree, and its install rides on custom  phases rather than the `modules_install` pattern.
- `nixpkgs-review` across all  kernel package sets: **461 packages built** (the hook works unchanged  from 6.1 through 7.3, zen and xanmod). All 63 reported failures were  inspected: 52 are compile errors in driver sources on old/new kernels  (kernel API changes, e.g. `usb_driver` fields on 6.1, `cpuid_eax` on  7.2), 4 are openafs configure failures on 7.x/zen, and the 9 lttng  fixup failures do not reproduce — lttng-modules builds successfully on  6.6 both with and without this change. The 22 broken evaluations are  pre-existing `meta.broken` guards (`can-isotp` everywhere,
  per-kernel guards for it87/msi-ec/xone/sysdig/rust-out-of-tree-module).  None of the failures are install-related.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/578004
base-commit: c6e8e32fbdb53a38865a429242c3e49971404e96
