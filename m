From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/26] rustPlatform.cargoSetupHook: Force system libs
Date: Tue, 30 Jun 2026 15:52:18 +0000
Message-ID: <537108.patch.44cddf92c432@nixpkgs.nixlore.dev>
In-Reply-To: <537108@nixpkgs.nixlore.dev>
References: <537108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537108/commits/44cddf92c432c6abfe193c88e705c5b3e9498a14
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set env vars to try and force to use Nixpkgs libraries
---
 .../rust/hooks/cargo-setup-hook.sh            | 61 +++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
index 4ba6760a1a23..862646b9d972 100644
--- a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
@@ -86,6 +86,67 @@ cargoSetupPostPatchHook() {
     echo "Finished cargoSetupPostPatchHook"
 }
 
+cargoUseSystemLibs() {
+  # Sentinel directory that doesn't exist. For packages
+  # Where you tell it directories, but can't force it to only
+  # use system libraries
+  #
+  # Note that this isn't perfect, as some have fallbacks if their probing fails.
+  local -r sentinel_dir="$(mktemp -du nixpkgs.XXXX)/use/system/library"
+
+  # https://docs.rs/system-deps/8.0.0/system_deps/#internally-build-system-libraries
+  export SYSTEM_DEPS_BUILD_INTERNAL="never"
+
+  # https://github.com/aws/aws-lc-rs/blob/741dbf573a64b6a1e1e6b7c1131a0f8153a28441/aws-lc-sys/README.md#automatic-detection
+  export AWS_LC_SYS_USE_SYSTEM="1"
+
+  # https://github.com/rust-openssl/rust-openssl/blob/b46d5ec06144795e8f9e118c44bebd392956917a/openssl-sys/build/main.rs#L53
+  export OPENSSL_NO_VENDOR="1"
+
+  # 1 = Links statically to the vendored one
+  # 0 = Use pkg-config
+  # https://github.com/rust-lang/libz-sys/blob/2ce3271849d85329b668e0bac9f21427ecf8aef9/build.rs#L256
+  export LIBZ_SYS_STATIC="0"
+
+  # https://github.com/rusqlite/rusqlite/blob/db83b9b08d9cab73f912501eefb8df7b100acd7d/libsqlite3-sys/build.rs#L53
+  export LIBSQLITE3_SYS_USE_PKG_CONFIG="1"
+
+  # https://github.com/gyscos/zstd-rs/blob/ad18ca4e275aed9acc3087d7c1c65d03ab67ad6e/zstd-safe/zstd-sys/build.rs#L279
+  export ZSTD_SYS_USE_PKG_CONFIG="1"
+
+  # https://github.com/rust-lang/git2-rs/blob/a00922bcdf0f78419aa5dd0d3643e73ce01672a8/libgit2-sys/build.rs#L95
+  export LIBGIT2_NO_VENDOR="1"
+
+  # https://github.com/sodiumoxide/sodiumoxide/blob/3057acb1a030ad86ed8892a223d64036ab5e8523/libsodium-sys/build.rs#L34
+  export SODIUM_USE_PKG_CONFIG="1"
+
+  # https://github.com/rust-onig/rust-onig/blob/73e63eb3eea6d93d24a4aadf7fea580287750c7d/onig_sys/build.rs#L250
+  export RUSTONIG_SYSTEM_LIBONIG="1"
+
+  # https://github.com/rust-lang/ssh2-rs/blob/0a11bdd4eecf4525e540c30f14b15ab1c07194b7/libssh2-sys/build.rs#L23
+  export LIBSSH2_SYS_USE_PKG_CONFIG="1"
+
+  # We can only supply the src dir.
+  # https://github.com/nginx/ngx-rust/tree/main/nginx-sys#input-variables
+  # Since we don't want to pull it in for every build, we set it to a dummy value
+  # in all builds, but lets the user set it via `env.NGINX_SOURCE_DIR = nginx.src`
+  export NGINX_SOURCE_DIR="${NGINX_SOURCE_DIR:-"$sentinel_dir/nginx/src"}"
+
+  # We can only supply the lib and include dirs
+  # https://github.com/duckdb/duckdb-rs/blob/ea700a79534c8e8c22a9ac685135f15c31de91d3/crates/libduckdb-sys/build.rs#L203
+  # Set to sentinel by default again
+  # There is also a DUCKDB_LIB_DIR var, but I think only one needs to be set.
+  export DUCKDB_DOWNLOAD_LIB="0"
+  export DUCKDB_INCLUDE_DIR="${DUCKDB_INCLUDE_DIR:-"$sentinel_dir/duckdb/include"}"
+
+  # https://github.com/tikv/jemallocator/blob/a181911517adff5331e43dfd9804086f7c392a25/jemalloc-sys/build.rs#L132
+  export JEMALLOC_OVERRIDE="${JEMALLOC_OVERRIDE:-"$sentinel_dir/lib/libjemalloc"}"
+}
+
+if [[ -z "${dontCargoUseSystemLibs-}" ]]; then
+  preConfigureHooks+=(cargoUseSystemLibs)
+fi
+
 if [ -z "${dontCargoSetupPostUnpack-}" ]; then
   postUnpackHooks+=(cargoSetupPostUnpackHook)
 fi
