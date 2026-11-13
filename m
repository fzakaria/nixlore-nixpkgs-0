From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: 1.99.1 -> 1.100.0
Date: Fri, 13 Nov 2026 13:54:45 +0000
Message-ID: <586088.rc4564136794@nixpkgs.nixlore.dev>
In-Reply-To: <586088.patch.11dc1e0a6aee@nixpkgs.nixlore.dev>
References: <586088@nixpkgs.nixlore.dev> <586088.patch.11dc1e0a6aee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586088#discussion_r4564136794
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -106,12 +106,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      );
>      RUSTDOCFLAGS = "-A rustdoc::broken-intra-doc-links";
> -  }
> -  // lib.optionalAttrs ((lib.versions.majorMinor rustc.version) == "1.99") {
> -    # https://github.com/rust-lang/rust/issues/161742
> -    # https://github.com/rust-lang/rust/issues/163272
> -    # Default in built rustc is patched, still need to override the one from the unpatched prebuilt binaries
> -    RUST_MIN_STACK = 17 * 1024 * 1024;

I *think* this needs to stay a little longer?

3/3 build attempts with this removed fail on powerpc64-linux…

```
error: rustc interrupted by SIGSEGV, printing backtrace

/nix/store/ixcck4wm7cixk37yp4wz25vs5qx8h25x-rustc-bootstrap-1.100.0/lib/librustc_driver-b1737c05311c50af.so(+0x1b8bca0) [0x3fffe8aabca0]
linux-vdso64.so.1(__kernel_sigtramp_rt64+0x0) [0x3ffff7f74484]
/nix/store/ixcck4wm7cixk37yp4wz25vs5qx8h25x-rustc-bootstrap-1.100.0/lib/librustc_driver-b1737c05311c50af.so(+0x4ec414c) [0x3fffebde414c]

[more stack trace, with recursions]

/nix/store/ixcck4wm7cixk37yp4wz25vs5qx8h25x-rustc-bootstrap-1.100.0/lib/librustc_driver-b1737c05311c50af.so(+0x4e8df08) [0x3fffebdadf08]

note: rustc unexpectedly overflowed its stack! this is a bug
note: maximum backtrace depth reached, frames may have been lost
note: we would appreciate a report at https://github.com/rust-lang/rust
help: you can increase rustc's stack size by setting RUST_MIN_STACK=35651584
note: backtrace dumped due to SIGSEGV! resuming signal
rustc exited with signal: 11 (SIGSEGV)
error: could not compile `rustc_attr_parsing` (lib)
```

Proposed `RUST_MIN_STACK` size is 17 MiB doubled. So far, 1 attempt with the envvar set again, but still with 17 MiB instead of the proposed value, passed. Gonna try afew more times to make sure, but if that does work, then I hope this is just the same issue that https://github.com/rust-lang/rust/commit/0f125fae31e2edec291b23707f0ee9eed9753202 was fixing (which is not in the prebuilt 1.100.0 binaries), and the error message is just using the wrong default?

> There are two different default values (rustc's DEFAULT_STACK_SIZE, and std's DEFAULT_MIN_STACK_SIZE) used for sizing stacks, however both respect the RUST_MIN_STACK environment variable.
> 
> The llvm tasks are run on the smaller threads, should rustc be using DEFAULT_STACK_SIZE on all threads within rustc?

Edit: 2/2 on `env.RUST_MIN_STACK = 17 * 1024 * 1024;` fixing the build.

Edit 2: 3/3 with this set again built fine.
