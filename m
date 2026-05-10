From: "holdenrohrer" <holdenrohrer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa: libGLX_mesa returns NULL FBConfigs after llvm-21.1.8 toolchain drift on nixpkgs-unstable
Date: Sun, 10 May 2026 04:57:20 +0000
Message-ID: <518574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518574
X-GitHub-Login: holdenrohrer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

On current `nixos-unstable`, mesa's `libGLX_mesa.so.0` returns NULL from `__glXMain`. Downstream: `glXQueryServerString` returns NULL, `glXGetFBConfigs` returns 0 configs, and any Qt/GLX app dies with `qt.glx: qglx_findConfig: Failed to finding matching FBConfig`. **KDE Plasma 5 SIGABRTs immediately at session startup** (kwin_x11 and plasmashell both die, taking the desktop with them).

I bisected this between two adjacent nixpkgs commits and isolated the trigger to **`pkgs.llvmPackages_21.libllvm`**. The llvm-21.1.8 source is identical and the runtime `libLLVM.so.21.1` is byte-identical between the two builds, but `out/bin/llvm-tblgen` (and other `out` binaries) drift due to changes in transitive build deps (cmake, ninja, python3, stdenv-linux all rebuilt at the same versions). mesa invokes `llvm-tblgen` during code generation, so it picks up the differently-compiled tool and ends up with a broken `libGLX_mesa.so.0`.

I'm aware bit-for-bit reproducibility isn't a guarantee in nixpkgs. Filing because the consequence here is unusually severe (silent GLX failure → KDE sessions die at startup) and the trigger is well-isolated.

### Steps to reproduce

1. Save the following nix expression as `repro.nix`:
   ```nix
   let
     pkgsOld = import (builtins.fetchTarball
       "https://github.com/NixOS/nixpkgs/archive/b71c3965ae02e6788567965c91976020509a0710.tar.gz") {};
     pkgsNew = import (builtins.fetchTarball
       "https://github.com/NixOS/nixpkgs/archive/882a7e9c12aaa86e8e0a414ba0147d628e2c561d.tar.gz") {};
   in {
     # GOOD: mesa-26.0.5 built against pkgsOld llvm
     good = pkgsOld.mesa;
     # BAD: same mesa source, same llvm headers, byte-identical libLLVM.so.21.1.
     # Only `out` output of llvm-21.1.8 differs.
     bad = pkgsOld.mesa.override {
       llvmPackages = pkgsOld.llvmPackages // {
         libllvm = pkgsNew.llvmPackages.libllvm;
       };
     };
   }
   ```
2. Save this minimal C test as `fbtest.c`:
   ```c
   #include <stdio.h>
   #include <X11/Xlib.h>
   #include <GL/glx.h>
   int main(void) {
       Display *d = XOpenDisplay(NULL);
       if (!d) return 1;
       int n = -1;
       GLXFBConfig *fbs = glXGetFBConfigs(d, 0, &n);
       const char *v = glXQueryServerString(d, 0, GLX_VENDOR);
       printf("FBConfigs=%d vendor=|%s|\n", n, v ? v : "(NULL)");
       return 0;
   }
   ```
3. Build it: `gcc -o fbtest fbtest.c -lX11 -lGL`.

4. Build both mesa variants:
   ```bash
   GOOD=$(nix-build repro.nix -A good --no-out-link)
   BAD=$(nix-build repro.nix -A bad  --no-out-link)
   ```
5. Run a plain Xvfb (no GPU needed):
   ```bash
   Xvfb :99 -screen 0 1024x768x24 +extension GLX +extension RENDER &
   ```
6. Run `fbtest` against each:
   ```bash
   DISPLAY=:99 LD_LIBRARY_PATH=$GOOD/lib ./fbtest
   # → FBConfigs=240 vendor=|SGI|
   DISPLAY=:99 LD_LIBRARY_PATH=$BAD/lib  ./fbtest
   # → FBConfigs=-1 vendor=|(NULL)|
   ```
### Expected behaviour

`glXGetFBConfigs` should return >0 FBConfigs. `glXQueryServerString` should return a non-NULL vendor string (typically `SGI`). Qt/KDE GLX apps should start normally.

### Screenshots

_No response_

### Relevant log output
```console
mesa's internal logging is silent — the failure happens in `__glXMain` before any logging path runs. Even with the kitchen sink:


LIBGL_DEBUG=verbose MESA_DEBUG=1 MESA_LOG_FILE=stderr fbtest
[bare]          FBConfigs=-1 vendor=|(NULL)|


…produces no diagnostic output at all. From `LD_DEBUG=files`, the BAD build attempts to dlopen `libdrm_amdgpu.so.1` and `libdrm_intel.so.1` that the GOOD build doesn't, then libglvnd falls back to looking for `libGLX_indirect.so.0` (also missing).

Qt downstream then aborts:


qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat
Could not initialize GLX
```
### Additional context

