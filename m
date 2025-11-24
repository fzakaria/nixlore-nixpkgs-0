From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mongodb (openssl configure issue)
Date: Mon, 24 Nov 2025 01:20:47 +0000
Message-ID: <464425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464425
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

since the last staging merge (nixpkgs revision 050e09e

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/zrmxs12rn3xfpgs20qixln8dk7sg9ns8-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/3yznpzvy42jjyl4skkalk3xv50c6ajz1-mongodb7-SConstruct.patch
patching file SConstruct
Hunk #3 succeeded at 3527 (offset -11 lines).
applying patch /nix/store/ki54ygw5b1ynd6xn5f0qp40i4bdkapmf-mongodb-python312.patch
patching file buildscripts/moduleconfig.py
Hunk #2 succeeded at 70 (offset -1 lines).
applying patch /nix/store/i3ab5s7ww3gx4qpnnbikl07ndh8g857b-mozjs-noavx.patch
patching file src/third_party/mozjs/SConscript
Hunk #1 succeeded at 146 (offset 1 line).
patching file src/third_party/mozjs/extract/mozglue/misc/SIMD.cpp
substituteStream() in derivation mongodb-7.0.25: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'SConstruct')
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./src/third_party/unwind/dist/config/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./src/third_party/cares/dist/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./src/third_party/gperftools/dist/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./src/third_party/unwind/dist/config/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./src/third_party/cares/dist/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./src/third_party/gperftools/dist/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing libtool script ./src/third_party/unwind/dist/config/ltmain.sh
fixing libtool script ./src/third_party/cares/dist/ltmain.sh
fixing libtool script ./src/third_party/gperftools/dist/ltmain.sh
./src/third_party/unwind/dist/configure
./src/third_party/cares/dist/configure
./src/third_party/gperftools/dist/configure
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
scons build flags: -j72 --release --ssl --wiredtiger=on --js-engine=mozjs --use-sasl-client --disable-warnings-as-errors VARIANT_DIR=nixos --link-model=static MONGO_VERSION=7.0.25 --use-system-boost --use-system-snappy --use-system-yaml --use-system-zlib --use-system-tcmalloc CC=gcc CXX=g++ AR=ar DESTDIR=/nix/store/6acn809lwlcsz9qxh5kx76wh9zp4qnzb-mongodb-7.0.25
scons: Reading SConscript files ...
/build/source/SConstruct:5533: SyntaxWarning: invalid escape sequence '\,'
  pattern = "exec\\(open\\(['\"](.*)['\"]\, ['\"][a-z]+['\"]\\).read\\(\\)\\)"
/build/source/SConstruct:22: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.
  from pkg_resources import parse_version
