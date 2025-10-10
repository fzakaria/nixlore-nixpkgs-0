From: "platoali" <platoali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-texture-tools: build failure
Date: Fri, 10 Oct 2025 07:45:38 +0000
Message-ID: <450596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450596
X-GitHub-Login: platoali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

nvidia-texture-tools fails to build.
```

❯  nix log /nix/store/4n3w38agv76ihdwxqxzw4fw2yc8l2z2x-nvidia-texture-tools-2.1.2-unstable-2020-12-21.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/rmk1q2j35jaq31wn8c12iar99k88nhlr-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_R>
CMake Error at CMakeLists.txt:1 (CMAKE_MINIMUM_REQUIRED):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.


-- Configuring incomplete, errors occurred!
```
This package is required for zeroad

### Steps to reproduce

add zeroad to package list in configuration file and build fails

### Expected behaviour

zeroad should be built.

### Screenshots

_No response_

### Relevant log output
```console
nvidia-texture-tools> CMake Error at CMakeLists.txt:1 (CMAKE_MINIMUM_REQUIRED):
nvidia-texture-tools>   Compatibility with CMake < 3.5 has been removed from CMake.
nvidia-texture-tools>
nvidia-texture-tools>   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
nvidia-texture-tools>   to tell CMake that the project requires at least <min> but has been updated
nvidia-texture-tools>   to work with policies introduced by <max> or earlier.
nvidia-texture-tools>
nvidia-texture-tools>   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
nvidia-texture-tools>
nvidia-texture-tools>
nvidia-texture-tools> -- Configuring incomplete, errors occurred!
error: Cannot build '/nix/store/4n3w38agv76ihdwxqxzw4fw2yc8l2z2x-nvidia-texture-tools-2.1.2-unstable-2020-12-21.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/43kxqw1pqwwz75cq4q5g2s8n7s0r46ly-nvidia-texture-tools-2.1.2-unstable-2020-12-21-lib
         /nix/store/88q0k3whyn1x458yyz1n0hjv1d065ig5-nvidia-texture-tools-2.1.2-unstable-2020-12-21
         /nix/store/h8jraqy5g73g7b4vblqir5xhasgda41l-nvidia-texture-tools-2.1.2-unstable-2020-12-21-dev
       Last 18 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/rmk1q2j35jaq31wn8c12iar99k88nhlr-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/43kxqw1pqwwz75cq4q5g2s8n7s0r46ly-nvidia-texture-tools-2.1.2-unstable-2020-12-21-lib/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/43kxqw1pqwwz75cq4q5g2s8n7s0r46ly-nvidia-texture-tools-2.1.2-unstable-2020-12-21-lib/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/43kxqw1pqwwz75cq4q5g2s8n7s0r46ly-nvidia-texture-tools-2.1.2-unstable-2020-12-21-lib/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/88q0k3whyn1x458yyz1n0hjv1d065ig5-nvidia-texture-tools-2.1.2-unstable-2020-12-21/share/doc/NV -DCMAKE_INSTALL_INFODIR=/nix/store/88q0k3whyn1x458yyz1n0hjv1d065ig5-nvidia-texture-tools-2.1.2-unstable-2020-12-21/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/88q0k3whyn1x458yyz1n0hjv1d065ig5-nvidia-texture-tools-2.1.2-unstable-2020-12-21/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/h8jraqy5g73g7b4vblqir5xhasgda41l-nvidia-texture-tools-2.1.2-unstable-2020-12-21-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/88q0k3whyn1x458yyz1n0hjv1d065ig5-nvidia-texture-tools-2.1.2-unstable-2020-12-21/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/88q0k3whyn1x458yyz1n0hjv1d065ig5-nvidia-texture-tools-2.1.2-unstable-2020-12-21/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/43kxqw1pqwwz75cq4q5g2s8n7s0r46ly-nvidia-texture-tools-2.1.2-unstable-2020-12-21-lib/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/88q0k3whyn1x458yyz1n0hjv1d065ig5-nvidia-texture-tools-2.1.2-unstable-2020-12-21 -DNVTT_SHARED:BOOL=TRUE
       > CMake Error at CMakeLists.txt:1 (CMAKE_MINIMUM_REQUIRED):
       >   Compatibility with CMake < 3.5 has been removed from CMake.
       >
       >   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
       >   to tell CMake that the project requires at least <min> but has been updated
       >   to work with policies introduced by <max> or earlier.
       >
       >   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/4n3w38agv76ihdwxqxzw4fw2yc8l2z2x-nvidia-texture-tools-2.1.2-unstable-2020-12-21.drv
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.51, NixOS, 25.11 (Xantusia), 25.11.20251007.c9b6fb7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/npsan903n6s1f30nrip3fvqkmx8fxwgg-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450596
