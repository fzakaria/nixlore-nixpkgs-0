From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balatro: add requireFile message
Date: Mon, 22 Sep 2025 21:57:34 +0000
Message-ID: <441819.r3255307186@nixpkgs.nixlore.dev>
In-Reply-To: <441819@nixpkgs.nixlore.dev>
References: <441819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441819#pullrequestreview-3255307186
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am facing this build issue after adding the require file:
```
error: builder for '/nix/store/5vicnfh1hnbdzc0csy8v0ywwr6y2hx23-lovely-injector-0.7.1.drv' failed with exit code 101;
       last 25 log lines:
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
       > note: please attach the file at `/build/lovely-injector-0.7.1-vendor/retour-0.4.0-alpha.2/rustc-ice-2025-09-22T21_54_37-1403.txt` to your bug report
       >
       > note: compiler flags: --crate-type lib -C opt-level=3 -C embed-bitcode=no -C linker=/nix/store/95k9rsn1zsw1yvir8mj824ldhf90i4qw-gcc-wrapper-14.3.0/bin/cc -C force-frame-pointers=yes
       >
       > note: some of the compiler flags provided by cargo are hidden
       >
       > query stack during panic:
       > end of query stack
       > error: could not compile `retour` (lib); 300 warnings emitted
       >
       > Caused by:
       >   process didn't exit successfully: `rustc --crate-name retour --edition=2018 /build/lovely-injector-0.7.1-vendor/retour-0.4.0-alpha.2/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type lib --emit=dep-info,metadata,link -C opt-level=3 -C embed-bitcode=no --cfg 'feature="default"' --cfg 'feature="nightly"' --cfg 'feature="static-detour"' --check-cfg 'cfg(docsrs,test)' --check-cfg 'cfg(feature, values("default", "nightly", "static-detour", "thiscall-abi"))' -C metadata=c90db2a7591502fa -C extra-filename=-cc40602ce97b3f74 --out-dir /build/source/target/x86_64-unknown-linux-gnu/release/deps --target x86_64-unknown-linux-gnu -C linker=/nix/store/95k9rsn1zsw1yvir8mj824ldhf90i4qw-gcc-wrapper-14.3.0/bin/cc -L dependency=/build/source/target/x86_64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern cfg_if=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcfg_if-d4b1c849b2c6d021.rmeta --extern generic_array=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libgeneric_array-83f9d420e610c003.rmeta --extern iced_x86=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libiced_x86-1b8c23edeaecdc45.rmeta --extern libc=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblibc-aec260fc9dcac5bb.rmeta --extern mmap=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libmmap_fixed_fixed-ea9e95b788415b23.rmeta --extern once_cell=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libonce_cell-49a6b96812f274d2.rmeta --extern region=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libregion-bff305e7a10223ad.rmeta --extern slice_pool=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libslice_pool2-a4c48eb12e691cd3.rmeta --cap-lints allow -Cforce-frame-pointers=yes` (exit status: 101)
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
         nix log /nix/store/5vicnfh1hnbdzc0csy8v0ywwr6y2hx23-lovely-injector-0.7.1.drv
error: 1 dependencies of derivation '/nix/store/jf65ixn78vpzwvsjmx98387f41c9brb4-balatro-1.0.1o.drv' failed to build
```
