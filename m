From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.aarch64-multiplatform.libqmi
Date: Tue, 12 May 2026 07:06:33 +0000
Message-ID: <519286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519286
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```bash
nix repl
:lf github:/nixos/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1
pkgs = legacyPackages.x86_64-linux
:b pkgs.pkgsCross.aarch64-multiplatform.libqmi
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/wpyllcmw0yd8bkg7rz3p1jwa3vn30qsw-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching script interpreter paths in build-aux/qmi-codegen/qmi-codegen
build-aux/qmi-codegen/qmi-codegen: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3>
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/dxxf0mk59k8kdsf2pxi79hv1lir12sr0-libqmi-aarch64-unknown-linux-gnu-1.38.0 --libdir=/nix/store/dxxf0mk59k8k>
The Meson build system
Version: 1.10.2
Source dir: /build/source
Build dir: /build/source/build
Build type: cross build
Project name: libqmi
Project version: 1.38.0
C compiler for the host machine: aarch64-unknown-linux-gnu-gcc (gcc 15.2.0 "aarch64-unknown-linux-gnu-gcc (GCC) 15.2.0")
C linker for the host machine: aarch64-unknown-linux-gnu-gcc ld.bfd 2.46
Compiler for language c for the build machine not found.
Build machine cpu family: x86_64
Build machine cpu: x86_64
Host machine cpu family: aarch64
Host machine cpu: aarch64
Target machine cpu family: aarch64
Target machine cpu: aarch64
Program python3 found: YES (/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3)
Program /build/source/build-aux/qmi-codegen/qmi-codegen found: YES (/build/source/build-aux/qmi-codegen/qmi-codegen)
Program /build/source/build-aux/qmi-mkenums found: YES (/build/source/build-aux/qmi-mkenums)
Compiler for C supports arguments -Wno-unused-parameter: YES
Compiler for C supports arguments -Wno-cast-function-type: YES
Compiler for C supports arguments -Wno-packed: YES
Compiler for C supports arguments -Wno-deprecated-declarations: YES
Found pkg-config: YES (/nix/store/3lyqhk44pkk408dvcszplqvnvsgfk6rd-aarch64-unknown-linux-gnu-pkg-config-wrapper-0.29.2/bin/aarch64-unknown-linux-gnu-pkg>
Run-time dependency glib-2.0 found: YES 2.86.3
Run-time dependency gio-unix-2.0 found: YES 2.86.3
Run-time dependency gio-2.0 found: YES 2.86.3
Run-time dependency gobject-2.0 found: YES 2.86.3
Run-time dependency gudev-1.0 found: YES 238
Run-time dependency bash-completion found: YES 2.17.0
Run-time dependency mbim-glib found: YES 1.34.0
Run-time dependency qrtr-glib found: YES 1.2.2
Run-time dependency gobject-introspection-1.0 found: YES 1.86.0
Configuring qmi-version.h using configuration
Found pkg-config: YES (/nix/store/3lyqhk44pkk408dvcszplqvnvsgfk6rd-aarch64-unknown-linux-gnu-pkg-config-wrapper-0.29.2/bin/aarch64-unknown-linux-gnu-pkg>
Dependency gobject-introspection-1.0 found: YES 1.86.0 (cached)
Dependency gobject-introspection-1.0 found: YES 1.86.0 (cached)
Program /nix/store/sbajnqn952sl9r80rkg7b5banbv8bbvy-gobject-introspection-wrapped-1.86.0-dev/bin/g-ir-scanner found: YES (/nix/store/sbajnqn952sl9r80rkg>
Dependency gobject-introspection-1.0 found: YES 1.86.0 (cached)
Program /nix/store/sbajnqn952sl9r80rkg7b5banbv8bbvy-gobject-introspection-wrapped-1.86.0-dev/bin/g-ir-compiler found: YES (/nix/store/sbajnqn952sl9r80rk>
Compiler for C supports arguments -Wno-empty-body: YES
Compiler for C supports arguments -Wno-sign-compare: YES
Compiler for C supports arguments -Wno-switch-default: YES
Configuring qmi-network using configuration
Configuring libqmi-glib.toml using configuration
Did not find pkg-config by name 'pkg-config'
Found pkg-config: NO
Did not find CMake 'cmake'
Found CMake: NO
Build-time dependency gi-docgen found: NO

docs/reference/libqmi-glib/meson.build:19:0: ERROR: Dependency lookup for gi-docgen with method 'pkgconfig' failed: Pkg-config for machine build machine>

A full log can be found at /build/source/build/meson-logs/meson-log.txt
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3, NixOS, 26.05 (Yarara), 26.05.20260505.549bd84`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/avx6wgw9vk5761b8zc9353pqxan82s4s-source`

### Notify maintainers

@jtojnar 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519286
