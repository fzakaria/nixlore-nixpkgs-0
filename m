From: "wingej0" <wingej0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anytype: build failure with GCC 15 (protoc-gen-js missing `<cstdint>`)
Date: Sun, 04 Jan 2026 20:07:39 +0000
Message-ID: <476934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476934
X-GitHub-Login: wingej0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The `anytype` package fails to build on `nixos-unstable` due to a compilation error in its dependency `protoc-gen-js`. The error occurs because GCC 15's stricter C++ header requirements now require explicit inclusion of `<cstdint>` for `uintptr_t`, which was previously implicitly included.

This is related to the GCC 15 migration tracked in #475479.

### Steps to reproduce

Attempt to install the `anytype` package from `nixos-unstable`.

### Expected behaviour

The package should install, but it fails due to the gcc error

### Screenshots

## Error Output
```
error: Cannot build '/nix/store/8x7631f74gj8238cylci2if2h2inhmlr-protoc-gen-js-3.21.4.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/dzdlgxh9zr6953ykmz6aqi3mpw9lzpb9-protoc-gen-js-3.21.4
       Last 25 log lines:
       > ERROR: /build/output/external/com_google_absl/absl/flags/BUILD.bazel:175:11: Compiling absl/flags/reflection.cc failed: (Exit 1): gcc failed: error executing CppCompile command (from target @@com_google_absl//absl/flags:reflection) /nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/gcc -U_FORTIFY_SOURCE -fstack-protector -Wall -Wunused-but-set-parameter -Wno-free-nonheap-object -fno-omit-frame-pointer '-std=c++14' ... (remaining 35 arguments skipped)
       >
       > Use --sandbox_debug to see verbose messages from the sandbox and retain the sandbox build root for debugging
       > In file included from /nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/cassert:46,
       >                  from external/com_google_absl/absl/container/internal/container_memory.h:18,
       >                  from external/com_google_absl/absl/container/flat_hash_map.h:40,
       >                  from external/com_google_absl/absl/flags/reflection.h:29,
       >                  from external/com_google_absl/absl/flags/reflection.cc:16:
       > external/com_google_absl/absl/container/internal/container_memory.h: In function 'void* absl::lts_20240116::container_internal::Allocate(Alloc*, size_t)':
       > external/com_google_absl/absl/container/internal/container_memory.h:66:27: error: 'uintptr_t' does not name a type [-Wtemplate-body]
       >    66 |   assert(reinterpret_cast<uintptr_t>(p) % Alignment == 0 &&
       >       |                           ^~~~~~~~~
       > external/com_google_absl/absl/container/internal/container_memory.h:31:1: note: 'uintptr_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
       >    30 | #include "absl/utility/utility.h"
       >   +++ |+#include <cstdint>
       >    31 |
       > Target //generator:protoc-gen-js failed to build
       > Use --verbose_failures to see the command lines of failed build steps.
       > INFO: Elapsed time: 60.923s, Critical Path: 10.43s
       > INFO: 786 processes: 526 internal, 260 linux-sandbox.
       > ERROR: Build did NOT complete successfully
```
### Relevant log output
```console
error: Cannot build '/nix/store/8x7631f74gj8238cylci2if2h2inhmlr-protoc-gen-js-3.21.4.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/dzdlgxh9zr6953ykmz6aqi3mpw9lzpb9-protoc-gen-js-3.21.4
       Last 25 log lines:
       > ERROR: /build/output/external/com_google_absl/absl/flags/BUILD.bazel:175:11: Compiling absl/flags/reflection.cc failed: (Exit 1): gcc failed: error executing CppCompile command (from target @@com_google_absl//absl/flags:reflection) /nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/gcc -U_FORTIFY_SOURCE -fstack-protector -Wall -Wunused-but-set-parameter -Wno-free-nonheap-object -fno-omit-frame-pointer '-std=c++14' ... (remaining 35 arguments skipped)
       >
       > Use --sandbox_debug to see verbose messages from the sandbox and retain the sandbox build root for debugging
       > In file included from /nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/cassert:46,
       >                  from external/com_google_absl/absl/container/internal/container_memory.h:18,
       >                  from external/com_google_absl/absl/container/flat_hash_map.h:40,
       >                  from external/com_google_absl/absl/flags/reflection.h:29,
       >                  from external/com_google_absl/absl/flags/reflection.cc:16:
       > external/com_google_absl/absl/container/internal/container_memory.h: In function 'void* absl::lts_20240116::container_internal::Allocate(Alloc*, size_t)':
       > external/com_google_absl/absl/container/internal/container_memory.h:66:27: error: 'uintptr_t' does not name a type [-Wtemplate-body]
       >    66 |   assert(reinterpret_cast<uintptr_t>(p) % Alignment == 0 &&
       >       |                           ^~~~~~~~~
       > external/com_google_absl/absl/container/internal/container_memory.h:31:1: note: 'uintptr_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
       >    30 | #include "absl/utility/utility.h"
       >   +++ |+#include <cstdint>
       >    31 |
       > Target //generator:protoc-gen-js failed to build
       > Use --verbose_failures to see the command lines of failed build steps.
       > INFO: Elapsed time: 60.923s, Critical Path: 10.43s
       > INFO: 786 processes: 526 internal, 260 linux-sandbox.
       > ERROR: Build did NOT complete successfully
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.2-zen2, NixOS, 26.05 (Yarara), 26.05.20260102.fb7944c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source`

### Notify maintainers

@autrimpo
@Adda0
@kira-bruneau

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476934
