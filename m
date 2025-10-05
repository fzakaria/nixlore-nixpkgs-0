From: "haterdotdev" <haterdotdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libvdpau-va-gl
Date: Sun, 05 Oct 2025 18:02:01 +0000
Message-ID: <448918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448918
X-GitHub-Login: haterdotdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

add libvdpau-va-gl to hardware.graphics.extraPackages

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/a6cpc6j20yxl8dlf4x8i7ndmjjlyjbc7-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/fkdw14r2s8ag80cw7x5yv67d4m8qqq2r-libvdpau-va-gl-0.4.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/fkdw14r2s8ag80cw7x5yv67d4m8qqq2r-libvdpau-va-gl-0.4.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/fkdw14r2s8ag80cw7x5yv67d4m8qqq2r-libvdpau-va-gl-0.4.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/fkdw14r2s8ag80cw7x5yv67d4m8qqq2r-libvdpau-va-gl-0.4.2/share/doc/libvdpau-va-gl -DCMAKE_INSTALL_INFODIR=/nix/store/fkdw14r2s8ag80cw7x5yv67d4m8qqq2r-libvdpau-va-gl-0.4.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/fkdw14r2s8ag80cw7x5yv67d4m8qqq2r-libvdpau-va-gl-0.4.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/fkdw14r2s8ag80cw7x5yv67d4m8qqq2r-libvdpau-va-gl-0.4.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/fkdw14r2s8ag80cw7x5yv67d4m8qqq2r-libvdpau-va-gl-0.4.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/fkdw14r2s8ag80cw7x5yv67d4m8qqq2r-libvdpau-va-gl-0.4.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/fkdw14r2s8ag80cw7x5yv67d4m8qqq2r-libvdpau-va-gl-0.4.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/fkdw14r2s8ag80cw7x5yv67d4m8qqq2r-libvdpau-va-gl-0.4.2
[33mCMake Warning (dev) at CMakeLists.txt:1 (project):
  cmake_minimum_required() should be called prior to this top-level project()
  call.  Please see the cmake-commands(7) manual for usage documentation of
  both commands.
This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
[31mCMake Error at CMakeLists.txt:2 (cmake_minimum_required):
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
 - host os: `Linux 6.16.7, NixOS, 25.11 (Xantusia), 25.11.20250917.8216b01`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/albert/.config/nix/nix.conf:/nix/store/v0caxwpklf7fx4j0qmcx5npa8rr5vrd6-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/albert/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/albert/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/albert/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/1z4f5n1xvrc32p80mc87yx0ajd7200gv-lix-2.93.3/share`
 - nixpkgs: `/nix/store/hdkvkaidxhqd6a0d8cl5njlqc09kva4r-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/448918
