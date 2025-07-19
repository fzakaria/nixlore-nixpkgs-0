From: "evysgarden" <evysgarden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libavif: misconfigured cmake
Date: Sat, 19 Jul 2025 05:27:50 +0000
Message-ID: <426581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426581
X-GitHub-Login: evysgarden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

noticed in sdl3-image: https://github.com/NixOS/nixpkgs/issues/426562#issuecomment-3091878744

> the problem seems to stem from libavif's `libavif-config.cmake`:
> 
> this points to libavif.out which doesn't have the includes
> ```
> set(_IMPORT_PREFIX "/nix/store/haaq8xdpnm7sir968pfsfdzq9qxhhy1d-libavif-1.3.0")
> ```
> 
> the `_IMPORT_PREFIX` is then used here
> ```
> # Create imported target avif
> add_library(avif SHARED IMPORTED)
> 
> set_target_properties(avif PROPERTIES
>   INTERFACE_COMPILE_DEFINITIONS "AVIF_DLL"
>   INTERFACE_INCLUDE_DIRECTORIES "${_IMPORT_PREFIX}/include"
> )
> ```

### Steps to reproduce

try to use libavif with cmake

### Expected behaviour

cmake should point to the .dev output

### Screenshots

_No response_

### Relevant log output

```console
CMake Error in CMakeLists.txt:
  Imported target "avif" includes non-existent path

    "/nix/store/haaq8xdpnm7sir968pfsfdzq9qxhhy1d-libavif-1.3.0/include"
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2-zen1, NixOS, 25.05 (Warbler), 25.05.20250629.b43c397`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.2
```

### Notify maintainers

@mkg20001 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/426581