scons: running with args /nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 /nix/store/s98dmrrpcnyh857axjgh7cz8x1l082ww-scons-4.10.0/bin/scons -j72 --release --ssl --wiredtiger=on --js-engine=mozjs --use-sasl-client --disable-warnings-as-errors VARIANT_DIR=nixos --link-model=static MONGO_VERSION=7.0.25 --use-system-boost --use-system-snappy --use-system-yaml --use-system-zlib --use-system-tcmalloc CC=gcc CXX=g++ AR=ar DESTDIR=/nix/store/6acn809lwlcsz9qxh5kx76wh9zp4qnzb-mongodb-7.0.25
WARNING: The build_metrics tool might not work as intended due to a failed import:
No module named 'jsonschema'
Mkdir("build/scons")
scons version: 4.10.0
python version: 3 13 9 'final' 0
Mkdir("build/tmp_test_data")
CC is gcc
gcc found in $PATH at /nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/gcc
CXX is g++
g++ found in $PATH at /nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/g++
Checking if dev env is valid... skipped
Checking if C++ compiler "g++" is GCC... yes
Checking if C compiler "gcc" is GCC... yes
Detected a x86_64 processor
Checking if target OS linux is supported by the toolchain... yes
Checking if C compiler is GCC 11.3 or newer...yes
Checking if C++ compiler is GCC 11.3 or newer...yes
Checking whether the C compiler works... yes
Checking whether the C++ compiler works... yes
Checking that the C++ compiler can link a C++ program... yes
Checking if C compiler supports -Wno-unused-local-typedefs... yes
Checking if C compiler supports -Wno-unused-function... yes
Checking if C compiler supports -Wno-unused-private-field... no
Checking if C compiler supports -Wno-deprecated-declarations... yes
Checking if C compiler supports -Wno-tautological-constant-out-of-range-compare... no
Checking if C compiler supports -Wno-tautological-constant-compare... no
Checking if C compiler supports -Wno-tautological-unsigned-zero-compare... no
Checking if C compiler supports -Wno-tautological-unsigned-enum-zero-compare... no
Checking if C compiler supports -Wno-unused-const-variable... yes
Checking if C compiler supports -Wno-unused-but-set-variable... yes
Checking if C compiler supports -Wno-missing-braces... yes
Checking if C compiler supports -Wno-inconsistent-missing-override... no
Checking if C compiler supports -Wno-potentially-evaluated-expression... no
Checking if C++ compiler supports -Wpessimizing-move... yes
Checking if C++ compiler supports -Wno-maybe-uninitialized... yes
Checking if C++ compiler supports -Wno-undefined-var-template... no
Checking if C++ compiler supports -Wno-instantiation-after-specialization... no
Checking if C compiler supports -Wno-unused-lambda-capture... no
Checking if C++ compiler supports -fsized-deallocation... yes
Checking if C++ compiler supports -Wno-defaulted-function-deleted... no
Checking if C++ compiler supports -Wunused-exception-parameter... no
Checking if C++ compiler supports -Wno-deprecated... yes
Checking if C++ compiler supports -Wno-deprecated-builtins... no
Checking if -Wnon-virtual-dtor works reasonably... no
Checking if C compiler supports -fstack-protector-strong... yes
Checking if we are using libstdc++... yes
Checking if C++ compiler supports -std=c++20... yes
Checking if C compiler supports -std=c11... yes
WARNING: System versions of C++ libraries must be compiled with C++20 support
Checking for C++20... yes
Checking for memset_s... no
Checking for C function strnlen()... yes
Checking for C function explicit_bzero()... yes
Checking for libstdc++ 5.3.0 or better... yes
Checking if we are on a POSIX system... yes
Checking if the POSIX monotonic clock is supported... yes
Checking off_t is 8 bytes... yes
Checking if C compiler supports -gdwarf64... yes
Checking that DWARF64 format is viable... (cached) no
Checking if C compiler supports -fdebug-types-section... yes
Checking if linker supports -Wl,--no-threads... no
Checking if linker supports --Wl,--threads=1... no
Checking if linker supports -Wl,--build-id... yes
Checking if linker supports -Wl,--hash-style=gnu... yes
Checking if linker supports -Wl,-z,noexecstack... yes
Checking if linker supports -Wl,--warn-execstack... yes
Checking if linker supports -Wl,-z,relro... yes
Checking if C compiler supports -Wa,--nocompress-debug-sections... yes
Checking elf.h for SHF_COMPRESSED... yes
Checking if linker supports -Wl,--compress-debug-sections=none... yes
Checking for glibc with non-broken _FORTIFY_SOURCE...yes
Checking whether to define __STDC_LIMIT_MACROS... no
Checking whether to define __STDC_CONSTANT_MACROS... no
Checking whether to define __STDC_FORMAT_MACROS... no
Checking if C compiler supports -fno-builtin-memcmp... yes
Checking if pthread_setname_np is supported... yes
Checking for C library crypto... no
Couldn't find OpenSSL crypto.h header and library
See /build/source/build/scons/config.log for details
```
### Additional context

it seems to be an openssl issue, but there are concerning warnings further up about bad escapes that may be involved

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.11 (Xantusia), 25.11.20251116.50a96ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/qjg5hnnkydk3mri5k6rydhj08x9s7xya-source`

### Notify maintainers

@offlinehacker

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
GitHub: https://github.com/NixOS/nixpkgs/issues/464425
