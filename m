From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phira-unwrapped: 0.8.2 -> 0.8.3
Date: Sat, 07 Nov 2026 06:54:15 +0000
Message-ID: <584310.patch.9eaab215ecd7@nixpkgs.nixlore.dev>
In-Reply-To: <584310@nixpkgs.nixlore.dev>
References: <584310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584310/commits/9eaab215ecd78362c99542865af387649e67e34f
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/ph/phira-unwrapped/ffmpeg.patch  | 33 ++++++++-----------
 pkgs/by-name/ph/phira-unwrapped/package.nix   |  8 ++---
 pkgs/by-name/ph/phira-unwrapped/tracing.patch | 27 ++++-----------
 pkgs/by-name/ph/phira/package.nix             |  2 +-
 4 files changed, 26 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/ph/phira-unwrapped/ffmpeg.patch b/pkgs/by-name/ph/phira-unwrapped/ffmpeg.patch
index d0ec23daa46b..a6ab9cd455d1 100644
--- a/pkgs/by-name/ph/phira-unwrapped/ffmpeg.patch
+++ b/pkgs/by-name/ph/phira-unwrapped/ffmpeg.patch
@@ -1,33 +1,28 @@
 diff --git a/prpr-avc/Cargo.toml b/prpr-avc/Cargo.toml
 --- a/prpr-avc/Cargo.toml
 +++ b/prpr-avc/Cargo.toml
-@@ -9,6 +9,9 @@
- thiserror = "2.0.18"
+@@ -10,6 +10,7 @@
  tracing = { workspace = true }
  
-+[build-dependencies]
+ [build-dependencies]
 +pkg-config = "0.3"
-+
- [target.'cfg(target_env = "ohos")'.dependencies]
- sasa = { workspace = true, default-features = false, features = ["ohos"] }
- 
+ flate2 = "1"
+ tar = "0.4"
+ ureq = "2"
 diff --git a/prpr-avc/build.rs b/prpr-avc/build.rs
 --- a/prpr-avc/build.rs
 +++ b/prpr-avc/build.rs
-@@ -1,10 +1,5 @@
--use std::path::Path;
--
+@@ -8,8 +8,8 @@
+ const EXPECTED_LIBS: &[&str] = &["libavcodec.a", "libavformat.a", "libavutil.a", "libswresample.a", "libswscale.a"];
+
  fn main() {
--    let libs_dir = std::env::var("PRPR_AVC_LIBS").unwrap_or_else(|_| format!("{}/static-lib", std::env::var("CARGO_MANIFEST_DIR").unwrap()));
--    let libs_path = Path::new(&libs_dir).join(std::env::var("TARGET").unwrap());
--    let libs_path = libs_path.display();
--    println!("cargo:rustc-link-search={libs_path}");
--    println!("cargo:rustc-link-lib=z");
--    println!("cargo:rerun-if-changed={libs_path}");
+-    if let Err(err) = run() {
+-        panic!("[prpr-avc] {err}");
 +    for lib in ["libavformat", "libavcodec", "libavutil", "libswscale", "libswresample"] {
 +        pkg_config::Config::new().statik(false).probe(lib).unwrap();
-+    }
+     }
  }
+
 diff --git a/prpr-avc/src/ffi.rs b/prpr-avc/src/ffi.rs
 --- a/prpr-avc/src/ffi.rs
 +++ b/prpr-avc/src/ffi.rs
@@ -55,7 +50,7 @@ diff --git a/prpr-avc/src/ffi.rs b/prpr-avc/src/ffi.rs
  extern "C" {
      pub fn avcodec_find_decoder(id: AVCodecID) -> *mut AVCodec;
      pub fn avcodec_alloc_context3(codec: *const AVCodec) -> *mut AVCodecContext;
-@@ -61,7 +58,6 @@
+@@ -62,7 +59,6 @@
      pub fn avcodec_flush_buffers(avctx: *mut AVCodecContext);
  }
  
@@ -63,7 +58,7 @@ diff --git a/prpr-avc/src/ffi.rs b/prpr-avc/src/ffi.rs
  extern "C" {
      pub fn sws_getContext(
          srcW: ::std::os::raw::c_int,
-@@ -86,7 +82,6 @@
+@@ -87,7 +83,6 @@
      ) -> ::std::os::raw::c_int;
  }
  
