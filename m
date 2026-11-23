From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] build-support/rustc-wrapper: Enforce -crt-static and link-self-contained=no on dynamic musl
Date: Mon, 23 Nov 2026 00:05:11 +0000
Message-ID: <591914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591914
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some projects put "-C target-feature=+crt-static" in the per-target rustflags in their .cargo/config.toml\[1]\[2]. A +crt-static flag always overrides -crt-static, regardless of argument order, so these projects link static executables even when `!targetPlatform.isStatic`. Respecting the nix target configuration requires filtering out this argument. It is still necessary to pass an explicit "-C target-feature=-crt-static" in rustc-wrapper in order to override the compiler's internal default.

Some projects also put "-C link-self-contained=yes" in the per-target rustflags in their .cargo/config.toml\[1]. We always want to use the system libc and libunwind, not anything shipped with rustc, so make sure to turn this back off.

\[1]: https://github.com/BurntSushi/ripgrep/commit/c33f6237199cd3ae
\[2]: https://github.com/nextest-rs/nextest/commit/e55e1e99d07fa98d

The immediate motivation here is fixing the build of `pkgs.cargo-nextest`, but instead of patching `.cargo/config.toml` in each package, hopefully this should solve the problem everywhere.

This problem is now causing more build failures because of https://github.com/NixOS/nixpkgs/issues/570943. When bundling native libraries, statically linking the final binary would work. But now we are forcing the use of system libraries (e.g. `zstd` for `cargo-nextest`), which only exist as shared libraries, and this causes linker failures:
```
   Compiling nextest-runner v0.127.0 (/build/source/nextest-runner)
error: linking with `/nix/store/2m44blh4gd7x1kzhzrw2g53crqmrvnd6-gcc-wrapper-16.2.0/bin/cc` failed: exit status: 1
  |
  = note:  "/nix/store/2m44blh4gd7x1kzhzrw2g53crqmrvnd6-gcc-wrapper-16.2.0/bin/cc" "-m64" "<sysroot>/lib/rustlib/powerpc64le-unknown-linux-musl/lib/self-contained/crt1.o" "<sysroot>/lib/rustlib/powerpc64le-unknown-linux-musl/lib/self-contained/crti.o" "<sysroot>/lib/rustlib/powerpc64le-unknown-linux-musl/lib/self-contained/crtbegin.o" "/build/source/target/powerpc64le-unknown-linux-musl/release/deps/rustcdM1xNU/symbols.o" "<2 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "/build/source/target/powerpc64le-unknown-linux-musl/release/deps/{...}.rlib" "<sysroot>/lib/rustlib/powerpc64le-unknown-linux-musl/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*}.rlib" "-lunwind" "<sysroot>/lib/rustlib/powerpc64le-unknown-linux-musl/lib/liblibc-*.rlib" "-lc" "<sysroot>/lib/rustlib/powerpc64le-unknown-linux-musl/lib/{librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-L" "/build/source/target/powerpc64le-unknown-linux-musl/release/deps/rustcdM1xNU/raw-dylibs" "-Wl,-Bdynamic" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-nostartfiles" "-L" "/nix/store/w0xcypg213zbq3cpfwgqnkszpkvc4lbb-zstd-1.5.7/lib" "-L" "<sysroot>/lib/rustlib/powerpc64le-unknown-linux-musl/lib/self-contained" "-L" "<sysroot>/lib/rustlib/powerpc64le-unknown-linux-musl/lib" "-o" "/build/source/target/powerpc64le-unknown-linux-musl/release/deps/cargo_nextest-20927cee39ac64cf" "-Wl,--gc-sections" "-static" "-no-pie" "-Wl,-z,relro,-z,now" "-Wl,-O1" "-nodefaultlibs" "/build/source/target/powerpc64le-unknown-linux-musl/release/deps/cargo_nextest_audit_data.o" "-Wl,-u,AUDITABLE_VERSION_INFO" "<sysroot>/lib/rustlib/powerpc64le-unknown-linux-musl/lib/self-contained/crtend.o" "<sysroot>/lib/rustlib/powerpc64le-unknown-linux-musl/lib/self-contained/crtn.o"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: /nix/store/6q09y4hma89cy7a63x2nnl6ay0qhbrbh-binutils-2.46/bin/ld.bfd: cannot find -lzstd: Invalid argument
          /nix/store/6q09y4hma89cy7a63x2nnl6ay0qhbrbh-binutils-2.46/bin/ld.bfd: have you installed the static version of the zstd library ?
          collect2: error: ld returned 1 exit status
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
  - [x] powerpc64le-linux-musl
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591914
base-commit: da52396cdb77ccd2c07736dde09bf9445b23c97c
