From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.91.1 -> 1.92.0
Date: Tue, 16 Dec 2025 03:29:08 +0000
Message-ID: <470993.c3658569611@nixpkgs.nixlore.dev>
In-Reply-To: <470993@nixpkgs.nixlore.dev>
References: <470993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470993#issuecomment-3658569611
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rustc` build failure on both darwin platforms:

```
rustc>    Compiling unwind v0.0.0 (/nix/var/nix/builds/nix-78118-1377149852/rustc-1.92.0-src/library/unwind)
rustc>    Compiling std_detect v0.1.5 (/nix/var/nix/builds/nix-78118-1377149852/rustc-1.92.0-src/library/std_detect)
rustc>    Compiling panic_unwind v0.0.0 (/nix/var/nix/builds/nix-78118-1377149852/rustc-1.92.0-src/library/panic_unwind)
rustc>    Compiling std v0.0.0 (/nix/var/nix/builds/nix-78118-1377149852/rustc-1.92.0-src/library/std)
rustc>    Compiling rustc-std-workspace-std v1.99.0 (/nix/var/nix/builds/nix-78118-1377149852/rustc-1.92.0-src/library/rustc-std-workspace-std)
rustc>    Compiling getopts v0.2.24
rustc>    Compiling rustc-literal-escaper v0.0.5
rustc>    Compiling proc_macro v0.0.0 (/nix/var/nix/builds/nix-78118-1377149852/rustc-1.92.0-src/library/proc_macro)
rustc>    Compiling test v0.0.0 (/nix/var/nix/builds/nix-78118-1377149852/rustc-1.92.0-src/library/test)
rustc>    Compiling sysroot v0.0.0 (/nix/var/nix/builds/nix-78118-1377149852/rustc-1.92.0-src/library/sysroot)
rustc>     Finished `release` profile [optimized] target(s) in 5.85s
rustc> Rustbook (aarch64-apple-darwin) - book
rustc> [2025-12-16T02:39:28Z WARN  mdbook::preprocess::cmd] The command wasn't found, is the "trpl-listing" preprocessor installed?
rustc> [2025-12-16T02:39:28Z WARN  mdbook::preprocess::cmd]     Command: mdbook-trpl-listing
rustc> [2025-12-16T02:39:28Z WARN  mdbook::preprocess::cmd] The command wasn't found, is the "trpl-note" preprocessor installed?
rustc> [2025-12-16T02:39:28Z WARN  mdbook::preprocess::cmd]     Command: mdbook-trpl-note
rustc> Doc path: /nix/var/nix/builds/nix-78118-1377149852/rustc-1.92.0-src/build/aarch64-apple-darwin/doc/book/index.html
rustc> Rustbook (aarch64-apple-darwin) - book/first-edition
rustc> Rustbook (aarch64-apple-darwin) - book/second-edition
rustc> Rustbook (aarch64-apple-darwin) - book/2018-edition
rustc> Documenting stage2 book redirect pages (stage1 -> stage2, aarch64-apple-darwin)
rustc> Documenting stage2 standalone (stage1:aarch64-apple-darwin -> stage2:wasm32-unknown-unknown)
rustc> Doc path: /nix/var/nix/builds/nix-78118-1377149852/rustc-1.92.0-src/build/wasm32-unknown-unknown/doc/index.html
rustc> Documenting stage2 standalone (stage1:aarch64-apple-darwin -> stage2:wasm32v1-none)
rustc> Doc path: /nix/var/nix/builds/nix-78118-1377149852/rustc-1.92.0-src/build/wasm32v1-none/doc/index.html
rustc> Documenting stage2 standalone (stage1:aarch64-apple-darwin -> stage2:bpfel-unknown-none)
rustc> Doc path: /nix/var/nix/builds/nix-78118-1377149852/rustc-1.92.0-src/build/bpfel-unknown-none/doc/index.html
rustc> Documenting stage2 standalone (stage1:aarch64-apple-darwin -> stage2:bpfeb-unknown-none)
rustc> Doc path: /nix/var/nix/builds/nix-78118-1377149852/rustc-1.92.0-src/build/bpfeb-unknown-none/doc/index.html
rustc> Documenting stage2 standalone (stage1 -> stage2, aarch64-apple-darwin)
rustc> Doc path: /nix/var/nix/builds/nix-78118-1377149852/rustc-1.92.0-src/build/aarch64-apple-darwin/doc/index.html
rustc> Documenting stage1 library{alloc, compiler_builtins, core, panic_abort, panic_unwind, proc_macro, rustc-std-workspace-core, std, std_detect, sysroot, test, unwind} in HTML format (stage1:aarch64-apple-darwin -> stage1:wasm32-unknown-unknown)
rustc>     Checking core v0.0.0 (/nix/var/nix/builds/nix-78118-1377149852/rustc-1.92.0-src/library/core)
rustc>    Compiling libc v0.2.177
rustc>    Compiling object v0.37.3
rustc>  Documenting core v0.0.0 (/nix/var/nix/builds/nix-78118-1377149852/rustc-1.92.0-src/library/core)
rustc> error: missing documentation for a module
rustc>   --> library/core/src/os/mod.rs:13:1
rustc>    |
rustc> 13 | pub mod darwin {}
rustc>    | ^^^^^^^^^^^^^^
rustc>    |
rustc>    = note: `-D missing-docs` implied by `-D warnings`
rustc>    = help: to override `-D warnings` add `#[allow(missing_docs)]`
rustc>
rustc>     Checking compiler_builtins v0.1.160 (/nix/var/nix/builds/nix-78118-1377149852/rustc-1.92.0-src/library/compiler-builtins/compiler-builtins)
rustc> error: could not document `core`
rustc> warning: build failed, waiting for other jobs to finish...
rustc> Command `/nix/store/h499wcc6pl9whxa2kznjm76wy4f3lcm0-cargo-bootstrap-1.92.0/bin/cargo doc --target wasm32-unknown-unknown -Zbinary-dep-depinfo -j 10 -Zroot-dir=/nix/var/nix/builds/nix-78118-1377149852/rustc-1.92.0-src --frozen --release -p alloc -p compiler_builtins -p core -p panic_abort -p panic_unwind -p proc_macro -p rustc-std-workspace-core -p std -p std_detect -p sysroot -p test -p unwind --features 'backtrace panic-unwind' --manifest-path /nix/var/nix/builds/nix-78118-1377149852/rustc-1.92.0-src/library/sysroot/Cargo.toml --no-deps --target-dir /nix/var/nix/builds/nix-78118-1377149852/rustc-1.92.0-src/build/aarch64-apple-darwin/stage1-std/wasm32-unknown-unknown/doc -Zskip-rustdoc-fingerprint -Zrustdoc-map [workdir=/nix/var/nix/builds/nix-78118-1377149852/rustc-1.92.0-src]` failed with exit code 101
rustc> Created at: src/bootstrap/src/core/build_steps/doc.rs:781:21
rustc> Executed at: src/bootstrap/src/core/build_steps/doc.rs:814:22
rustc>
rustc> Command has failed. Rerun with -v to see more details.
```
