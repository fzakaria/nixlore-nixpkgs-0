From: "elisaado" <elisaado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: fixes and corrections
Date: Thu, 16 Apr 2026 10:52:57 +0000
Message-ID: <508722.c4259444498@nixpkgs.nixlore.dev>
In-Reply-To: <508722@nixpkgs.nixlore.dev>
References: <508722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508722#issuecomment-4259444498
X-GitHub-Login: elisaado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit fails to build on aarch64-linux... I can confirm 0.230.1 does build. The error I get on this commit (zed version 0.231.1) is pasted below
```
       >    Compiling rustls-platform-verifier v0.5.3
       > error: linking with `/nix/store/waack2w5n0208w1qy7pxnwxbsq2n26vm-gcc-wrapper-15.2.0/bin/cc` failed: exit status: 1
       >   |
       >   = note:  "/nix/store/waack2w5n0208w1qy7pxnwxbsq2n26vm-gcc-wrapper-15.2.0/bin/cc" "-Wl,--version-script=/build/source/target/aarch64-unknown-linux-gnu/release/deps/rustcRRAAzN/list" "-Wl,--no-undefined-version" "/build/source/target/aarch64-unknown-linux-gnu/release/deps/rustcRRAAzN/symbols.o" "<2 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "/build/source/target/aarch64-unknown-linux-gnu/release/deps/{librustls_native_certs-0d620b953ee6f02d,libopenssl_probe-4a169357a1abe055,libonce_cell-6aa0b70a88ffbf5c,librustls-d0328e0923d0d033,libsubtle-0d08b246c4e1d48a,libwebpki-d45122694f4c036b,libaws_lc_rs-7d02b8bd8bd50f91,libuntrusted-6134c02a9f4b320c,libaws_lc_sys-df9764af8fef212a,libring-19af1b333f7b5d70,libgetrandom-398562b6c16685b6,libuntrusted-36105310fd3a5cd9,liblibc-fc3726599e84e7b0,libcfg_if-53f9495ed709ceb6,librustls_pki_types-b847f1eb30e2128c,libzeroize-5d9bfd41b8d33c02,liblog-6e1447ff507ba001,libvalue_bag-a02bcd405e8c1e46,libvalue_bag_serde1-43aba5936f78e536,libserde_fmt-4d92c58242a5b657,libserde-63231ab78953ea7a,liberased_serde-d22c430911855856,libtypeid-aef9917b483161c5,libserde_core-7b7c3380a90e657c}.rlib" "<sysroot>/lib/rustlib/aarch64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/build/source/target/aarch64-unknown-linux-gnu/release/deps/rustcRRAAzN/raw-dylibs" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "/build/source/target/aarch64-unknown-linux-gnu/release/build/aws-lc-sys-d6d67f78eac93bbe/out" "-L" "/build/source/target/aarch64-unknown-linux-gnu/release/build/ring-aba9844cb074bb24/out" "-L" "<sysroot>/lib/rustlib/aarch64-unknown-linux-gnu/lib" "-o" "/build/source/target/aarch64-unknown-linux-gnu/release/deps/librustls_platform_verifier-25bf85ead65a55d5.so" "-Wl,--gc-sections" "-shared" "-Wl,-z,relro,-z,now" "-Wl,-O1" "-nodefaultlibs" "-fuse-ld=lld"
       >   = note: some arguments are omitted. use `--verbose` to show all linker arguments
       >   = note: collect2: fatal error: cannot find 'ld'
       >           compilation terminated.
       >
       >
       > error: could not compile `rustls-platform-verifier` (lib) due to 1 previous error
```
