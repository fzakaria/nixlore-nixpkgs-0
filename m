From: "techie2000" <techie2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cen64
Date: Fri, 07 Nov 2025 18:45:29 +0000
Message-ID: <459535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459535
X-GitHub-Login: techie2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

This looks to be a `cmake` version issue.

performing `nixos-rebuild switch` raises the error shown in the log below as does `nix-shell -p cen64`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/312418046

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/p83r055z8a565jsid39za9wz3ad639gk-source
source root is source
Running phase: patchPhase
applying patch /nix/store/v06s7qp978hcw997gj77my5xx2bcqwln-cast-mi_regs-callbacks.patch
patching file bus/controller.c
applying patch /nix/store/czjlca50bvrrp0znb17mjwxsh4f36fwb-fix-thread-arg-type-for-pthread_setname_np.patch
patching file cen64.c
patching file device/device.c
patching file gdb/gdb.c
patching file os/posix/thread.h
patching file os/winapi/thread.h
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/s8wdw6v6q5qq700k66wjzbvjhkviljs9-cen64-0-unstable-2023-05-29/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/s8wdw6v6q5qq700k66wjzbvjhkviljs9-cen64-0-unstable-2023-05-29/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/s8wdw6v6q5qq700k66wjzbvjhkviljs9-cen64-0-unstable-2023-05-29/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/s8wdw6v6q5qq700k66wjzbvjhkviljs9-cen64-0-unstable-2023-05-29/share/doc/cen64 -DCMAKE_INSTALL_INFODIR=/nix/store/s8wdw6v6q5qq700k66wjzbvjhkviljs9-cen64-0-unstable-2023-05-29/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/s8wdw6v6q5qq700k66wjzbvjhkviljs9-cen64-0-unstable-2023-05-29/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/s8wdw6v6q5qq700k66wjzbvjhkviljs9-cen64-0-unstable-2023-05-29/include -DCMAKE_INSTALL_SBINDIR=/nix/store/s8wdw6v6q5qq700k66wjzbvjhkviljs9-cen64-0-unstable-2023-05-29/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/s8wdw6v6q5qq700k66wjzbvjhkviljs9-cen64-0-unstable-2023-05-29/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/s8wdw6v6q5qq700k66wjzbvjhkviljs9-cen64-0-unstable-2023-05-29/lib -DCMAKE_STRIP=/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/s8wdw6v6q5qq700k66wjzbvjhkviljs9-cen64-0-unstable-2023-05-29
CMake Error at CMakeLists.txt:9 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.


-- Configuring incomplete, errors occurred!
```
### Additional context

Looks like it should be linked to https://github.com/NixOS/nixpkgs/issues/445447 (Tracking: Build Failures with CMake 4)

### System metadata

system: "x86_64-linux"
host os: Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251102.b3d51a0
multi-user?: yes
sandbox: relaxed
version: nix-env (Nix) 2.31.2
nixpkgs: /nix/store/1wnxdqr2n1pj80lirh9pzsymslx8zd9l-source

### Notify maintainers

@414owen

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
GitHub: https://github.com/NixOS/nixpkgs/issues/459535
