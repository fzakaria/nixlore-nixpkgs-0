From: "SJ-Fang23" <SJ-Fang23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vulkan-tools: vkcube cannot dlopen its WSI libraries (libxcb / libX11 / libwayland-client) on non-FHS systems
Date: Wed, 11 Nov 2026 10:00:02 +0000
Message-ID: <586660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586660
X-GitHub-Login: SJ-Fang23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

## Summary

`vkcube` from `vulkan-tools` 1.4.363.0 fails on Nix with:

    Cannot load XCB dynamic library.
    Exiting ...

reason: the cube frontend loads its WSI libraries lazily with `dlopen()` at
runtime, but the derivation's `CMAKE_INSTALL_RPATH` only contains
`vulkan-loader`. `libxcb`, `libx11` and `wayland` are already in
`buildInputs`, so fixing this is a one-line change.

## Environment

- nixpkgs-unstable, rev `8edc0c72e3a38faf5434e40d1f19431125fe4b30`
- `vulkan-tools` 1.4.363.0
- x86_64-linux, Nix on a non-FHS distro (not NixOS-specific: the binary's
  RUNPATH is the same on NixOS, so it should reproduce there too)
- any working Vulkan ICD. Without an ICD you get a different error
  (`VK_KHR_surface ... not found`), i.e. the dlopen failure is only reached
  after instance enumeration. No display is needed: the `dlopen()` happens
  before any surface is created.

### Steps to reproduce

## Steps to reproduce

    $ nix-build '<nixpkgs>' -A vulkan-tools
    $ ./result/bin/vkcube --wsi xcb
    Cannot load XCB dynamic library.
    Exiting ...
    $ echo $?
    1

    $ ./result/bin/vkcube --wsi xlib
    Cannot load XLIB dynamic library.
    Exiting ...
    $ echo $?
    1

(`nix-shell -p vulkan-tools --run 'vkcube --wsi xcb'` shows the same.)

### Minimal reproducer
```nix

```
### Expected behaviour

## Expected behavior

`vkcube --wsi xcb` / `--wsi xlib` opens a window and renders (they do on FHS
distros, where `/usr/lib` is in the default library search path).

## Diagnosis

The binary has no DT_NEEDED on the WSI libraries:

    $ patchelf --print-needed ./result/bin/vkcube
    libm.so.6
    librt.so.1
    libdl.so.2
    libc.so.6

    $ patchelf --print-rpath ./result/bin/vkcube | tr ':' '\n'
    /nix/store/...-vulkan-loader-1.4.363.0/lib
    /nix/store/...-vulkan-tools-1.4.363.0/lib
    /nix/store/...-glibc-2.44-57/lib
    /nix/store/...-gcc-16.2.0-lib/lib

Upstream loads each WSI backend on demand:

- `cube/xcb_loader.h:92`   → `dlopen("libxcb.so.1", ...)`
  https://github.com/KhronosGroup/Vulkan-Tools/blob/vulkan-sdk-1.4.363.0/cube/xcb_loader.h#L92
- `cube/xlib_loader.h:79`  → `dlopen("libX11.so.6", ...)`
  https://github.com/KhronosGroup/Vulkan-Tools/blob/vulkan-sdk-1.4.363.0/cube/xlib_loader.h#L79
- `cube/wayland_loader.h:84` → `dlopen("libwayland-client.so.0", ...)`
  https://github.com/KhronosGroup/Vulkan-Tools/blob/vulkan-sdk-1.4.363.0/cube/wayland_loader.h#L84

In `pkgs/by-name/vu/vulkan-tools/package.nix` the RPATH is built from
`vulkan-loader` only:

- L66 `libraryPath = lib.strings.makeLibraryPath [ vulkan-loader ];`
- L76 `"-DCMAKE_INSTALL_RPATH=${libraryPath}"`

The comment above L75 already handles exactly this pattern for
`libvulkan.so.1`; the WSI dlopens were just not included.

https://github.com/NixOS/nixpkgs/blob/8edc0c72e3a38faf5434e40d1f19431125fe4b30/pkgs/by-name/vu/vulkan-tools/package.nix#L66

## Proposed fix

`libxcb`, `libx11` and `wayland` are already in `buildInputs`, so:
```diff
-  libraryPath = lib.strings.makeLibraryPath [ vulkan-loader ];
+  libraryPath = lib.strings.makeLibraryPath [ vulkan-loader libxcb libx11 wayland ];
 ```
### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.0-79-generic, Kylin, 银河麒麟桌面操作系统V11, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.4`
 - nixpkgs: `/nix/store/mqc89h0dj9a340bc0aqk360vicmz4kra-source`

### Notify maintainers

@Ralith

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/586660
