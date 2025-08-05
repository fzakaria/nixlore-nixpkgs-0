From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gst_all_1.gst-editing-services can't be cross built
Date: Tue, 05 Aug 2025 12:26:32 +0000
Message-ID: <431154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431154
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```
nix build .#pkgsCross.aarch64-multiplatform.gst_all_1.gst-editing-services
```

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/2lnk2xkv31cs0jgahdzvyk6s4245qvn7-gst-editing-services-1.26.0.tar.xz
source root is gst-editing-services-1.26.0
setting SOURCE_DATE_EPOCH to timestamp 1741724178 of file "gst-editing-services-1.26.0/ChangeLog"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching script interpreter paths in scripts/extract-release-date-from-doap-file.py
scripts/extract-release-date-from-doap-file.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/l1ab9wqjc76da1qb5qdpg1xfsq9kdjv5-gst-editing-services-aarch64-unknown-linux-gnu-1.26.0 --libdir=/nix/store/l1ab9wqjc76da1qb5qdpg1xfsq9kdjv5-gst-editing-services-aarch64-unknown-linux-gnu-1.26.0/lib --libexecdir=/nix/store/l1ab9wqjc76da1qb5qdpg1xfsq9kdjv5-gst-editing-services-aarch64-unknown-linux-gnu-1.26.0/libexec --bindir=/nix/store/l1ab9wqjc76da1qb5qdpg1xfsq9kdjv5-gst-editing-services-aarch64-unknown-linux-gnu-1.26.0/bin --sbindir=/nix/store/l1ab9wqjc76da1qb5qdpg1xfsq9kdjv5-gst-editing-services-aarch64-unknown-linux-gnu-1.26.0/sbin --includedir=/nix/store/nf2kzd22cmag9qz32invq51i99hjnbbs-gst-editing-services-aarch64-unknown-linux-gnu-1.26.0-dev/include --mandir=/nix/store/l1ab9wqjc76da1qb5qdpg1xfsq9kdjv5-gst-editing-services-aarch64-unknown-linux-gnu-1.26.0/share/man --infodir=/nix/store/l1ab9wqjc76da1qb5qdpg1xfsq9kdjv5-gst-editing-services-aarch64-unknown-linux-gnu-1.26.0/share/info --localedir=/nix/store/l1ab9wqjc76da1qb5qdpg1xfsq9kdjv5-gst-editing-services-aarch64-unknown-linux-gnu-1.26.0/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain --cross-file=/nix/store/hr9vv8yrnnbbfbam46hw71zdjv7swr45-cross-file.conf -Ddoc=disabled
The Meson build system
Version: 1.8.2
Source dir: /build/gst-editing-services-1.26.0
Build dir: /build/gst-editing-services-1.26.0/build
Build type: cross build
Project name: gst-editing-services
Project version: 1.26.0
C compiler for the host machine: aarch64-unknown-linux-gnu-gcc (gcc 14.3.0 "aarch64-unknown-linux-gnu-gcc (GCC) 14.3.0")
C linker for the host machine: aarch64-unknown-linux-gnu-gcc ld.bfd 2.44
Compiler for language c for the build machine not found.
Build machine cpu family: x86_64
Build machine cpu: x86_64
Host machine cpu family: aarch64
Host machine cpu: aarch64
Target machine cpu family: aarch64
Target machine cpu: aarch64
Library m found: YES
Compiler for C supports link arguments -Wl,-Bsymbolic-functions: YES 
Compiler for C supports link arguments -Wl,-z,nodelete: YES 
Compiler for C supports arguments -fvisibility=hidden: YES 
Compiler for C supports arguments -fno-strict-aliasing: YES 
Found pkg-config: YES (/nix/store/k1sjn801na8rvk23318ri669cqbxbinh-aarch64-unknown-linux-gnu-pkg-config-wrapper-0.29.2/bin/aarch64-unknown-linux-gnu-pkg-config) 0.29.2
Run-time dependency gstreamer-1.0 found: YES 1.26.0
Run-time dependency gstreamer-pbutils-1.0 found: YES 1.26.0
Run-time dependency gstreamer-video-1.0 found: YES 1.26.0
Run-time dependency gstreamer-audio-1.0 found: YES 1.26.0
Run-time dependency gstreamer-base-1.0 found: YES 1.26.0
Run-time dependency gstreamer-check-1.0 found: YES 1.26.0
Run-time dependency gstreamer-controller-1.0 found: YES 1.26.0
Run-time dependency gstreamer-validate-1.0 found: YES 1.26.0
Run-time dependency gio-2.0 found: YES 2.84.3
Run-time dependency gmodule-no-export-2.0 found: YES 2.84.3
Library dl found: YES
Run-time dependency libxml-2.0 found: YES 2.14.4
Program g-ir-scanner found: YES (/nix/store/hmasr6h4hy2frylcipbiyzvxq0zbya2f-gobject-introspection-wrapped-1.84.0-dev/bin/g-ir-scanner)
Program python3 found: YES (/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3)
Run-time dependency python found: YES 3.13
Message: python_abi_flags = 
Message: PY_LIB_FNAME = libpython3.13.so.1.0 (/nix/store/ds6al5mill8ay2ain1kv5m13sfyjsdr1-python3-aarch64-unknown-linux-gnu-3.13.5/lib)
Header "gst/gstconfig.h" has symbol "GST_DISABLE_GST_DEBUG" with dependency gstreamer-1.0: NO 
Message: GStreamer debug system is enabled
Compiler for C supports arguments -Waddress: YES 
Compiler for C supports arguments -Wformat: YES 
Compiler for C supports arguments -Wformat-security: YES 
Compiler for C supports arguments -Wimplicit-fallthrough=3: YES 
Compiler for C supports arguments -Winit-self: YES 
Compiler for C supports arguments -Wmissing-declarations: YES 
Compiler for C supports arguments -Wmissing-include-dirs: YES 
Compiler for C supports arguments -Wmissing-parameter-type: YES 
Compiler for C supports arguments -Wmissing-prototypes: YES 
Compiler for C supports arguments -Wno-multichar: YES 
Compiler for C supports arguments -Wold-style-definition: YES 
Compiler for C supports arguments -Wpointer-arith: YES 
Compiler for C supports arguments -Wredundant-decls: YES 
Compiler for C supports arguments -Wshift-negative-value: YES 
Compiler for C supports arguments -Wtype-limits: YES 
Compiler for C supports arguments -Wundef: YES 
Compiler for C supports arguments -Wvla: YES 
Compiler for C supports arguments -Wwrite-strings: YES 
Configuring ges-version.h using configuration
Program flex found: YES (/nix/store/bd8nq53jkv2qyrgjw3c8alqzf6131vza-flex-2.6.4/bin/flex)
Did not find pkg-config by name 'pkg-config'
Found pkg-config: NO
WARNING: Could not detect glib version, assuming 2.54. You may get build errors if your glib is older.
Did not find CMake 'cmake'
Found CMake: NO
Build-time dependency gio-2.0 found: NO (tried pkgconfig and cmake)
Program glib-compile-resources found: YES (/nix/store/adzh287p7iwf5j6l9xkffzcm9vbszjvw-glib-2.84.3-dev/bin/glib-compile-resources)
Run-time dependency gobject-introspection-1.0 found: YES 1.84.0
Build-time dependency gobject-introspection-1.0 found: NO (tried pkgconfig and cmake)
Program g-ir-scanner found: YES (/nix/store/hmasr6h4hy2frylcipbiyzvxq0zbya2f-gobject-introspection-wrapped-1.84.0-dev/bin/g-ir-scanner)
Build-time dependency gobject-introspection-1.0 found: NO (tried pkgconfig and cmake)
Program g-ir-compiler found: YES (/nix/store/hmasr6h4hy2frylcipbiyzvxq0zbya2f-gobject-introspection-wrapped-1.84.0-dev/bin/g-ir-compiler)
Run-time dependency bash-completion found: YES 2.16.0
C++ compiler for the host machine: aarch64-unknown-linux-gnu-g++ (gcc 14.3.0 "aarch64-unknown-linux-gnu-g++ (GCC) 14.3.0")
C++ linker for the host machine: aarch64-unknown-linux-gnu-g++ ld.bfd 2.44
Run-time dependency gstreamer-plugins-base-1.0 found: YES 1.26.0
Run-time dependency gstreamer-plugins-bad-1.0 found: YES 1.26.0
Program gst-validate-launcher found: NO
Program gst-tester-1.0 found: NO

tests/validate/meson.build:11:13: ERROR: Program 'gst-tester-1.0' not found or not executable
```

### Additional context

The failure is due to the fact that `gst-tester-1.0` isn't executable when cross-compiling. The logic that requires this executable can be found [here](https://gitlab.freedesktop.org/gstreamer/gstreamer/-/blob/main/subprojects/gst-editing-services/tests/validate/meson.build?ref_type=heads#L11). The executable is required when `tests` are enabled. Disabling `tests` when cross-compiling should fix this issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.8-200.fc42.x86_64, Fedora Linux, 42.20250801.0 (Sway Atomic), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: x86_64-linux
Additional system types: aarch64-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jordan/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/c47cym23n56kkss8z0ican8nynkf6cwk-lix-2.93.0/share`
 - nixpkgs: `/nix/store/gx1xw4qcjikfgygmsfj0dm4iahmf6cxk-source`

### Notify maintainers

N/A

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
GitHub: https://github.com/NixOS/nixpkgs/issues/431154
