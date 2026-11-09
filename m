From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: fix build with forced system libraries
Date: Mon, 09 Nov 2026 06:56:07 +0000
Message-ID: <585169.rc4510140044@nixpkgs.nixlore.dev>
In-Reply-To: <585169.rc4509012099@nixpkgs.nixlore.dev>
References: <585169@nixpkgs.nixlore.dev> <585169.rc4509012099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585169#discussion_r4510140044
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-tuwunel/package.nix b/pkgs/by-name/ma/matrix-tuwunel/package.nix
> @@ -120,13 +122,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
>    env = {
>      ZSTD_SYS_USE_PKG_CONFIG = true;
>      ROCKSDB_INCLUDE_DIR = "${rocksdb'}/include";
>      ROCKSDB_LIB_DIR = "${rocksdb'}/lib";
> +  }
> +  // lib.optionalAttrs enableJemalloc {
> +    JEMALLOC_OVERRIDE = "${jemalloc}/lib/libjemalloc.so";

Yes, I naively tried it, but I got a compilation error
```
...
          /nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: /build/source/target/x86_64-unknown-linux-gnu/release/deps/tuwunel-c689316ef163730e.zune_jpeg-2a4247317702ba03.zune_jpeg.b2a4056d07f4376e-cgu.3.rcgu.o.rcgu.o: in function `core::ptr::drop_glue::<zune_jpeg::errors::DecodeErrors>':
          zune_jpeg.b2a4056d07f4376e-cgu.3:(.text._RINvNtCselJm2oD79YW_4core3ptr9drop_glueNtNtCsfkTOJGS3hN2_9zune_jpeg6errors12DecodeErrorsEBF_+0x3c): undefined reference to `sdallocx'
          /nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: /build/source/target/x86_64-unknown-linux-gnu/release/deps/tuwunel-c689316ef163730e.zune_jpeg-2a4247317702ba03.zune_jpeg.b2a4056d07f4376e-cgu.3.rcgu.o.rcgu.o: in function `<zune_jpeg::huffman::HuffmanTable>::new':
          zune_jpeg.b2a4056d07f4376e-cgu.3:(.text._RNvMNtCsfkTOJGS3hN2_9zune_jpeg7huffmanNtB2_12HuffmanTable3new+0x1480): undefined reference to `mallocx'
          collect2: error: ld returned 1 exit status
          
  = note: some `extern` functions couldn't be found; some native libraries may need to be installed or have their path specified
  = note: use the `-l` flag to specify native libraries to link
  = note: use the `cargo:rustc-link-lib` directive to specify the native libraries to link with Cargo (see https://doc.rust-lang.org/cargo/reference/build-scripts.html#rustc-link-lib)

error: could not compile `tuwunel` (bin "tuwunel") due to 1 previous error
```
I'll look into it a little more, then
