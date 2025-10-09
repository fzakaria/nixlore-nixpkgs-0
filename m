From: "JesseStorms" <JesseStorms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: argtable-3.2.2
Date: Thu, 09 Oct 2025 09:26:18 +0000
Message-ID: <450223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450223
X-GitHub-Login: JesseStorms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- lock newest version of nixpkgs unstable
- attempt to build a flake where a package depends on argtable

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/308955574

### Relevant log output
```console
error: builder for '/nix/store/mpx306806hld86h6vrbgzmhpbbhidbh5-argtable-3.2.2.drv' failed with exit code 1;
       last 20 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/m2cgc3717rgd4ss9y9jc5aaabygxpvyh-source
       > source root is source
       > Running phase: patchPhase
       > patching script interpreter paths in tools/build
       > tools/build: interpreter directive changed from "#!/bin/bash" to "/nix/store/xhsnsmvh1ka5mxszd1psxq36vaanb8jy-bash-5.3p3/bin/bash"
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/8vp6m8xs0vpyqx3wpa1ni1mf9z24ai49-argtable-3.2.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/8vp6m8xs0vpyqx3wpa1ni1mf9z24ai49-argtable-3.2.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/8vp6m8xs0vpyqx3wpa1ni1mf9z24ai49-argtable-3.2.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/8vp6m8xs0vpyqx3wpa1ni1mf9z24ai49-argtable-3.2.2/share/doc/argtable -DCMAKE_INSTALL_INFODIR=/nix/store/8vp6m8xs0vpyqx3wpa1ni1mf9z24ai49-argtable-3.2.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/8vp6m8xs0vpyqx3wpa1ni1mf9z24ai49-argtable-3.2.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/8vp6m8xs0vpyqx3wpa1ni1mf9z24ai49-argtable-3.2.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/8vp6m8xs0vpyqx3wpa1ni1mf9z24ai49-argtable-3.2.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/8vp6m8xs0vpyqx3wpa1ni1mf9z24ai49-argtable-3.2.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/8vp6m8xs0vpyqx3wpa1ni1mf9z24ai49-argtable-3.2.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/strip -DCMAKE_RANLIB=/nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/ranlib -DCMAKE_AR=/nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/8vp6m8xs0vpyqx3wpa1ni1mf9z24ai49-argtable-3.2.2 -DBUILD_SHARED_LIBS:BOOL=TRUE
       > CMake Error at CMakeLists.txt:31 (cmake_minimum_required):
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
         nix log /nix/store/mpx306806hld86h6vrbgzmhpbbhidbh5-argtable-3.2.2.drv
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/ybmnblw90230yl4p0l18ghwx9ry597bz-source`

### Notify maintainers

@artuuge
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
GitHub: https://github.com/NixOS/nixpkgs/issues/450223
