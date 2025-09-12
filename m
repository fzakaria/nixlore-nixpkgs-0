From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: aseprite
Date: Fri, 12 Sep 2025 05:33:56 +0000
Message-ID: <442280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442280
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix-shell -p aseprite

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
-- Found Threads: TRUE
CMake Deprecation Warning at laf/clip/CMakeLists.txt:4 (cmake_minimum_required):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.


-- Looking for include file xcb/xcb.h
-- Looking for include file xcb/xcb.h - not found
CMake Error at laf/clip/CMakeLists.txt:76 (message):
  xcb/xcb.h not found, install libxcb-dev package


-- Configuring incomplete, errors occurred!
error: builder for '/nix/store/7z8jp3m6pz7rmpkpkpfgqxspjk8czbwl-aseprite-1.3.13.drv' failed with exit code 1;
       last 25 log lines:
       > -- Checking support for ARCHIVE_CRYPTO_SHA512_OPENSSL
       > -- Checking support for ARCHIVE_CRYPTO_SHA512_OPENSSL -- found
       > -- Performing Test HAVE_VISIBILITY_ATTR
       > -- Performing Test HAVE_VISIBILITY_ATTR - Success
       > -- Performing Test HAVE_BUILTIN_EXPECT
       > -- Performing Test HAVE_BUILTIN_EXPECT - Success
       > -- Performing Test CMAKE_HAVE_LIBC_PTHREAD
       > -- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
       > -- Found Threads: TRUE
       > CMake Deprecation Warning at laf/clip/CMakeLists.txt:4 (cmake_minimum_required):
       >   Compatibility with CMake < 3.10 will be removed from a future version of
       >   CMake.
       >
       >   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
       >   to tell CMake that the project requires at least <min> but has been updated
       >   to work with policies introduced by <max> or earlier.
       >
       >
       > -- Looking for include file xcb/xcb.h
       > -- Looking for include file xcb/xcb.h - not found
       > CMake Error at laf/clip/CMakeLists.txt:76 (message):
       >   xcb/xcb.h not found, install libxcb-dev package
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/7z8jp3m6pz7rmpkpkpfgqxspjk8czbwl-aseprite-1.3.13.drv'.
```
### Additional context

latest working commit of nixos unstable b599843bad24621dcaa5ab60dac98f9b0eb1cabe

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.5-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250910.ab0f360`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/nix/store/flr4b6fvk9sps8qwfkcivb650sqhhfmz-plasma-workspace-6.4.5/etc/xdg/nix/nix.conf:/nix/store/ksf0bqg7n5h4v6qmnh5i072wr5d0b3m4-kglobalacceld-6.4.5/etc/xdg/nix/nix.conf:/nix/store/8hipfl37g6k41ajs860b8mhqmydb63g1-baloo-6.17.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/nix/store/flr4b6fvk9sps8qwfkcivb650sqhhfmz-plasma-workspace-6.4.5/etc/xdg/nix/nix.conf:/nix/store/ksf0bqg7n5h4v6qmnh5i072wr5d0b3m4-kglobalacceld-6.4.5/etc/xdg/nix/nix.conf:/nix/store/8hipfl37g6k41ajs860b8mhqmydb63g1-baloo-6.17.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/9vmv9w3rn5jr4r0v3ash0ndja3x0lagy-lix-2.93.3/share`
 - nixpkgs: `/nix/store/9rfm3gjhphdvi7qnzdsi7piw1gi4c8vp-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/442280