diff --git a/pkgs/by-name/ph/phira-unwrapped/package.nix b/pkgs/by-name/ph/phira-unwrapped/package.nix
index f1087416b8f8..6b8cba231cfc 100644
--- a/pkgs/by-name/ph/phira-unwrapped/package.nix
+++ b/pkgs/by-name/ph/phira-unwrapped/package.nix
@@ -14,7 +14,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "phira-unwrapped";
-  version = "0.8.2";
+  version = "0.8.3";
 
   __structuredAttrs = true;
 
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "TeamFlos";
     repo = "phira";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SjqWdMv2BF7+5IURex45yWpHH5iPnXhyZoLf1eCcI6E=";
+    hash = "sha256-Ev0TJVjrXwHg+wgQCTBaUmpgwC/fA62ldrSrBzLQrXI=";
   };
 
   nativeBuildInputs = [
@@ -47,14 +47,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # use dynamically linked ffmpeg instead of expecting static lib
     ./ffmpeg.patch
 
-    # missing macro from tracing crate
+    # missing warn macro import
     ./tracing.patch
 
     # allow using env var to specify location of assets and data
     ./assets.patch
   ];
 
-  cargoHash = "sha256-Mfrwxz/j1ksJMBnOXEheV85GevMwbI1oDj8xhEMuaEQ=";
+  cargoHash = "sha256-EqYKFRBd79dYWH9PrzHJpoMoSEE9UIG6lbHTf+hxBU8=";
 
   # The developer put assets necessary for this test in gitignore, so it cannot run.
   checkFlags = [ "--skip=test_parse_chart" ];
diff --git a/pkgs/by-name/ph/phira-unwrapped/tracing.patch b/pkgs/by-name/ph/phira-unwrapped/tracing.patch
index af12320f72fd..f67a4608df54 100644
--- a/pkgs/by-name/ph/phira-unwrapped/tracing.patch
+++ b/pkgs/by-name/ph/phira-unwrapped/tracing.patch
@@ -1,24 +1,11 @@
-diff --git a/phira-monitor/Cargo.toml b/phira-monitor/Cargo.toml
-index f706fb1..1af4ff4 100644
---- a/phira-monitor/Cargo.toml
-+++ b/phira-monitor/Cargo.toml
-@@ -24,6 +24,7 @@ serde_json = { workspace = true }
- serde_yaml = { workspace = true }
- tokio = { workspace = true }
- uuid = { workspace = true, features = ["v4"] }
-+tracing = "0.1"
- 
- phira-mp-client = { workspace = true }
- phira-mp-common = { workspace = true }
 diff --git a/phira-monitor/src/main.rs b/phira-monitor/src/main.rs
-index 809a7c4..e780566 100644
 --- a/phira-monitor/src/main.rs
 +++ b/phira-monitor/src/main.rs
-@@ -14,6 +14,7 @@ use prpr::{
- use scene::MainScene;
- use serde::Deserialize;
- use std::fs::File;
-+use tracing::warn;
+@@ -3,6 +3,7 @@
+ mod scene;
  
- mod dir {
-     use anyhow::Result;
+ use anyhow::{Context, Result};
++use log::warn;
+ use macroquad::prelude::*;
+ use prpr::{
+     core::init_assets,
diff --git a/pkgs/by-name/ph/phira/package.nix b/pkgs/by-name/ph/phira/package.nix
index c145af754179..f11dcfdc592d 100644
--- a/pkgs/by-name/ph/phira/package.nix
+++ b/pkgs/by-name/ph/phira/package.nix
@@ -12,7 +12,7 @@
   # A derivation or a path that contains a dir `assets`.
   overrideAssets ? fetchzip {
     url = "https://github.com/TeamFlos/phira/releases/download/v${phira-unwrapped.version}/Phira-windows-x86_64-v${phira-unwrapped.version}.zip";
-    hash = "sha256-HmpHLiaCFfM+qdlduwst46FsgFRykRRJmw7iOmTnHJU=";
+    hash = "sha256-tstS4he6SleX0xbpw4sTBLwZn/1gmbxUcEn7ZCMEM0Q=";
     stripRoot = false;
     meta.license = lib.licenses.unfree;
   },
