From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocksdb_{6_23,7_10,8_11,8_3,9_10}: moved to by-name, rocksdb_11_8: init at 11.8.1
Date: Tue, 17 Nov 2026 01:18:42 +0000
Message-ID: <587443.c6934752862@nixpkgs.nixlore.dev>
In-Reply-To: <587443@nixpkgs.nixlore.dev>
References: <587443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587443#issuecomment-6934752862
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587443`
Commit: `543957414eef6ee1e6650485a2d3a52f54ce36b1`

---
### `aarch64-darwin`

  ⏩ 6 packages marked as broken and skipped:

- haskellPackages.corenlp-parser
- haskellPackages.glean
- haskellPackages.glean-lsp
- haskellPackages.servant-auth-token-rocksdb
- matrix-tuwunel
- polkadot

  ❌ 4 packages failed to build:

- fulcrum
- solana-agave
- stalwart_0_16
- surrealdb

  ✅ 28 packages built:

- blockbook
- blockstream-electrs
- chickenPackages_5.chickenEggs.rocksdb
- electrs
- haskellPackages.haskoin-node
- haskellPackages.haskoin-store
- haskellPackages.rocksdb-haskell
- haskellPackages.rocksdb-haskell-jprupp
- haskellPackages.rocksdb-query
- kvrocks
- matrix-conduit
- matrix-continuwuity
- prometheus-kvrocks-exporter
- python313Packages.sourmash
- python314Packages.sourmash
- rocksdb
- rocksdb_11_8
- rocksdb_6_23
- rocksdb_7_10
- rocksdb_8_11
- rocksdb_8_3
- rocksdb_9_10
- solana-cli
- stalwart-enterprise
- stalwart_0_15
- stalwart_1_0
- zenoh-backend-filesystem
- zenoh-backend-rocksdb

---

Error logs: `aarch64-darwin`

solana-agave
<pre>   Compiling reqwest-middleware v0.4.2
   Compiling nom v7.0.0
   Compiling ark-ff v0.5.0
   Compiling solana-perf v4.2.0 (/nix/var/nix/builds/nix-27849-1152904532/source/perf)
   Compiling minicbor v0.19.1
   Compiling solana-rpc-client-api v4.2.0 (/nix/var/nix/builds/nix-27849-1152904532/source/rpc-client-api)
   Compiling elliptic-curve v0.13.8
error: failed to run custom build command for `libusb1-sys v0.7.0`

Caused by:
  process didn&#x27;t exit successfully: `/nix/var/nix/builds/nix-27849-1152904532/source/target/release/build/libusb1-sys-6006e6d21c5de8d8/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-env-changed=LIBUSB_STATIC

  --- stderr

  thread &#x27;main&#x27; (6264971) panicked at /nix/var/nix/builds/nix-27849-1152904532/solana-agave-4.2.0-vendor/source-registry-0/libusb1-sys-0.7.0/build.rs:30:10:
  called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: &quot;No such file or directory&quot; }
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

stalwart_0_16
<pre>  cargo:rerun-if-env-changed=OPENSSL_DIR
  cargo:warning=Environment Variable found &#x27;OPENSSL_DIR&#x27;: &#x27;/nix/store/ckyrappyk5ap81c6ci1zcpcazdp7zwbq-openssl-3.5.9-dev&#x27;
  cargo:rerun-if-env-changed=OPENSSL_INCLUDE_DIR_aarch64_apple_darwin
  cargo:rerun-if-env-changed=OPENSSL_INCLUDE_DIR
  cargo:rerun-if-env-changed=OPENSSL_LIB_DIR_aarch64_apple_darwin
  cargo:rerun-if-env-changed=OPENSSL_LIB_DIR
  cargo:warning=Environment Variable found &#x27;OPENSSL_LIB_DIR&#x27;: &#x27;/nix/store/bm84yg0c8y8z0in61ywbxb0r3kcv2s7p-openssl-3.5.9/lib&#x27;
  cargo:warning=Ignoring candidate AWS-LC at /nix/store/ckyrappyk5ap81c6ci1zcpcazdp7zwbq-openssl-3.5.9-dev: No crypto library found in /nix/store/ckyrappyk5ap81c6ci1zcpcazdp7zwbq-openssl-3.5.9-dev/lib
  Expected one of: libcrypto.a, libcrypto-awslc.a, libcrypto.dylib, libcrypto-awslc.dylib
  cargo:warning=Only dynamic crypto library found in system install; using dynamic linking.
  cargo:warning=Ignoring candidate AWS-LC at /nix/store/ckyrappyk5ap81c6ci1zcpcazdp7zwbq-openssl-3.5.9-dev: Failed to read /nix/store/ckyrappyk5ap81c6ci1zcpcazdp7zwbq-openssl-3.5.9-dev/include/openssl/base.h: No such file or directory (os error 2)

  --- stderr

  thread &#x27;main&#x27; (6357569) panicked at /nix/var/nix/builds/nix-27849-1152904535/stalwart-0.16.27-vendor/source-registry-0/aws-lc-sys-0.46.0/builder/main.rs:746:9:
  AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
  Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
  Re-run with `-vv` to see why each discovered candidate was rejected.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

surrealdb
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64_apple_darwin
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR

  --- stderr

  thread &#x27;main&#x27; (6383829) panicked at /nix/var/nix/builds/nix-27849-1152904537/surrealdb-3.0.0-vendor/source-registry-0/zstd-sys-2.0.16+zstd.1.5.7/build.rs:60:10:
  Can&#x27;t probe for zstd in pkg-config:
  pkg-config exited with status code 1
  &gt; PKG_CONFIG_PATH=/nix/store/ckyrappyk5ap81c6ci1zcpcazdp7zwbq-openssl-3.5.9-dev/lib/pkgconfig PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --static --libs --cflags libzstd

  The system library `libzstd` required by crate `zstd-sys` was not found.
  The file `libzstd.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/ckyrappyk5ap81c6ci1zcpcazdp7zwbq-openssl-3.5.9-dev/lib/pkgconfig

  HINT: you may need to install a package such as libzstd, libzstd-dev or libzstd-devel.

  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

</details
