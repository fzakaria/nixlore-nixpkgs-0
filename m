From: "emenel" <emenel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: corto
Date: Sat, 11 Oct 2025 21:27:46 +0000
Message-ID: <451139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451139
X-GitHub-Login: emenel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Add package `corto` or one that requires it and rebuild.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/build/308810894

### Relevant log output
```console
corto> CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
corto>   Compatibility with CMake < 3.5 has been removed from CMake.
corto>
corto>   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
corto>   to tell CMake that the project requires at least <min> but has been updated
corto>   to work with policies introduced by <max> or earlier.
corto>
corto>   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
corto>
corto>
corto> -- Configuring incomplete, errors occurred!
error: builder for '/nix/store/iy4rbr6vvqwgr2g07m3vmc2wxbbkxvn1-corto-0-unstable-2024-04-05.drv' failed with exit code 1;
       last 18 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/lsw2hl4vwf54yibj5n82ll7xf1laky4n-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/xf6x6nlbnwsp7fyq18y5yszbsf0c2m8j-corto-0-unstable-2024-04-05/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/xf6x6nlbnwsp7fyq18y5yszbsf0c2m8j-corto-0-unstable-2024-04-05/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/xf6x6nlbnwsp7fyq18y5yszbsf0c2m8j-corto-0-unstable-2024-04-05/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/xf6x6nlbnwsp7fyq18y5yszbsf0c2m8j-corto-0-unstable-2024-04-05/share/doc/corto -DCMAKE_INSTALL_INFODIR=/nix/store/xf6x6nlbnwsp7fyq18y5yszbsf0c2m8j-corto-0-unstable-2024-04-05/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/xf6x6nlbnwsp7fyq18y5yszbsf0c2m8j-corto-0-unstable-2024-04-05/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/xf6x6nlbnwsp7fyq18y5yszbsf0c2m8j-corto-0-unstable-2024-04-05/include -DCMAKE_INSTALL_SBINDIR=/nix/store/xf6x6nlbnwsp7fyq18y5yszbsf0c2m8j-corto-0-unstable-2024-04-05/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/xf6x6nlbnwsp7fyq18y5yszbsf0c2m8j-corto-0-unstable-2024-04-05/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/xf6x6nlbnwsp7fyq18y5yszbsf0c2m8j-corto-0-unstable-2024-04-05/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/xf6x6nlbnwsp7fyq18y5yszbsf0c2m8j-corto-0-unstable-2024-04-05
       > CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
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
       For full logs, run 'nix log /nix/store/iy4rbr6vvqwgr2g07m3vmc2wxbbkxvn1-corto-0-unstable-2024-04-05.drv'.
```
### Additional context

Seems like part of this: https://github.com/NixOS/nixpkgs/issues/445447

### System metadata

fetching path input 'path:/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/emenel/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/emenel/.config/guix/current/etc/xdg/nix/nix.conf:/home/emenel/.guix-home/profile/etc/xdg/nix/nix.conf:/home/emenel/.guix-profile/etc/xdg/nix/nix.conf:/home/emenel/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/emenel/.nix-profile/etc/xdg/nix/nix.conf:/home/emenel/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/emenel/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/emenel/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/23a2fc0ha64j2ygaq8b9gaqc5sb0whf7-lix-2.93.3/share`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

### Notify maintainers

@nim65s

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/451139
