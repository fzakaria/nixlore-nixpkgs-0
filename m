From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dorion
Date: Sat, 10 Jan 2026 06:28:03 +0000
Message-ID: <478646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478646
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Simply import
```nix
{pkgs, ...}: { environment.systemPackages = [ pkgs.dorion ]; }
```
into your NixOS config.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318402801

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/css65myqfmklw55s2ql8p5bnv1f33lrg-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/src-tauri/Cargo.lock and /build/dorion-6.11.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_R>
CMake Warning (dev) at CMakeLists.txt:1 (project):
  cmake_minimum_required() should be called prior to this top-level project()
  call.  Please see the cmake-commands(7) manual for usage documentation of
  both commands.
This warning is for project developers.  Use -Wno-dev to suppress it.

-- The C compiler identification is GNU 15.2.0
-- The CXX compiler identification is GNU 15.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found PkgConfig: /nix/store/hxn2qrz1zmk5q01wsb7n3d58brzrsizb-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.>
-- Checking for module 'gtk+-3.0'
--   Found gtk+-3.0, version 3.24.51
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
-- Checking for module 'webkit2gtk-web-extension-4.1'
--   Found webkit2gtk-web-extension-4.1, version 2.50.4
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
-- Configuring done (0.8s)
-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_FIND_USE_PACKAGE_REGISTRY
    CMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR


-- Build files have been written to: /build/source/src-tauri/extension_webkit
cmake: enabled parallel building
cmake: enabled parallel installing
Executing pnpmConfigHook
Found 'pnpm' with version '9.15.9'
cat: /nix/store/hlsp4n15r3qjys986w20w20g3pb6c76c-dorion-pnpm-deps/.fetcher-version: No such file or directory
Using fetcherVersion: 1
Configuring pnpm store
/build/source/src-tauri /build/source/src-tauri/extension_webkit
/build/source/src-tauri/extension_webkit
Installing dependencies
(node:341) [DEP0169] DeprecationWarning: `url.parse()` behavior is not standardized and prone to errors that have security >
(Use `node --trace-deprecation ...` to show where the warning was created)
Lockfile is up to date, resolution step is skipped
Progress: resolved 1, reused 0, downloaded 0, added 0
Packages: +139

Progress: resolved 1, reused 0, downloaded 0, added 0
Progress: resolved 139, reused 139, downloaded 0, added 139, done

devDependencies:
+ @eslint/eslintrc 3.3.1
+ @eslint/js 9.35.0
+ @tauri-apps/api 2.0.0
+ @tauri-apps/cli 2.0.0
+ @typescript-eslint/eslint-plugin 8.44.0
+ @typescript-eslint/parser 8.44.0
+ esbuild 0.24.2
+ eslint 9.35.0
+ globals 15.15.0
+ prettier 3.6.2
+ typescript 5.9.2
+ vite 6.3.6

Done in 451ms using pnpm v9.15.9
Patching scripts
patching script interpreter paths in
No arguments supplied to patchShebangs
Finished pnpmConfigHook
Executing pnpmConfigHook
Found 'pnpm' with version '9.15.9'
cat: /nix/store/hlsp4n15r3qjys986w20w20g3pb6c76c-dorion-pnpm-deps/.fetcher-version: No such file or directory
Using fetcherVersion: 1
Configuring pnpm store
/build/source/src-tauri /build/source/src-tauri/extension_webkit
/build/source/src-tauri/extension_webkit
Installing dependencies
(node:422) [DEP0169] DeprecationWarning: `url.parse()` behavior is not standardized and prone to errors that have security >
(Use `node --trace-deprecation ...` to show where the warning was created)
? The modules directory at "/build/source/node_modules" will be removed and reinstalled from scratch. Proceed? (Y/n) ‣ true>
patching script interpreter paths in
No arguments supplied to patchShebangs
Finished pnpmConfigHook
Executing pnpmConfigHook
Found 'pnpm' with version '9.15.9'
cat: /nix/store/hlsp4n15r3qjys986w20w20g3pb6c76c-dorion-pnpm-deps/.fetcher-version: No such file or directory
Using fetcherVersion: 1
Configuring pnpm store
/build/source/src-tauri /build/source/src-tauri/extension_webkit
/build/source/src-tauri/extension_webkit
Installing dependencies
(node:488) [DEP0169] DeprecationWarning: `url.parse()` behavior is not standardized and prone to errors that have security >
(Use `node --trace-deprecation ...` to show where the warning was created)
? The modules directory at "/build/source/node_modules" will be removed and reinstalled from scratch. Proceed? (Y/n) ‣ true>
patching script interpreter paths in
No arguments supplied to patchShebangs
Finished pnpmConfigHook
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16
[1/2] Building CXX object CMakeFiles/extension.dir/main.cpp.o
[2/2] Linking CXX shared library libextension.so
Executing tauriBuildHook
/build/source/src-tauri /build/source
cargo-tauri.hook cargoFlags: -j 16 --target x86_64-unknown-linux-gnu --offline --profile release
cargo-tauri.hook tauriFlags: --bundles deb --target x86_64-unknown-linux-gnu
        Info Looking up installed tauri packages to check mismatched versions...
       Error Found version mismatched Tauri packages. Make sure the NPM package and Rust crate versions are on the same maj>
tauri (v2.8.5) : @tauri-apps/api (v2.0.0)
```

### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/lv4kcr2y4b9k4ynhkga157507zxf372b-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2-zen2, NixOS, 26.05 (Yarara), 26.05.20251230.cad22e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/connor/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/connor/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/connor/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/connor/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/m1jz88ivrfpngv4m27f9a9wr2lr2mcll-lix-2.94.0/share`
 - nixpkgs: `/nix/store/lv4kcr2y4b9k4ynhkga157507zxf372b-source`

### Notify maintainers

@nyabinary @Aleksanaa @griffi-gh @getchoo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/478646
