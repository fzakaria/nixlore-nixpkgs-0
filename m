From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vte
Date: Fri, 27 Mar 2026 21:40:06 +0000
Message-ID: <504232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504232
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

I'm trying to build vte without systemdSupport.

1. Clone nixpkgs (master branch, tested on `ffa27d76f4cda2b5ee98c6ff670352bf1f81604a
`)
2. Run `nix-build -E 'with import ./. {}; vte.override { systemdSupport = false; }'`
3. The build fails because vte still expects libsystemd.



### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/jphpqa4izmym5bmfsi5m35ff890ixnsi-vte-0.82.2.tar.xz
source root is vte-0.82.2
setting SOURCE_DATE_EPOCH to timestamp 1763850327 of file "vte-0.82.2/subprojects/fmt/.meson-subproject-wrap-hash.txt"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/kg9d96k49qlscwn4ry2gl8vrq4iifihg-0001-Add-W_EXITCODE-macro-for-non-glibc-systems.patch
patching file src/widget.cc
Hunk #1 succeeded at 39 with fuzz 2 (offset 8 lines).
applying patch /nix/store/pxhg0gzhhxriwxqskgm3l04rki5khw4p-f672ed15a88dd3e25c33aa0a5ef6f6d291a6d5c7.patch
patching file src/meson.build
Hunk #1 succeeded at 721 (offset -35 lines).
applying patch /nix/store/rwz2kszp5cmsljcp39a2ihjq3d7vqz4d-qemu-backspace.patch
patching file src/vte.cc
Hunk #1 succeeded at 5068 (offset -102 lines).
Hunk #2 succeeded at 5249 (offset -102 lines).
patching script interpreter paths in perf/1fb.sh perf/256test.sh perf/UTF-8-demo.txt perf/UTF-8-test.txt perf/bidi-demo.txt perf/bidi.sh perf/block.py perf/checkered.sh perf/deco.sh perf/devanagari.txt perf/hyperlink-demo.txt perf/img.sh perf/inc.sh perf/legacy.py perf/line-drawing-missing.sh perf/printwinsize.py perf/random.sh perf/scroll.vim perf/sgr-test.sh perf/utf8.sh perf/vim.sh src/app/meson_desktopfile.py src/parser-seq.py src/minifont-coverage.py src/modes.py
perf/256test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/6ph0zypyfc09fw6hlc1ygjvk2hv4j9vd-bash-5.3p3/bin/bash"
perf/block.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/44rn0p64x92bnnh7cwn6x6ybvflybmvz-python3-3.13.12/bin/python"
perf/deco.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/6ph0zypyfc09fw6hlc1ygjvk2hv4j9vd-bash-5.3p3/bin/bash"
perf/img.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/6ph0zypyfc09fw6hlc1ygjvk2hv4j9vd-bash-5.3p3/bin/bash"
perf/inc.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/6ph0zypyfc09fw6hlc1ygjvk2hv4j9vd-bash-5.3p3/bin/bash"
perf/legacy.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/44rn0p64x92bnnh7cwn6x6ybvflybmvz-python3-3.13.12/bin/python"
perf/printwinsize.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/44rn0p64x92bnnh7cwn6x6ybvflybmvz-python3-3.13.12/bin/python"
perf/random.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/6ph0zypyfc09fw6hlc1ygjvk2hv4j9vd-bash-5.3p3/bin/sh"
perf/sgr-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/6ph0zypyfc09fw6hlc1ygjvk2hv4j9vd-bash-5.3p3/bin/bash"
perf/utf8.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/6ph0zypyfc09fw6hlc1ygjvk2hv4j9vd-bash-5.3p3/bin/sh"
perf/vim.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/6ph0zypyfc09fw6hlc1ygjvk2hv4j9vd-bash-5.3p3/bin/sh"
src/app/meson_desktopfile.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/44rn0p64x92bnnh7cwn6x6ybvflybmvz-python3-3.13.12/bin/python3"
src/parser-seq.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/44rn0p64x92bnnh7cwn6x6ybvflybmvz-python3-3.13.12/bin/python3"
src/minifont-coverage.py: interpreter directive changed from "#!/usr/bin/python3" to "/nix/store/44rn0p64x92bnnh7cwn6x6ybvflybmvz-python3-3.13.12/bin/python3"
src/modes.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/44rn0p64x92bnnh7cwn6x6ybvflybmvz-python3-3.13.12/bin/python3"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/mcrmg0jczzx241w4db3r3f1q9lsvsyrd-vte-0.82.2 --libdir=/nix/store/mcrmg0jczzx241w4db3r3f1q9lsvsyrd-vte-0.82.2/lib --libexecdir=/nix/store/mcrmg0jczzx241w4db3r3f1q9lsvsyrd-vte-0.82.2/libexec --bindir=/nix/store/mcrmg0jczzx241w4db3r3f1q9lsvsyrd-vte-0.82.2/bin --sbindir=/nix/store/mcrmg0jczzx241w4db3r3f1q9lsvsyrd-vte-0.82.2/sbin --includedir=/nix/store/f8a6hjg47h69axp73qwgjajmfnc20yc4-vte-0.82.2-dev/include --mandir=/nix/store/mcrmg0jczzx241w4db3r3f1q9lsvsyrd-vte-0.82.2/share/man --infodir=/nix/store/mcrmg0jczzx241w4db3r3f1q9lsvsyrd-vte-0.82.2/share/info --localedir=/nix/store/mcrmg0jczzx241w4db3r3f1q9lsvsyrd-vte-0.82.2/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Ddocs=true -Dapp=true -Dgtk3=true -Dgtk4=false -D_systemd=true
[1mThe Meson build system[0m
Version: 1.9.1
Source dir: [1m/build/vte-0.82.2[0m
Build dir: [1m/build/vte-0.82.2/build[0m
Build type: [1mnative build[0m
Project name: [1mvte[0m
Project version: [1m0.82.2[0m
C compiler for the host machine: [1mgcc[0m (gcc 14.3.0 "gcc (GCC) 14.3.0")
C linker for the host machine: [1mgcc[0m ld.bfd 2.44
C++ compiler for the host machine: [1mg++[0m (gcc 14.3.0 "g++ (GCC) 14.3.0")
C++ linker for the host machine: [1mg++[0m ld.bfd 2.44
Host machine cpu family: [1mx86_64[0m
Host machine cpu: [1mx86_64[0m
Compiler for C supports arguments -std=gnu11: [1;32mYES[0m 
meson.build:148: [1;33mWARNING:[0m Consider using the built-in option for language standard version instead of using "-std=gnu11".
Compiler for C++ supports arguments -std=gnu++23: [1;32mYES[0m 
meson.build:156: [1;33mWARNING:[0m Consider using the built-in option for language standard version instead of using "-std=gnu++23".
Program python3 (dataclasses) found: [1;32mYES[0m (/nix/store/44rn0p64x92bnnh7cwn6x6ybvflybmvz-python3-3.13.12/bin/python3.13) modules: dataclasses
Header "[1msys/ioctl.h[0m" has symbol "[1mTIOCGWINSZ[0m" : [1;32mYES[0m 
Library [1mm[0m found: [1;32mYES[0m
Checking if "[1mfork[0m" compiles: [1;32mYES[0m 
Checking if "[1mgrantpt[0m" compiles: [1;32mYES[0m 
Checking if "[1mposix_openpt[0m" compiles: [1;32mYES[0m 
Checking if "[1mptsname[0m" compiles: [1;32mYES[0m 
Checking if "[1mtcgetattr[0m" compiles: [1;32mYES[0m 
Checking if "[1munlockpt[0m" compiles: [1;32mYES[0m 
Checking if "[1mexplicit_bzero[0m" compiles: [1;32mYES[0m 
Checking if "[1mfdwalk[0m" compiles: [1;31mNO[0m 
Checking if "[1mpread[0m" compiles: [1;32mYES[0m 
Checking if "[1mpwrite[0m" compiles: [1;32mYES[0m 
Checking if "[1mstrchrnul[0m" compiles: [1;32mYES[0m 
Checking if "[1mclose_range[0m" compiles: [1;32mYES[0m 
Checking if "[1mceil[0m" with dependency -lm compiles: [1;32mYES[0m 
Checking if "[1mfloor[0m" with dependency -lm compiles: [1;32mYES[0m 
Checking if "[1mround[0m" with dependency -lm compiles: [1;32mYES[0m 
Compiler for C supports arguments -Wall: [1;32mYES[0m 
Compiler for C supports arguments -Wextra: [1;32mYES[0m 
Compiler for C supports arguments -Wcast-align: [1;32mYES[0m 
Compiler for C supports arguments -Wcast-function-type: [1;32mYES[0m 
Compiler for C supports arguments -Wclobbered: [1;32mYES[0m 
Compiler for C supports arguments -Wempty-body: [1;32mYES[0m 
Compiler for C supports arguments -Wendif-labels: [1;32mYES[0m 
Compiler for C supports arguments -Werror=init-self: [1;32mYES[0m 
Compiler for C supports arguments -Werror=missing-include-dirs: [1;32mYES[0m 
Compiler for C supports arguments -Werror=pointer-arith: [1;32mYES[0m 
Compiler for C supports arguments -Wfloat-equal: [1;32mYES[0m 
Compiler for C supports arguments -Wignored-qualifiers: [1;32mYES[0m 
Compiler for C supports arguments -Winvalid-pch: [1;32mYES[0m 
Compiler for C supports arguments -Wlogical-op: [1;32mYES[0m 
Compiler for C supports arguments -Wmisleading-indentation: [1;32mYES[0m 
Compiler for C supports arguments -Wmissing-declarations: [1;32mYES[0m 
Compiler for C supports arguments -Wmissing-field-initializers: [1;32mYES[0m 
Compiler for C supports arguments -Wmissing-format-attribute: [1;32mYES[0m 
Compiler for C supports arguments -Wmissing-include-dirs: [1;32mYES[0m 
Compiler for C supports arguments -Wmissing-noreturn: [1;32mYES[0m 
Compiler for C supports arguments -Wno-deprecated-declarations: [1;32mYES[0m 
Compiler for C supports arguments -Wno-address-of-packed-member: [1;32mYES[0m 
Compiler for C supports arguments -Wno-c99-designator: [1;31mNO[0m 
Compiler for C supports arguments -Wno-missing-field-initializers: [1;32mYES[0m 
Compiler for C supports arguments -Wno-packed: [1;32mYES[0m 
Compiler for C supports arguments -Wno-switch-enum: [1;32mYES[0m 
Compiler for C supports arguments -Wno-unused-parameter: [1;32mYES[0m 
Compiler for C supports arguments -Wno-volatile: [1;31mNO[0m 
Compiler for C supports arguments -Wshadow: [1;32mYES[0m 
Compiler for C supports arguments -Wshift-negative-value: [1;32mYES[0m 
Compiler for C supports arguments -Wsign-compare: [1;32mYES[0m 
Compiler for C supports arguments -Wstrict-aliasing=2: [1;32mYES[0m 
Compiler for C supports arguments -Wtype-limits: [1;32mYES[0m 
Compiler for C supports arguments -Wundef: [1;32mYES[0m 
Compiler for C supports arguments -Wuninitialized: [1;32mYES[0m 
Compiler for C supports arguments -Wuninitialized: [1;32mYES[0m [1;34m(cached)[0m
Compiler for C supports arguments -Wunsafe-loop-optimizations: [1;32mYES[0m 
Compiler for C supports arguments -Wunused: [1;32mYES[0m 
Compiler for C supports arguments -Wunused-but-set-parameter: [1;32mYES[0m 
Compiler for C supports arguments -Wunused-but-set-variable: [1;32mYES[0m 
Compiler for C supports arguments -Wunused-function: [1;32mYES[0m 
Compiler for C supports arguments -Wunused-label: [1;32mYES[0m 
Compiler for C supports arguments -Wunused-local-typedefs: [1;32mYES[0m 
Compiler for C supports arguments -Wunused-value: [1;32mYES[0m 
Compiler for C supports arguments -Wunused-variable: [1;32mYES[0m 
Compiler for C supports arguments -Wvla: [1;32mYES[0m 
Compiler for C supports arguments -Wwrite-strings: [1;32mYES[0m 
Compiler for C supports arguments -fdiagnostics-show-option: [1;32mYES[0m 
Compiler for C supports arguments -fno-common: [1;32mYES[0m 
Compiler for C supports arguments -fno-semantic-interposition: [1;32mYES[0m 
Compiler for C supports arguments -fno-strict-aliasing: [1;32mYES[0m 
Compiler for C supports arguments -Waggregate-return: [1;32mYES[0m 
Compiler for C supports arguments -Werror=implicit-function-declaration: [1;32mYES[0m 
Compiler for C supports arguments -Werror=missing-prototypes: [1;32mYES[0m 
Compiler for C supports arguments -Wimplicit: [1;32mYES[0m 
Compiler for C supports arguments -Wimplicit-fallthrough=3: [1;32mYES[0m 
Compiler for C supports arguments -Wmissing-parameter-type: [1;32mYES[0m 
Compiler for C supports arguments -Wnested-externs: [1;32mYES[0m 
Compiler for C supports arguments -Wold-style-declaration: [1;32mYES[0m 
Compiler for C supports arguments -Wold-style-definition: [1;32mYES[0m 
Compiler for C supports arguments -Woverride-init: [1;32mYES[0m 
Compiler for C supports arguments -Wsign-compare: [1;32mYES[0m [1;34m(cached)[0m
Compiler for C supports arguments -Wstrict-prototypes: [1;32mYES[0m 
Compiler for C++ supports arguments -Wall: [1;32mYES[0m 
Compiler for C++ supports arguments -Wextra: [1;32mYES[0m 
Compiler for C++ supports arguments -Wcast-align: [1;32mYES[0m 
Compiler for C++ supports arguments -Wcast-function-type: [1;32mYES[0m 
Compiler for C++ supports arguments -Wclobbered: [1;32mYES[0m 
Compiler for C++ supports arguments -Wempty-body: [1;32mYES[0m 
Compiler for C++ supports arguments -Wendif-labels: [1;32mYES[0m 
Compiler for C++ supports arguments -Werror=init-self: [1;32mYES[0m 
Compiler for C++ supports arguments -Werror=missing-include-dirs: [1;32mYES[0m 
Compiler for C++ supports arguments -Werror=pointer-arith: [1;32mYES[0m 
Compiler for C++ supports arguments -Wfloat-equal: [1;32mYES[0m 
Compiler for C++ supports arguments -Wignored-qualifiers: [1;32mYES[0m 
Compiler for C++ supports arguments -Winvalid-pch: [1;32mYES[0m 
Compiler for C++ supports arguments -Wlogical-op: [1;32mYES[0m 
Compiler for C++ supports arguments -Wmisleading-indentation: [1;32mYES[0m 
Compiler for C++ supports arguments -Wmissing-declarations: [1;32mYES[0m 
Compiler for C++ supports arguments -Wmissing-field-initializers: [1;32mYES[0m 
Compiler for C++ supports arguments -Wmissing-format-attribute: [1;32mYES[0m 
Compiler for C++ supports arguments -Wmissing-include-dirs: [1;32mYES[0m 
Compiler for C++ supports arguments -Wmissing-noreturn: [1;32mYES[0m 
Compiler for C++ supports arguments -Wno-deprecated-declarations: [1;32mYES[0m 
Compiler for C++ supports arguments -Wno-address-of-packed-member: [1;32mYES[0m 
Compiler for C++ supports arguments -Wno-c99-designator: [1;31mNO[0m 
Compiler for C++ supports arguments -Wno-missing-field-initializers: [1;32mYES[0m 
Compiler for C++ supports arguments -Wno-packed: [1;32mYES[0m 
Compiler for C++ supports arguments -Wno-switch-enum: [1;32mYES[0m 
Compiler for C++ supports arguments -Wno-unused-parameter: [1;32mYES[0m 
Compiler for C++ supports arguments -Wno-volatile: [1;32mYES[0m 
Compiler for C++ supports arguments -Wshadow: [1;32mYES[0m 
Compiler for C++ supports arguments -Wshift-negative-value: [1;32mYES[0m 
Compiler for C++ supports arguments -Wsign-compare: [1;32mYES[0m 
Compiler for C++ supports arguments -Wstrict-aliasing=2: [1;32mYES[0m 
Compiler for C++ supports arguments -Wtype-limits: [1;32mYES[0m 
Compiler for C++ supports arguments -Wundef: [1;32mYES[0m 
Compiler for C++ supports arguments -Wuninitialized: [1;32mYES[0m 
Compiler for C++ supports arguments -Wuninitialized: [1;32mYES[0m [1;34m(cached)[0m
Compiler for C++ supports arguments -Wunsafe-loop-optimizations: [1;32mYES[0m 
Compiler for C++ supports arguments -Wunused: [1;32mYES[0m 
Compiler for C++ supports arguments -Wunused-but-set-parameter: [1;32mYES[0m 
Compiler for C++ supports arguments -Wunused-but-set-variable: [1;32mYES[0m 
Compiler for C++ supports arguments -Wunused-function: [1;32mYES[0m 
Compiler for C++ supports arguments -Wunused-label: [1;32mYES[0m 
Compiler for C++ supports arguments -Wunused-local-typedefs: [1;32mYES[0m 
Compiler for C++ supports arguments -Wunused-value: [1;32mYES[0m 
Compiler for C++ supports arguments -Wunused-variable: [1;32mYES[0m 
Compiler for C++ supports arguments -Wvla: [1;32mYES[0m 
Compiler for C++ supports arguments -Wwrite-strings: [1;32mYES[0m 
Compiler for C++ supports arguments -fdiagnostics-show-option: [1;32mYES[0m 
Compiler for C++ supports arguments -fno-common: [1;32mYES[0m 
Compiler for C++ supports arguments -fno-semantic-interposition: [1;32mYES[0m 
Compiler for C++ supports arguments -fno-strict-aliasing: [1;32mYES[0m 
Compiler for C++ supports arguments -Wimplicit-fallthrough=5: [1;32mYES[0m 
Compiler for C++ supports arguments -Wnon-virtual-dtor: [1;32mYES[0m 
Compiler for C++ supports arguments -Wstrict-null-sentinel: [1;32mYES[0m 
Compiler for C++ supports arguments -fvisibility-inlines-hidden: [1;32mYES[0m 
Compiler for C++ supports arguments -fvisibility=hidden: [1;32mYES[0m 
Compiler for C++ supports arguments -fvisibility-inlines-hidden: [1;32mYES[0m [1;34m(cached)[0m
Compiler for C++ supports arguments -fvisibility=hidden: [1;32mYES[0m [1;34m(cached)[0m
Compiler for C supports arguments -Werror=format=2 -Werror=format-nonliteral -Werror=format-security: [1;32mYES[0m 
Compiler for C++ supports arguments -Werror=format=2 -Werror=format-nonliteral -Werror=format-security: [1;32mYES[0m 
Checking if "[1mexcess precision check[0m" compiles: [1;31mNO[0m 
meson.build:617: [1;33mWARNING:[0m Consider using the built-in warning_level option instead of using "-Wall".
meson.build:617: [1;33mWARNING:[0m Consider using the built-in warning_level option instead of using "-Wextra".
meson.build:618: [1;33mWARNING:[0m Consider using the built-in warning_level option instead of using "-Wall".
meson.build:618: [1;33mWARNING:[0m Consider using the built-in warning_level option instead of using "-Wextra".
Compiler for C supports link arguments -Wl,-Bsymbolic: [1;32mYES[0m 
Compiler for C++ supports link arguments -Wl,-Bsymbolic: [1;32mYES[0m 
Compiler for C supports link arguments -Wl,-Bsymbolic-functions: [1;32mYES[0m 
Compiler for C++ supports link arguments -Wl,-Bsymbolic-functions: [1;32mYES[0m 
Compiler for C supports link arguments -fstack-protector: [1;32mYES[0m 
Compiler for C++ supports link arguments -fstack-protector: [1;32mYES[0m 
Compiler for C supports link arguments -fstack-protector-strong: [1;32mYES[0m 
Compiler for C++ supports link arguments -fstack-protector-strong: [1;32mYES[0m 
Found pkg-config: [1;32mYES[0m [1m(/nix/store/x06h0jfzv99c3dmb8pj8wbmy0v9wj6bd-pkg-config-wrapper-0.29.2/bin/pkg-config)[0m [1;34m0.29.2[0m
Run-time dependency [1mcairo[0m found: [1;32mYES[0m [36m1.18.4[0m
Run-time dependency [1mcairo-gobject[0m found: [1;32mYES[0m [36m1.18.4[0m
Run-time dependency [1mgio-2.0[0m found: [1;32mYES[0m [36m2.86.3[0m
Run-time dependency [1mglib-2.0[0m found: [1;32mYES[0m [36m2.86.3[0m
Run-time dependency [1mgobject-2.0[0m found: [1;32mYES[0m [36m2.86.3[0m
Run-time dependency [1mpango[0m found: [1;32mYES[0m [36m1.57.0[0m
Run-time dependency [1mlibpcre2-8[0m found: [1;32mYES[0m [36m10.46[0m
Run-time dependency [1mthreads[0m found: [1;32mYES[0m
Run-time dependency [1mliblz4[0m found: [1;32mYES[0m [36m1.10.0[0m
Run-time dependency [1msimdutf[0m found: [1;32mYES[0m [36m7.7.0[0m
Run-time dependency [1mfmt[0m found: [1;32mYES[0m [36m11.2.0[0m
Run-time dependency [1mfribidi[0m found: [1;32mYES[0m [36m1.0.16[0m
Run-time dependency [1mgnutls[0m found: [1;32mYES[0m [36m3.8.12[0m
Run-time dependency [1mgtk+-3.0[0m found: [1;32mYES[0m [36m3.24.51[0m
Run-time dependency [1micu-uc[0m found: [1;32mYES[0m [36m76.1[0m
Did not find CMake 'cmake'
Found CMake: [1;31mNO[0m
Run-time dependency [1mlibsystemd[0m found: [1;31mNO[0m (tried pkgconfig)

meson.build:719:16: [1;31mERROR:[0m Dependency "libsystemd" not found, tried pkgconfig

A full log can be found at [1m/build/vte-0.82.2/build/meson-logs/meson-log.txt[0m
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.77, NixOS, 25.11 (Xantusia), 25.11.8171.a593dd828e01`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/leana/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/leana/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/leana/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/leana/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/awp14xgxmvppj6yycj42zswalq2aazfa-lix-2.93.3/share`
 - nixpkgs: `/nix/store/x32h99p6blm7ri40yqyh30fxvswahy9j-source`



### Notify maintainers

@antono (sorry for the ping in nixos/nix, I mistakenly opened the issue there.)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504232
