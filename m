From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.gst-python can't be cross built
Date: Tue, 05 Aug 2025 14:07:41 +0000
Message-ID: <431180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431180
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```
nix build .#pkgsCross.aarch64-multiplatform.python3Packages.gst-python
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Sourcing python-remove-tests-dir-hook
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-namespaces-hook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/0l6dwnciaq9w3z3p9zd2an8cngmp5qqa-gst-python-1.26.0.tar.xz
source root is gst-python-1.26.0
setting SOURCE_DATE_EPOCH to timestamp 1741724180 of file "gst-python-1.26.0/ChangeLog"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/wr777jc5gx39dm6g37v47b0c69lscikg-69bba61e548c7a63bc18137e63e41489a7de9d36.patch
patching file plugin/gstpythonplugin.c
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/iwing2055jzinaj8wnl1yy7cyy5pzqs7-python3.13-gst-python-1.26.0-aarch64-unknown-linux-gnu --libdir=/nix/store/iwing2055jzinaj8wnl1yy7cyy5pzqs7-python3.13-gst-python-1.26.0-aarch64-unknown-linux-gnu/lib --libexecdir=/nix/store/iwing2055jzinaj8wnl1yy7cyy5pzqs7-python3.13-gst-python-1.26.0-aarch64-unknown-linux-gnu/libexec --bindir=/nix/store/iwing2055jzinaj8wnl1yy7cyy5pzqs7-python3.13-gst-python-1.26.0-aarch64-unknown-linux-gnu/bin --sbindir=/nix/store/iwing2055jzinaj8wnl1yy7cyy5pzqs7-python3.13-gst-python-1.26.0-aarch64-unknown-linux-gnu/sbin --includedir=/nix/store/70xlaq8zy3wv7s600gm699d794ylic7p-python3.13-gst-python-1.26.0-aarch64-unknown-linux-gnu-dev/include --mandir=/nix/store/iwing2055jzinaj8wnl1yy7cyy5pzqs7-python3.13-gst-python-1.26.0-aarch64-unknown-linux-gnu/share/man --infodir=/nix/store/iwing2055jzinaj8wnl1yy7cyy5pzqs7-python3.13-gst-python-1.26.0-aarch64-unknown-linux-gnu/share/info --localedir=/nix/store/iwing2055jzinaj8wnl1yy7cyy5pzqs7-python3.13-gst-python-1.26.0-aarch64-unknown-linux-gnu/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain --cross-file=/nix/store/hr9vv8yrnnbbfbam46hw71zdjv7swr45-cross-file.conf -Dpygi-overrides-dir=/nix/store/iwing2055jzinaj8wnl1yy7cyy5pzqs7-python3.13-gst-python-1.26.0-aarch64-unknown-linux-gnu/lib/python3.13/site-packages/gi/overrides -Dpython-exe=/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3.13
The Meson build system
Version: 1.8.2
Source dir: /build/gst-python-1.26.0
Build dir: /build/gst-python-1.26.0/build
Build type: cross build
Project name: gst-python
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
Found pkg-config: YES (/nix/store/k1sjn801na8rvk23318ri669cqbxbinh-aarch64-unknown-linux-gnu-pkg-config-wrapper-0.29.2/bin/aarch64-unknown-linux-gnu-pkg-config) 0.29.2
Run-time dependency gstreamer-1.0 found: YES 1.26.0
Run-time dependency gstreamer-base-1.0 found: YES 1.26.0
Run-time dependency gstreamer-analytics-1.0 found: YES 1.26.0
Run-time dependency gmodule-no-export-2.0 found: YES 2.84.3
Library dl found: YES
Run-time dependency pygobject-3.0 found: YES 3.50.0
Program /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3.13 found: YES (/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3.13)
Run-time dependency python found: YES 3.13
Run-time dependency python found: YES 3.13
Message: python_abi_flags = 
Message: PY_LIB_FNAME = libpython3.13.so.1.0 (/nix/store/ds6al5mill8ay2ain1kv5m13sfyjsdr1-python3-aarch64-unknown-linux-gnu-3.13.5/lib)
Message: pygobject overrides directory = /nix/store/iwing2055jzinaj8wnl1yy7cyy5pzqs7-python3.13-gst-python-1.26.0-aarch64-unknown-linux-gnu/lib/python3.13/site-packages/gi/overrides
Configuring config.h using configuration
Run-time dependency gstreamer-plugins-base-1.0 found: YES 1.26.0
Dependency gstreamer-1.0 found: YES 1.26.0 (cached)
Run-time dependency gstreamer-app-1.0 found: YES 1.26.0
Run-time dependency gstreamer-audio-1.0 found: YES 1.26.0
Dependency gstreamer-base-1.0 found: YES 1.26.0 (cached)
Run-time dependency gstreamer-controller-1.0 found: YES 1.26.0
Run-time dependency gstreamer-fft-1.0 found: YES 1.26.0
Run-time dependency gstreamer-net-1.0 found: YES 1.26.0
Run-time dependency gstreamer-pbutils-1.0 found: YES 1.26.0
Run-time dependency gstreamer-riff-1.0 found: YES 1.26.0
Run-time dependency gstreamer-rtp-1.0 found: YES 1.26.0
Run-time dependency gstreamer-rtsp-1.0 found: YES 1.26.0
Run-time dependency gstreamer-sdp-1.0 found: YES 1.26.0
Run-time dependency gstreamer-tag-1.0 found: YES 1.26.0
Run-time dependency gstreamer-video-1.0 found: YES 1.26.0
Run-time dependency gstreamer-webrtc-1.0 found: YES 1.26.0
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency gstreamer-rtsp-server-1.0 found: NO (tried pkgconfig and cmake)
Looking for a fallback subproject for the dependency gstreamer-rtsp-server-1.0
ERROR: Subproject gst-rtsp-server is buildable: NO

testsuite/meson.build:48:15: ERROR: Neither a subproject directory nor a gst-rtsp-server.wrap file was found.
```

### Additional context

I think this means that `doCheck` is disabled when cross-building, but this isn't propogated to Meson by disabling the tests target. That's why gst_all_1.gst-rtsp-server is missing and the project is still trying to find it.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/431180
