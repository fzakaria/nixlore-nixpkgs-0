From: "kanarus" <kanarus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] worker-build: use system `zstd`, enable `__structuredAttrs`
Date: Sun, 15 Nov 2026 07:18:14 +0000
Message-ID: <588496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588496
X-GitHub-Login: kanarus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`worker-build` is listed in

- https://github.com/NixOS/nixpkgs/issues/570944

Note that

- https://github.com/NixOS/nixpkgs/pull/537108

already made `ZSTD_SYS_USE_PKG_CONFIG="1"` default and so current `pkgs.worker-build` on master branch is broken:
```console
# Before
> nix build .#worker-build && (ldd ./result/bin/worker-build)
error: Cannot build '/nix/store/bldrg81awx62hy7pgjlz06p0ixm7pkmg-worker-build-0.8.7.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/d5zawym6q44vc5axija13yr14amyhhj8-worker-build-0.8.7
       Last 25 log lines:
       >   cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
       >   cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
       >
       >   --- stderr
       >
       >   thread 'main' (1855) panicked at /build/worker-build-0.8.7-vendor/source-registry-0/zstd-sys-2.1.0+zstd.1.5.7/build.rs:201:10:
       >   Can't probe for zstd in pkg-config:
       >   pkg-config exited with status code 1
       >   > PKG_CONFIG_PATH=/nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib/pkgconfig PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --static --libs --cflags libzstd
       >
       >   pkg-config output:
       >     Package libzstd was not found in the pkg-config search path.
       >     Perhaps you should add the directory containing `libzstd.pc'
       >     to the PKG_CONFIG_PATH environment variable
       >     No package 'libzstd' found
       >
       >   The system library `libzstd` required by crate `zstd-sys` was not found.
       >   The file `libzstd.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
       >   PKG_CONFIG_PATH contains the following:
       >       - /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib/pkgconfig
       >
       >   HINT: you may need to install a package such as libzstd, libzstd-dev or libzstd-devel.
       >
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
         nix log /nix/store/bldrg81awx62hy7pgjlz06p0ixm7pkmg-worker-build-0.8.7.drv
                
# After
> nix build .#worker-build && (ldd ./result/bin/worker-build)
        linux-vdso.so.1 (0x000078788f7bc000)
        libssl.so.3 => /nix/store/3h4ifcg10i9j0kj5c0cmas23v15pc7cl-openssl-3.5.9/lib/libssl.so.3 (0x000078788f2db000)
        libcrypto.so.3 => /nix/store/3h4ifcg10i9j0kj5c0cmas23v15pc7cl-openssl-3.5.9/lib/libcrypto.so.3 (0x000078788ec00000)
        libgcc_s.so.1 => /nix/store/myhwfdgqm39yms5clinafii9i1nmq43h-gcc-16.2.0-lib/lib/libgcc_s.so.1 (0x000078788f786000)
        libc.so.6 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libc.so.6 (0x000078788e800000)
        libdl.so.2 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libdl.so.2 (0x000078788f77f000)
        libpthread.so.0 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libpthread.so.0 (0x000078788f2d6000)
        /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib64/ld-linux-x86-64.so.2 (0x000078788f7be000)
```
And note that `zstd` is never used actually:

- https://github.com/cloudflare/workers-rs/pull/1145

So `libzstd.so` is not linked as above, and it's just needed at buildtime by the build script of (unused)`zstd-sys` crate. This `zstd` input is a tentative workaround and it could be removed after upstream fix.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. *(edit: ran locally for `rev HEAD`)*
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588496
base-commit: 06c561b7cdfb8ea2f98ac13811a4f2da5f16f931
