From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: imgbrd-grabber
Date: Fri, 10 Oct 2025 02:00:26 +0000
Message-ID: <450520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450520
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Build `imgbrd-grabber` after the CMake 4 migration.
2. It fails due to CMake version.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/build/308840307

### Relevant log output
```console
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/h6kaklx5xy44qvqv40ldws0m9603w7xm-source
source root is source/src
Running phase: patchPhase
applying patch /nix/store/5qcbfayr178581v1cqxr081wvnnsc17y-fix-for-qt6.patch
patching file cli/vendor/qcommandlinecommandparser/qcommandlinecommandparser.cpp
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/c919b5pvy2iycnwn7ci3vvw5j8c3nlqx-imgbrd-grabber-7.13.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/c919b5pvy2iycnwn7ci3vvw5j8c3nlqx-imgbrd-grabber-7.13.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/c919b5pvy2iycnwn7ci3vvw5j8c3nlqx-imgbrd-grabber-7.13.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/c919b5pvy2iycnwn7ci3vvw5j8c3nlqx-imgbrd-grabber-7.13.0/share/doc/Grabber -DCMAKE_INSTALL_INFODIR=/nix/store/c919b5pvy2iycnwn7ci3vvw5j8c3nlqx-imgbrd-grabber-7.13.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/c919b5pvy2iycnwn7ci3vvw5j8c3nlqx-imgbrd-grabber-7.13.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/c919b5pvy2iycnwn7ci3vvw5j8c3nlqx-imgbrd-grabber-7.13.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/c919b5pvy2iycnwn7ci3vvw5j8c3nlqx-imgbrd-grabber-7.13.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/c919b5pvy2iycnwn7ci3vvw5j8c3nlqx-imgbrd-grabber-7.13.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/c919b5pvy2iycnwn7ci3vvw5j8c3nlqx-imgbrd-grabber-7.13.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/c919b5pvy2iycnwn7ci3vvw5j8c3nlqx-imgbrd-grabber-7.13.0 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/1imxlklfysvnwvr7lzzscvmylfi1lxpi-qttools-6.9.2 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/1imxlklfysvnwvr7lzzscvmylfi1lxpi-qttools-6.9.2
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.


-- Configuring incomplete, errors occurred!
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.49-xanmod1, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.11.2) 2.31.1`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

### Notify maintainers

@evanjs @luftmensch-luftmensch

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
GitHub: https://github.com/NixOS/nixpkgs/issues/450520
