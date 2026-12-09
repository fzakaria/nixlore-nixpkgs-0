From: "oemaix" <oemaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cronet-go
Date: Wed, 09 Dec 2026 17:01:16 +0000
Message-ID: <599930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599930
X-GitHub-Login: oemaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

Pin: `c8885d2a398f53541d10ffc942829889bb43c941` (`nixos-26.11`, 2026-12-05). `pkgs/by-name/cr/cronet-go/package.nix` on current `nixos-unstable` is the same expression (`cronet-go` 154.0.8037.49-2).

### Steps to reproduce

On an `x86_64-linux` builder:

1. `nix build github:NixOS/nixpkgs/c8885d2a398f53541d10ffc942829889bb43c941#pkgsCross.aarch64-multiplatform.cronet-go`
2. The same failure is reached through `pkgsCross.aarch64-multiplatform.sing-box`, because `withNaiveOutbound` and `withStaticCronet` both default to true and `sing-box` then puts `cronet-go` in `buildInputs`.

Native Hydra builds of this version succeed. This is the cross build (`x86_64-linux` → `aarch64-linux`).

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

Native `nixos:release-26.11:nixpkgs.cronet-go.aarch64-linux` for 154.0.8037.49-2 succeeded: https://hydra.nixos.org/build/356459889

Hydra does not build `pkgsCross.aarch64-multiplatform.cronet-go`.

### Relevant log output
```
error: Cannot build '/nix/store/5zm8s1s59g22na48yn9iny2ff3sj8zcp-cronet-go-154.0.8037.49-2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/vsi75kf2mdgyg17qhgafvfrhkx8afca5-cronet-go-154.0.8037.49-2
       Last 25 log lines:
       > Warning: supplying the --target aarch64-linux-gnu != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
       > In file included from ../../third_party/abseil-cpp/absl/container/internal/raw_hash_set.cc:15:
       > In file included from ../../third_party/libc++/src/include/__configuration/platform.h:39:
       > In file included from /nix/store/s6ggsikd0cy3qn71wymac3lfd5mxab5f-glibc-2.44-79-dev/include/features.h:564:
       > /nix/store/s6ggsikd0cy3qn71wymac3lfd5mxab5f-glibc-2.44-79-dev/include/gnu/stubs.h:7:11: fatal error: 'gnu/stubs-32.h' file not found
       >     7 | # include <gnu/stubs-32.h>
       >       |           ^~~~~~~~~~~~~~~~
       > ninja: build stopped: subcommand failed.
       > [build] command failed: ninja -C out/cronet-linux-arm64 cronet_static: exit status 1
```
`sing-box-aarch64-unknown-linux-gnu-1.14.7` then fails as a dependent.

### Additional context

`cronet-go` is `stdenvNoCC.mkDerivation`. `clang_base_path` is a symlink join of `buildPackages.rustc.llvmPackages.stdenv.cc` (the wrapped compiler for the **build** platform) and `build-naive.patch` forces `use_sysroot=false`.

`passthru.build-naive` is built with the package set's `buildGoModule`, so under `pkgsCross.aarch64-multiplatform` that binary is an `aarch64` executable. The build invokes it with no `--target`. Upstream `parseTargets` then uses `runtime.GOOS` / `runtime.GOARCH` of that binary (`cmd/build-naive/cmd.go`), which is `linux/arm64`. The log's `out/cronet-linux-arm64` is that choice. GN still passes `--target=aarch64-linux-gnu` to the x86_64 wrapped clang.

The wrapper keeps the build-platform glibc on the include path. The failing header is the native glibc dev output (`glibc-2.44-79-dev`, no `aarch64-unknown-linux-gnu` infix). Its `gnu/stubs.h` is the x86_64 selector:
```c
#if !defined __x86_64__
# include <gnu/stubs-32.h>
#endif
```
`--target=aarch64-linux-gnu` leaves `__x86_64__` unset, so the preprocessor takes `stubs-32.h`. The x86_64 glibc dev output does not ship that multilib header. The aarch64 glibc header would have included `gnu/stubs-lp64.h` instead. The compile is using the wrong libc headers, not merely missing one file.

Native x86_64 and native aarch64 builds match the wrapper's target, so they do not hit this. Cross from x86_64 does.

### System metadata

`nix-info -m` was not captured on the builder. From the failing derivation and the cc-wrapper warning:

- build platform: `x86_64-linux` (wrapper default target `x86_64-unknown-linux-gnu`)
- host platform: `aarch64-linux` (`sing-box-aarch64-unknown-linux-gnu`, `--target=aarch64-linux-gnu`)
- nixpkgs: `c8885d2a398f53541d10ffc942829889bb43c941`

### Notify maintainers

@Prince213 @Moraxyc

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a duplicate of an existing issue.
- [x] I assert that I have read the NixOS Code of Conduct and agree to abide by it.
- [x] I assert that I have read the automation/AI policy and that this issue report complies with it.

Assisted-by: Cursor Grok 4.7. The report was checked against `pkgs/by-name/cr/cronet-go/package.nix`, `build-naive.patch`, SagerNet/cronet-go `cmd/build-naive/cmd.go` at `e265295f7be0bc2209ec36078028667e6b9c217e`, the build log above, and the native Hydra build.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599930