### Diff between old and new llvm-21.1.8

Drv-level: `args`, `builder`, `cmakeFlags`, `LDFLAGS`, `NIX_HARDENING_ENABLE`, `hardeningDisable`, `outputs`, all `*Phase`/`postInstall`/`postPatch` strings, `patches`, and `propagatedBuildInputs` are all **identical** between the two builds.

`inputDrvs` differ in store hashes, but the package versions are identical: cmake-4.1.2, ninja-1.13.2, python3-3.13.12, ncurses-6.6, zlib-1.3.2, libxml2-2.15.1, libffi-3.5.2, libpfm-4.13.0, llvm-tblgen-21.1.8 bootstrap, libbfd-plugin-api-header, update-autotools-gnu-config-scripts-hook, which-2.23, bash-5.3p9, **stdenv-linux** (no version bump but rebuilt).

Output diff:

| Path | Old size | New size |
|---|---|---|
| `lib/libLLVM.so.21.1` | 188 217 688 | 188 217 688 (**byte-identical**) |
| `bin/opt` | 389 688 | 385 592 |
| `bin/llvm-tblgen` | 5 624 560 | 5 624 560 (**same size, bytes differ at offset 860+**) |
| `bin/llvm-undname` | 47 432 | 51 528 |
| `bin/yaml-bench` | 533 912 | 529 816 |
| `bin/llvm-config` | (differs, embeds prefix path) | (differs) |
| `lib/cmake/llvm/LLVMConfig.cmake` | embeds old paths | embeds new paths |

All llvm headers, .cmake modules other than `LLVMConfig`, and the runtime `libLLVM.so.21.1` are byte-identical. `llvm-tblgen-src-21.1.8` content (the source tree fed into the tblgen build) is also byte-identical between the two. So the divergence happens during compilation of the build-time tools, not in the source or in the final runtime library.

### How mesa picks this up

mesa's `meson.build` does `dep_llvm = dependency('llvm', ...)`, which under cmake-find resolves to `LLVMConfig.cmake`'s `LLVM_TOOLS_BINARY_DIR` and friends. mesa's build phase invokes `${LLVM_TOOLS_BINARY_DIR}/llvm-tblgen` for code generation. Different `llvm-tblgen` binary → potentially different generated code → different `libGLX_mesa.so.0` and `libgallium.so` output bytes.

### Investigation summary

- mesa source bisect by canonical nixpkgs version-pin commits initially pointed at mesa-26.0.6, but the disambiguation test (**mesa-26.0.5 src + new libllvm = BAD**) ruled mesa source out.
- Swapped every direct mesa `buildInput` back to pkgsOld individually and as groups (libgbm, libglvnd, libdrm, vulkan-loader, X libs, wayland deps, expat, libpng, etc.) — none alone fixes it. Only `llvmPackages.libllvm` swap flips the result.
- Verified `libLLVM.so.21.1` is byte-identical between the two builds.
- Verified `llvm-tblgen-src-21.1.8` is byte-identical between the two builds.

Forward direction is clean: pkgsOld base + only new libllvm = BAD. Reverse (pkgsNew base + only old llvmPackages) is also BAD, hinting that another `nativeBuildInput`-side dep also drifted in a way that matters; we didn't have time to bisect `nativeBuildInputs`.

### Workaround for affected users

Pin mesa to a commit before the toolchain drift:
```nix
nixpkgs-mesa.url = "github:NixOS/nixpkgs/b71c3965ae02e6788567965c91976020509a0710";
```
Gives mesa-26.0.5 with a libllvm not yet drifted.

### Upstreaming

mesa may be more sensitive to small `llvm-tblgen` behavior differences than expected — could be worth a parallel report upstream to mesa.

### Out of scope (already ruled out)

Tested swaps that did NOT fix it: libgbm, libglvnd, libdrm individually; all Group A (16 GL/X libs) at once; stdenv (gcc/glibc/cc-wrapper) of mesa itself.

Tested env vars / runtime config that did NOT help: `XInitThreads()` (rules out mesa commit `30b98a7` thread-safe-init refusal), `LIBGL_ALWAYS_SOFTWARE=1`, `MESA_LOADER_DRIVER_OVERRIDE=swrast`, `LIBGL_DRI3_DISABLE=1`, `__GLX_VENDOR_LIBRARY_NAME=mesa`, `GALLIUM_DRIVER=llvmpipe`, `DRI_PRIME=0`.

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.70, NixOS, 25.11 (Xantusia), 25.11.20260214.3aadb7c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/zml54rvr3wy3j177765pii32852zrv4p-source`
```
### Notify maintainers

cc @K900 @vcunat (mesa maintainers per `common.nix`)
cc @NixOS/llvm (llvm packaging team)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518574
