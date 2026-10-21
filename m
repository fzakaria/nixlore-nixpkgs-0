From: "giggio" <giggio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ladybird
Date: Wed, 21 Oct 2026 05:09:11 +0000
Message-ID: <576691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576691
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Build the package.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/350020888/log

### Relevant log output
```console
(truncated)
[962/2879] Building CXX object Libraries/LibWebView/CMakeFiles/LibWebView.dir/WebContentPage.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[963/2879] Building Rust crate libweb_bindings_rust
FAILED: [code=1] cargo/build/x86_64-unknown-linux-gnu/release/liblibweb_bindings_rust.a /build/source/build/cargo/build/x86_64-unknown-linux-gnu/release/liblibweb_bindings_rust.a 
cd /build/source/build/Libraries/LibWeb && /nix/store/rlpcs1h48m058z811xxkn5672v77p5qj-cmake-4.4.4/bin/cmake -DLOG=/build/source/build/cargo/build/x86_64-unknown-linux-gnu/release/cargo-libweb_bindings_rust.log -P /build/source/Meta/CMake/run_quiet.cmake -- /nix/store/rlpcs1h48m058z811xxkn5672v77p5qj-cmake-4.4.4/bin/cmake -E env CC_x86_64_unknown_linux_gnu=/nix/store/r5ri78axx1qggkjq3vawywlzglg70b5w-gcc-wrapper-16.2.0/bin/gcc CXX_x86_64_unknown_linux_gnu=/nix/store/r5ri78axx1qggkjq3vawywlzglg70b5w-gcc-wrapper-16.2.0/bin/g++ CARGO_BUILD_RUSTC=/nix/store/6l9kbzxwq9ij2lcmwl2qb1jdpqisjr8l-rustc-wrapper-1.99.0/bin/rustc CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_RUSTFLAGS=-Dwarnings\ -Ctarget-cpu=native\ -Cforce-frame-pointers=yes FFI_OUTPUT_DIR=/build/source/build/Libraries/LibWeb CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/r5ri78axx1qggkjq3vawywlzglg70b5w-gcc-wrapper-16.2.0/bin/gcc AR_x86_64_unknown_linux_gnu=/nix/store/r5ri78axx1qggkjq3vawywlzglg70b5w-gcc-wrapper-16.2.0/bin/ar LIBWEB_RUST_BINDINGS=/build/source/build/Libraries/LibWeb/Bindings/RustBindings.rs CARGO_TERM_PROGRESS_WHEN=never TERM=dumb /nix/store/1jwkiz96iwqdhm4bh2hvgd86ysb0b67q-cargo-1.99.0/bin/cargo rustc --lib --no-default-features --features=allocator,jit --target=x86_64-unknown-linux-gnu --package libweb_bindings_rust --manifest-path /build/source/Libraries/LibWeb/Bindings/Rust/Cargo.toml --target-dir /build/source/build/cargo/build --release -- -Cdefault-linker-libraries=yes --emit=dep-info && /nix/store/rlpcs1h48m058z811xxkn5672v77p5qj-cmake-4.4.4/bin/cmake -E cmake_transform_depfile Ninja gccdepfile /build/source /build/source/Libraries/LibWeb /build/source/build /build/source/build/Libraries/LibWeb /build/source/build/cargo/build/x86_64-unknown-linux-gnu/release/liblibweb_bindings_rust.d /build/source/build/CMakeFiles/d/0f6ccf59298f5883c0d57f51c021c3344eab2c3d8339f56be4a474fa22b86210.d
   Compiling serde_json v1.0.149
   Compiling smallvec v1.15.1
   Compiling allocator-api2 v0.2.21
   Compiling foldhash v0.2.0
   Compiling equivalent v1.0.2
   Compiling libc v0.2.184
   Compiling find-msvc-tools v0.1.14
   Compiling shlex v2.0.1
   Compiling serde_core v1.0.228
   Compiling num-traits v0.2.19
   Compiling memchr v2.8.0
   Compiling zmij v1.0.21
   Compiling ak v0.1.0 (/build/source/AK/Rust)
   Compiling lazy_static v1.5.0
   Compiling getrandom v0.4.2
   Compiling itoa v1.0.18
   Compiling libweb_bindings_rust v0.1.0 (/build/source/Libraries/LibWeb/Bindings/Rust)
   Compiling libjs_runtime_macros v0.1.0 (/build/source/Libraries/LibJS/Rust/macros)
   Compiling libjs_abi v0.1.0 (/build/source/Libraries/LibJS/ABI)
   Compiling iced-x86 v1.21.0
error: use of deprecated method `std::sync::atomic::Atomic::<u32>::fetch_update`: renamed to `try_update` for consistency
   --> AK/Rust/src/lib.rs:711:10
    |
711 |         .fetch_update(Ordering::Relaxed, Ordering::Relaxed, |count| {
    |          ^^^^^^^^^^^^
    |
    = note: `-D deprecated` implied by `-D warnings`
    = help: to override `-D warnings` add `#[allow(deprecated)]`
help: replace the use of the deprecated method
    |
711 -         .fetch_update(Ordering::Relaxed, Ordering::Relaxed, |count| {
711 +         .try_update(Ordering::Relaxed, Ordering::Relaxed, |count| {
    |

   Compiling flapc v0.1.0 (/build/source/Libraries/LibJS/Flap)
error: could not compile `ak` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...

CMake Error at /build/source/Meta/CMake/run_quiet.cmake:23 (message):
  exec failed (exit 101)


[964/2879] Building CXX object Libraries/LibWebView/CMakeFiles/LibWebView.dir/WebUI.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[965/2879] Building CXX object Libraries/LibWebView/CMakeFiles/LibWebView.dir/WebUI/HistoryUI.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[966/2879] Building CXX object Libraries/LibWebView/CMakeFiles/LibWebView.dir/WebWorkerClient.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[967/2879] Building CXX object Libraries/LibWebView/CMakeFiles/LibWebView.dir/WorkerProcessManager.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[968/2879] Building CXX object Libraries/LibWebView/CMakeFiles/LibWebView.dir/ViewImplementation.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[969/2879] Building CXX object Libraries/LibWebView/CMakeFiles/LibWebView.dir/WebContentClient.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[970/2879] Building CXX object Libraries/LibWasm/CMakeFiles/LibWasm.dir/AbstractMachine/BytecodeInterpreter.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
ninja: build stopped: subcommand failed.
```
### Additional context

N/A

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.10, NixOS, 26.11 (Zokor), 26.11.20261015.fe13242`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/2g1ydkkflg5kl8hb1f8js0s0p9v4gl53-source`

### Notify maintainers

@fgaz
@jk
@schembriaiden

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576691
