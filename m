From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocksdb_{6_23,7_10,8_11,8_3,9_10}: moved to by-name, rocksdb_11_8: init at 11.8.1
Date: Tue, 17 Nov 2026 04:29:33 +0000
Message-ID: <587443.c6938364387@nixpkgs.nixlore.dev>
In-Reply-To: <587443@nixpkgs.nixlore.dev>
References: <587443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587443#issuecomment-6938364387
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587443`
Commit: `543957414eef6ee1e6650485a2d3a52f54ce36b1`

---
### `x86_64-linux`

  ⏩ 5 packages marked as broken and skipped:

- haskellPackages.corenlp-parser
- haskellPackages.glean
- haskellPackages.glean-lsp
- haskellPackages.lsm-tree
- haskellPackages.servant-auth-token-rocksdb

  ❌ 2 packages failed to build:

- stalwart_0_16
- surrealdb

  ✅ 38 packages built:

- autotier
- chickenPackages_5.chickenEggs.rocksdb
- electrs
- blockbook
- fulcrum
- haskellPackages.haskoin-node
- haskellPackages.rocksdb-haskell
- haskellPackages.rocksdb-haskell-jprupp
- haskellPackages.rocksdb-query
- kvrocks
- haskellPackages.haskoin-store
- matrix-conduit
- matrix-continuwuity
- matrix-tuwunel
- polkadot
- prometheus-kvrocks-exporter
- python313Packages.sourmash
- python314Packages.sourmash
- ceph (ceph-client, ceph-dev, libceph)
- rocksdb
- ceph-csi
- rocksdb_8_3
- rocksdb_9_10
- rocksdb_8_11
- rocksdb_11_8
- solana-agave
- solana-cli
- sortmerna
- stalwart-enterprise
- stalwart_0_15
- rocksdb_6_23
- rocksdb_7_10
- zenoh-backend-rocksdb
- stalwart_1_0
- blockstream-electrs
- sambaFull (samba4Full)
- zenoh-backend-filesystem
- qemu_full

---

stalwart_0_16
<pre>  cargo:rerun-if-env-changed=OPENSSL_DIR
  cargo:warning=Environment Variable found &#x27;OPENSSL_DIR&#x27;: &#x27;/nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev&#x27;
  cargo:rerun-if-env-changed=OPENSSL_INCLUDE_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=OPENSSL_INCLUDE_DIR
  cargo:rerun-if-env-changed=OPENSSL_LIB_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=OPENSSL_LIB_DIR
  cargo:warning=Environment Variable found &#x27;OPENSSL_LIB_DIR&#x27;: &#x27;/nix/store/3h4ifcg10i9j0kj5c0cmas23v15pc7cl-openssl-3.5.9/lib&#x27;
  cargo:warning=Ignoring candidate AWS-LC at /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev: No crypto library found in /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib
  Expected one of: libcrypto.a, libcrypto-awslc.a, libcrypto.so, libcrypto-awslc.so
  cargo:warning=Only dynamic crypto library found in system install; using dynamic linking.
  cargo:warning=Ignoring candidate AWS-LC at /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev: Failed to read /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/include/openssl/base.h: No such file or directory (os error 2)

  --- stderr

  thread &#x27;main&#x27; (1517) panicked at /build/stalwart-0.16.27-vendor/source-registry-0/aws-lc-sys-0.46.0/builder/main.rs:746:9:
  AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
  Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
  Re-run with `-vv` to see why each discovered candidate was rejected.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

surrealdb
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR

  --- stderr

  thread &#x27;main&#x27; (1306) panicked at /build/surrealdb-3.0.0-vendor/source-registry-0/zstd-sys-2.0.16+zstd.1.5.7/build.rs:60:10:
  Can&#x27;t probe for zstd in pkg-config:
  pkg-config exited with status code 1
  &gt; PKG_CONFIG_PATH=/nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib/pkgconfig PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --static --libs --cflags libzstd

  The system library `libzstd` required by crate `zstd-sys` was not found.
  The file `libzstd.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib/pkgconfig

  HINT: you may need to install a package such as libzstd, libzstd-dev or libzstd-devel.

  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
