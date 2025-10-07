From: "wadsaek" <wadsaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: netcoredbg
Date: Tue, 07 Oct 2025 10:08:39 +0000
Message-ID: <449448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449448
X-GitHub-Login: wadsaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix build github:nixos/nixpkgs/nixos-unstable#netcoredbg`

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/309047264

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/a5wrp18nxdlhwjlm4svcxnwb34kix4f1-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configureNuget
@nix { "action": "setPhase", "phase": "configureNuget" }
The template "NuGet Config" was created successfully.

Processing post-creation actions...


Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/d6j08szyynf4lclivcc9q7fcd29mlgkp-netcoredbg-3.1.2-1054/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/d6j08szyynf4lclivcc9q7fcd29mlgkp-netcoredbg-3.1.2-1054/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/d6j08szyynf4lclivcc9q7fcd29mlgkp-netcoredbg-3.1.2-1054/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/d6j08szyynf4lclivcc9q7fcd29mlgkp-netcoredbg-3.1.2-1054/share/doc/netcoredbg -DCMAKE_INSTALL_INFODIR=/nix/store/d6j08szyynf4lclivcc9q7fcd29mlgkp-netcoredbg-3.1.2-1054/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/d6j08szyynf4lclivcc9q7fcd29mlgkp-netcoredbg-3.1.2-1054/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/d6j08szyynf4lclivcc9q7fcd29mlgkp-netcoredbg-3.1.2-1054/include -DCMAKE_INSTALL_SBINDIR=/nix/store/d6j08szyynf4lclivcc9q7fcd29mlgkp-netcoredbg-3.1.2-1054/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/d6j08szyynf4lclivcc9q7fcd29mlgkp-netcoredbg-3.1.2-1054/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/d6j08szyynf4lclivcc9q7fcd29mlgkp-netcoredbg-3.1.2-1054/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/d6syhmcp4rldmcc9bk42zssndi4q7kwq-clang-wrapper-21.1.1/bin/strip -DCMAKE_RANLIB=/nix/store/d6syhmcp4rldmcc9bk42zssndi4q7kwq-clang-wrapper-21.1.1/bin/ranlib -DCMAKE_AR=/nix/store/d6syhmcp4rldmcc9bk42zssndi4q7kwq-clang-wrapper-21.1.1/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/d6j08szyynf4lclivcc9q7fcd29mlgkp-netcoredbg-3.1.2-1054 -DCORECLR_DIR=/nix/store/c7s490hbylvdlw2w3ik4r9sv5lvd61kx-source/src/coreclr -DDOTNET_DIR=/nix/store/wl2qwz77rhzvi9wd97316achla40csvm-dotnet-sdk-wrapped-8.0.414/share/dotnet -DBUILD_MANAGED=0
[31mCMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

[0m
-- Configuring incomplete, errors occurred!
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9-zen1, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

### Notify maintainers

@leo60228 @konradmalik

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449448
