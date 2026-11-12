From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ministream: fix cross compilation
Date: Thu, 12 Nov 2026 20:29:22 +0000
Message-ID: <587362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587362
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When cross compiling a NixOS ISO from `aarch64-linux` to `riscv64-linux` with `hardware.graphics.enabled = true`, I ran into this build failure with ministream:
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/4zdbkm1645ill0s3yry94m3f5f3idh19-ministream-0.99.1.tar.xz
source root is ministream-0.99.1
setting SOURCE_DATE_EPOCH to timestamp 1784042868 of file "ministream-0.99.1/tests/ms-tests.c"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/h9nx1wk639pf68z0ild52mfl0nbi408q-ministream-riscv64-unknown-linux-gnu-0.99.1 --libdir=/nix/store/h9nx1wk639pf68z0ild52mfl0nbi408q-ministream-riscv64-unknown-linux-gnu-0.99.1/lib --libexecdir=/nix/store/h9nx...
The Meson build system
Version: 1.12.1
Source dir: /build/ministream-0.99.1
Build dir: /build/ministream-0.99.1/build
Build type: cross build
Project name: ministream
Project version: 0.99.1
C compiler for the host machine: riscv64-unknown-linux-gnu-gcc (gcc 16.2.0 "riscv64-unknown-linux-gnu-gcc (GCC) 16.2.0")
C linker for the host machine: riscv64-unknown-linux-gnu-gcc ld.bfd 2.46
Compiler for language c for the build machine not found.
Build machine cpu family: aarch64
Build machine cpu: aarch64
Host machine cpu family: riscv64
Host machine cpu: riscv64
Target machine cpu family: riscv64
Target machine cpu: riscv64
Found pkg-config: YES (/nix/store/plf891k8p9n1xh7r04xm2h1ra4ynv4ph-riscv64-unknown-linux-gnu-pkg-config-wrapper-0.29.2/bin/riscv64-unknown-linux-gnu-pkg-config) 0.29.2
Run-time dependency glib-2.0 found: YES 2.90.0
Run-time dependency gobject-2.0 found: YES 2.90.0

meson.build:23:39: ERROR: Feature introspection cannot be disabled

A full log can be found at /build/ministream-0.99.1/build/meson-logs/meson-log.txt
```
This is because the `meson.can_run_host_binaries` check [here](https://gitlab.gnome.org/GNOME/ministream/-/blob/main/meson.build?ref_type=heads#L23) will fail due to no emulator being configured.

Adding `mesonEmulatorHook` fixes the issue (existing derivations like `appstream` and `tinysparql` do the same thing).

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux (cross compiled to riscv64-linux)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587362
base-commit: 3e8c7d8f6676ae731cad7f28519cc0d55711cc66
