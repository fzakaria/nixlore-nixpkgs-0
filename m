From: "TorosFanny" <TorosFanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gossip: build failure with CMake 4.0 (Compatibility with CMake < 3.5 removed)
Date: Wed, 18 Feb 2026 04:45:44 +0000
Message-ID: <491624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491624
X-GitHub-Login: TorosFanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Steps to reproduce the behavior:

    Use nixos-unstable channel/flake.

    Add pkgs.gossip to environment.systemPackages.

    Run nixos-rebuild switch.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/319715627

### Relevant log output
```console
error: Cannot build '/nix/store/0f81i9kni71awb3a405f69b3ypfjjfsm-gossip-0.14.0.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/1pss7v4bb9b0ix05hzpxlwzg6bl039hd-gossip-0.14.0
       Last 25 log lines:
       >   CMAKE_x86_64_unknown_linux_gnu = None
       >   HOST_CMAKE = None
       >   CMAKE = None
       >   running: cd "/build/source/target/x86_64-unknown-linux-gnu/release/build/sdl2-sys-7cce4a29bbd6ee6a/out/build" && CMAKE_PREFIX_PATH="" LC_ALL="C" "cmake" "/build/gossip-0.14.0-vendor/sdl2-sys-0.37.0/SDL" "-DCMAKE_CONFIGURATION_TYPES=Release" "-DSDL_SHARED=ON" "-DSDL_STATIC=OFF" "-DCMAKE_INSTALL_PREFIX=/build/source/target/x86_64-unknown-linux-gnu/release/build/sdl2-sys-7cce4a29bbd6ee6a/out" "-DCMAKE_C_FLAGS= -fcommon -ffunction-sections -fdata-sections -fPIC -m64" "-DCMAKE_C_COMPILER=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/cc" "-DCMAKE_CXX_FLAGS= -ffunction-sections -fdata-sections -fPIC -m64" "-DCMAKE_CXX_COMPILER=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/c++" "-DCMAKE_ASM_FLAGS= -ffunction-sections -fdata-sections -fPIC -m64" "-DCMAKE_ASM_COMPILER=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/cc" "-DCMAKE_BUILD_TYPE=Release"
       >   -- Configuring incomplete, errors occurred!
       >
       >   --- stderr
       >   CMake Error at CMakeLists.txt:5 (cmake_minimum_required):
       >     Compatibility with CMake < 3.5 has been removed from CMake.
       >
       >     Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
       >     to tell CMake that the project requires at least <min> but has been updated
       >     to work with policies introduced by <max> or earlier.
       >
       >     Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
       >
       >
       >
       >   thread 'main' (9069) panicked at /build/gossip-0.14.0-vendor/cmake-0.1.54/src/lib.rs:1119:5:
       >
       >   command did not execute successfully, got: exit status: 1
       >
       >   build script failed, must exit now
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
         nix log /nix/store/0f81i9kni71awb3a405f69b3ypfjjfsm-gossip-0.14.0.drv
```
### Additional context

This seems to be a widespread issue affecting several packages since the CMake 4.0 landing. A temporary fix might involve passing -DCMAKE_POLICY_VERSION_MINIMUM=3.5 via cmakeFlags, but since this occurs within a vendored Rust dependency (sdl2-sys), it might require a more complex patch or a crate update.

### System metadata

qs@T-Server:/etc/nixos
> nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.10, NixOS, 26.05 (Yarara), 26.05.20260214.0f87150`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/dy9qsnvr30qv69ngsf0cfq3p4nb9y6rw-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/491624
