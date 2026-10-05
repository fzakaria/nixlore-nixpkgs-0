From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCuda.python3Packages.cuda-tile
Date: Mon, 05 Oct 2026 06:37:05 +0000
Message-ID: <570401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570401
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. `nix-build -A pkgsCuda.python3Packages.cuda-tile`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
In file included from /nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/include/python3.14/Python.h:14,
                 from /build/source/cext/check.h:9,
                 from /build/source/cext/py.h:9,
                 from /build/source/cext/xla_ffi.cpp:25:
/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/include/python3.14/pyconfig.h:2035:9: error: "_POSIX_C_SOURCE" redefined [-Werror]
 2035 | #define _POSIX_C_SOURCE 200809L
      |         ^~~~~~~~~~~~~~~
In file included from /nix/store/m38wglsqnh1mrmj2cmqa3pjb6w4yjxdi-glibc-2.44-25-dev/include/bits/libc-header-start.h:33,
                 from /nix/store/m38wglsqnh1mrmj2cmqa3pjb6w4yjxdi-glibc-2.44-25-dev/include/stdint.h:26,
                 from /nix/store/sbgpx46valz8a6max0ci55rj638a3w70-gcc-14.4.0/lib/gcc/x86_64-unknown-linux-gnu/14.4.0/include/stdint.h:9,
                 from /nix/store/ms70g1d412zdmhka1m2m6a7d4k981kw8-source/xla/ffi/api/c_api.h:20,
                 from /build/source/cext/xla_ffi.cpp:23:
/nix/store/m38wglsqnh1mrmj2cmqa3pjb6w4yjxdi-glibc-2.44-25-dev/include/features.h:319:10: note: this is the location of the previous definition
  319 | # define _POSIX_C_SOURCE        202405L
      |          ^~~~~~~~~~~~~~~
/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/include/python3.14/pyconfig.h:2074:9: error: "_XOPEN_SOURCE" redefined [-Werror]
 2074 | #define _XOPEN_SOURCE 700
      |         ^~~~~~~~~~~~~
/nix/store/m38wglsqnh1mrmj2cmqa3pjb6w4yjxdi-glibc-2.44-25-dev/include/features.h:234:10: note: this is the location of the previous definition
  234 | # define _XOPEN_SOURCE  800
      |          ^~~~~~~~~~~~~
cc1plus: all warnings being treated as errors
make[2]: *** [cext/CMakeFiles/_cext_static.dir/build.make:163: cext/CMakeFiles/_cext_static.dir/xla_ffi.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:157: cext/CMakeFiles/_cext_static.dir/all] Error 2
make: *** [Makefile:91: all] Error 2
error: command '/nix/store/ym5agj0mmih5pzrhcg4ifl4cbs98rzps-python3.14-cmake-4.4.3/bin/cmake' failed with exit code 2

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel
```

### Additional context

Seems like incompat introduced by recent glibc update, maybe.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.54, NixOS, 26.11 (Zokor), 26.11.20261003.a7868a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`

### Notify maintainers

@GaetanLepage @Prince213 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/570401
