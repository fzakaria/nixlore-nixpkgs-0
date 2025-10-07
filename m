From: "michelealbrigo" <michelealbrigo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: apfs-fuse
Date: Tue, 07 Oct 2025 09:00:23 +0000
Message-ID: <449420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449420
X-GitHub-Login: michelealbrigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce
```
config = {
  environment = {
    systemPackages = with pkgs; [
      apfs-fuse
    ]
  };
};
```
### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/308955162

### Relevant log output
```console
error: Cannot build '/nix/store/nxv40ja3wrmh75cjj90kk3017srxj750-apfs-fuse-0-unstable-2023-03-12.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/a783cb8ds5kf9jacrarln9vb3r6vv6xp-apfs-fuse-0-unstable-2023-03-12
       Last 18 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/ki2r0yc8qws5h18gwj3yzpi1bxzrzya1-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/a783cb8ds5kf9jacrarln9vb3r6vv6xp-apfs-fuse-0-unstable-2023-03-12/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/a783cb8ds5kf9jacrarln9vb3r6vv6xp-apfs-fuse-0-unstable-2023-03-12/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/a783cb8ds5kf9jacrarln9vb3r6vv6xp-apfs-fuse-0-unstable-2023-03-12/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/a783cb8ds5kf9jacrarln9vb3r6vv6xp-apfs-fuse-0-unstable-2023-03-12/share/doc/Apfs -DCMAKE_INSTALL_INFODIR=/nix/store/a783cb8ds5kf9jacrarln9vb3r6vv6xp-apfs-fuse-0-unstable-2023-03-12/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/a783cb8ds5kf9jacrarln9vb3r6vv6xp-apfs-fuse-0-unstable-2023-03-12/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/a783cb8ds5kf9jacrarln9vb3r6vv6xp-apfs-fuse-0-unstable-2023-03-12/include -DCMAKE_INSTALL_SBINDIR=/nix/store/a783cb8ds5kf9jacrarln9vb3r6vv6xp-apfs-fuse-0-unstable-2023-03-12/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/a783cb8ds5kf9jacrarln9vb3r6vv6xp-apfs-fuse-0-unstable-2023-03-12/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/a783cb8ds5kf9jacrarln9vb3r6vv6xp-apfs-fuse-0-unstable-2023-03-12/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/a783cb8ds5kf9jacrarln9vb3r6vv6xp-apfs-fuse-0-unstable-2023-03-12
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
       For full logs, run:
         nix log /nix/store/nxv40ja3wrmh75cjj90kk3017srxj750-apfs-fuse-0-unstable-2023-03-12.drv
error: Cannot build '/nix/store/g1qbr7cxhdvxvx1py3n2m35b6iw12fsn-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/40gphqvq3wfkyr51i91h3ii511x5wvzl-system-path
error: Cannot build '/nix/store/f48sywknx2aszyj8m1klr41bsnjcnmw3-nixos-system-donnager-25.11.20251006.8913c16.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2d1k1lqq0assamw020q99pfpcvj0lccw-nixos-system-donnager-25.11.20251006.8913c16
```
### Additional context

Seems like a CMake problem in how the package is built....

[apfs-fuse.full.log](https://github.com/user-attachments/files/22739446/apfs-fuse.full.log)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

### Notify maintainers

@ealasu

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449420
