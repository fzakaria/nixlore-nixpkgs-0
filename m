From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lovely-injector
Date: Sat, 13 Sep 2025 04:17:53 +0000
Message-ID: <442544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442544
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build *lovely-injector*

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/307151244

### Relevant log output

```console
error: Cannot build '/nix/store/mpx1qkc84c20a9y28avhcpwwspj16fk0-lovely-injector-0.7.1.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/bklz83qqqqwvc1zjr5dcffglnlsrd1d4-lovely-injector-0.7.1
       Last 25 log lines:
       >     |
       > 27  | / impl_hookable! {
       > 28  | |   __arg_0:  A, __arg_1:  B, __arg_2:  C, __arg_3:  D, __arg_4:  E, __arg_5:  F, __arg_6:  G,
       > 29  | |   __arg_7:  H, __arg_8:  I, __arg_9:  J, __arg_10: K, __arg_11: L, __arg_12: M, __arg_13: N
       > 30  | | }
       >     | |_- in this macro invocation
       >     = note: this error: internal compiler error originates in the macro `impl_hookable` (in Nightly builds, run with -Z macro-backtrace for more info)
       >
       > note: we would appreciate a bug report: https://github.com/rust-lang/rust/issues/new?labels=C-bug%2C+I-ICE%2C+T-compiler&template=ice.md
       >
       > note: please make sure that you have updated to the latest nightly
       >
       > note: please attach the file at `/build/lovely-injector-0.7.1-vendor/retour-0.4.0-alpha.2/rustc-ice-2025-09-13T04_13_13-1463.txt` to your bug report
       >
       > note: compiler flags: --crate-type lib -C opt-level=3 -C embed-bitcode=no -C linker=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/cc -C force-frame-pointers=yes
       >
       > note: some of the compiler flags provided by cargo are hidden
       >
       > query stack during panic:
       > end of query stack
       > error: could not compile `retour` (lib); 300 warnings emitted
       >
       > Caused by:
       >   process didn't exit successfully: `rustc --crate-name retour --edition=2018 /build/lovely-injector-0.7.1-vendor/retour-0.4.0-alpha.2/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type lib --emit=dep-info,metadata,link -C opt-level=3 -C embed-bitcode=no --cfg 'feature="default"' --cfg 'feature="nightly"' --cfg 'feature="static-detour"' --check-cfg 'cfg(docsrs,test)' --check-cfg 'cfg(feature, values("default", "nightly", "static-detour", "thiscall-abi"))' -C metadata=c90db2a7591502fa -C extra-filename=-cc40602ce97b3f74 --out-dir /build/source/target/x86_64-unknown-linux-gnu/release/deps --target x86_64-unknown-linux-gnu -C linker=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/cc -L dependency=/build/source/target/x86_64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern cfg_if=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcfg_if-d4b1c849b2c6d021.rmeta --extern generic_array=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libgeneric_array-83f9d420e610c003.rmeta --extern iced_x86=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libiced_x86-1b8c23edeaecdc45.rmeta --extern libc=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblibc-aec260fc9dcac5bb.rmeta --extern mmap=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libmmap_fixed_fixed-ea9e95b788415b23.rmeta --extern once_cell=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libonce_cell-49a6b96812f274d2.rmeta --extern region=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libregion-bff305e7a10223ad.rmeta --extern slice_pool=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libslice_pool2-a4c48eb12e691cd3.rmeta --cap-lints allow -Cforce-frame-pointers=yes` (exit status: 101)
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
         nix log /nix/store/mpx1qkc84c20a9y28avhcpwwspj16fk0-lovely-injector-0.7.1.drv
error: Cannot build '/nix/store/01akyanx10dmmlya0dglg88mb55n9m7n-balatro-1.0.1o.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/y45l21r5lmpfyqv1q1bbkqwvpkad90hz-balatro-1.0.1o
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.5, NixOS, 25.11 (Xantusia), 25.11.20250905.8eb28ad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/6wpzhvnb026lab4b2pzph2qlql4zwasa-source`

### Notify maintainers

@antipatico 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/442544
