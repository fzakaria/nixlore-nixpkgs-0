From: "joslynesser" <joslynesser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacetimedb: 1.2.0 -> 1.3.0
Date: Tue, 19 Aug 2025 01:44:04 +0000
Message-ID: <434800.c3198941260@nixpkgs.nixlore.dev>
In-Reply-To: <434800@nixpkgs.nixlore.dev>
References: <434800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434800#issuecomment-3198941260
X-GitHub-Login: joslynesser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting build error locally on `aarch64-darwin`, investigating:

```
error: builder for '/nix/store/9c70x0hg13ff0z1a5q0aq6mbk1xmvicw-spacetimedb-1.3.0.drv' failed with exit code 101;
       last 25 log lines:
       >   cargo:rerun-if-env-changed=RUSTY_V8_MIRROR
       >   cargo:rerun-if-env-changed=RUSTY_V8_SRC_BINDING_PATH
       >   cargo:rerun-if-env-changed=SCCACHE
       >   cargo:rerun-if-env-changed=V8_FORCE_DEBUG
       >   cargo:rerun-if-env-changed=V8_FROM_SOURCE
       >   cargo:rerun-if-env-changed=PYTHON
       >   cargo:rerun-if-env-changed=DISABLE_CLANG
       >   cargo:rerun-if-env-changed=EXTRA_GN_ARGS
       >   cargo:rerun-if-env-changed=PRINT_GN_ARGS
       >   cargo:rerun-if-env-changed=CARGO_ENCODED_RUSTFLAGS
       >   cargo:rustc-link-lib=static=rusty_v8
       >   lockfile: "/private/tmp/nix-build-spacetimedb-1.3.0.drv-0/source/target/aarch64-apple-darwin/release/build/v8.fslock"
       >   cargo:rustc-env=RUSTY_V8_SRC_BINDING_PATH=/private/tmp/nix-build-spacetimedb-1.3.0.drv-0/spacetimedb-1.3.0-vendor/v8-137.2.1/gen/src_binding_release_aarch64-apple-darwin.rs
       >   static lib URL: https://github.com/denoland/rusty_v8/releases/download/v137.2.1/librusty_v8_release_aarch64-apple-darwin.a.gz
       >   cargo:rustc-link-search=/private/tmp/nix-build-spacetimedb-1.3.0.drv-0/source/target/aarch64-apple-darwin/release/gn_out/obj
       >   Looking for download in '"/homeless-shelter/.cargo/.rusty_v8/https___github_com_denoland_rusty_v8_releases_download_v137_2_1_librusty_v8_release_aarch64_apple_darwin_a_gz"'
       >   Downloading (using Python) https://github.com/denoland/rusty_v8/releases/download/v137.2.1/librusty_v8_release_aarch64-apple-darwin.a.gz
       >   Python downloader failed, trying with curl.
       >
       >   --- stderr
       >
       >   thread 'main' panicked at /private/tmp/nix-build-spacetimedb-1.3.0.drv-0/spacetimedb-1.3.0-vendor/v8-137.2.1/build.rs:550:10:
       >   called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }
```
