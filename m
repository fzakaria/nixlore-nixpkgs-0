From: "joeljosephreji" <joeljosephreji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tenacity 1.3.4
Date: Fri, 14 Nov 2025 08:46:36 +0000
Message-ID: <461508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461508
X-GitHub-Login: joeljosephreji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

tenacity is failing to build

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/313262898

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/qglwmfrnmyjw0s11q6h4a9rjc1jal10h-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/81sy01jkjl6lsw2d7xr69644k93placd-tenacity-1.3.4/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/81sy01jkjl6lsw2d7xr69644k93placd-tenacity-1.3.4/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/81sy01jkjl6lsw2d7xr69644k93placd-tenacity-1.3.4/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/81sy01jkjl6lsw2d7xr69644k93placd-tenacity-1.3.4/share/doc/Tenacity -DCMAKE_INSTALL_INFODIR=/nix/store/81sy01jkjl6lsw2d7xr69644k93placd-tenacity-1.3.4/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/81sy01jkjl6lsw2d7xr69644k93placd-tenacity-1.3.4/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/81sy01jkjl6lsw2d7xr69644k93placd-tenacity-1.3.4/include -DCMAKE_INSTALL_SBINDIR=/nix/store/81sy01jkjl6lsw2d7xr69644k93placd-tenacity-1.3.4/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/81sy01jkjl6lsw2d7xr69644k93placd-tenacity-1.3.4/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/81sy01jkjl6lsw2d7xr69644k93placd-tenacity-1.3.4/lib -DCMAKE_STRIP=/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/81sy01jkjl6lsw2d7xr69644k93placd-tenacity-1.3.4 -DCMAKE_SKIP_BUILD_RPATH=ON -DVCPKG=OFF
-- Could NOT find Git (missing: GIT_EXECUTABLE) 
Hint: The project() command has not yet been called.  It sets up system-specific search paths.
-- Searching for dependencies from system, not using vcpkg.
-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - failed
-- Check for working C compiler: /nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/gcc
-- Check for working C compiler: /nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/gcc - broken
CMake Error at /nix/store/44rvi6xdaaj9ii92n1crrdvj73nw9pbg-cmake-4.1.2/share/cmake-4.1/Modules/CMakeTestCCompiler.cmake:67 (message):
  The C compiler

    "/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/gcc"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: '/build/source/build/CMakeFiles/CMakeScratch/TryCompile-Z3L3X9'
    
    Run Build Command(s): /nix/store/vxwqyks8zxk7j8dv7n2wcrm73r55f6fw-ninja-1.13.1/bin/ninja -v cmTC_c234c
    [1/2] /nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/gcc    -o CMakeFiles/cmTC_c234c.dir/testCCompiler.c.o -c /build/source/build/CMakeFiles/CMakeScratch/TryCompile-Z3L3X9/testCCompiler.c
    [2/2] : && /nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/gcc   CMakeFiles/cmTC_c234c.dir/testCCompiler.c.o -o cmTC_c234c   && :
    FAILED: [code=1] cmTC_c234c 
    : && /nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/gcc   CMakeFiles/cmTC_c234c.dir/testCCompiler.c.o -o cmTC_c234c   && :
    /nix/store/asc30cdibhz4d82jv1bgaadfv529xqli-binutils-2.44/bin/ld: cannot find -lpostproc: No such file or directory
    collect2: error: ld returned 1 exit status
    ninja: build stopped: subcommand failed.
    
    



  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:182 (project)


-- Configuring incomplete, errors occurred!
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11.20251111.9da7f1c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/cjjpqrp9xy44j5fjh3mygyxy3i7mslj2-source`

### Notify maintainers

@IreneKnapp 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/461508
