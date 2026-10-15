From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phira-unwrapped: 0.8.0 -> 0.8.2
Date: Thu, 15 Oct 2026 06:16:11 +0000
Message-ID: <574273.patch.72fa1b391542@nixpkgs.nixlore.dev>
In-Reply-To: <574273@nixpkgs.nixlore.dev>
References: <574273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574273/commits/72fa1b391542a404ecc3881c4f26b14c6ac5e186
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/ph/phira-unwrapped/ffmpeg.patch | 73 ++++----------------
 pkgs/by-name/ph/phira-unwrapped/package.nix  | 11 +--
 pkgs/by-name/ph/phira/package.nix            |  2 +-
 3 files changed, 19 insertions(+), 67 deletions(-)

diff --git a/pkgs/by-name/ph/phira-unwrapped/ffmpeg.patch b/pkgs/by-name/ph/phira-unwrapped/ffmpeg.patch
index a517f471722f..d0ec23daa46b 100644
--- a/pkgs/by-name/ph/phira-unwrapped/ffmpeg.patch
+++ b/pkgs/by-name/ph/phira-unwrapped/ffmpeg.patch
@@ -1,8 +1,7 @@
 diff --git a/prpr-avc/Cargo.toml b/prpr-avc/Cargo.toml
-index eea4b7b..134e02b 100644
 --- a/prpr-avc/Cargo.toml
 +++ b/prpr-avc/Cargo.toml
-@@ -9,6 +9,9 @@ edition = "2021"
+@@ -9,6 +9,9 @@
  thiserror = "2.0.18"
  tracing = { workspace = true }
  
@@ -13,12 +12,11 @@ index eea4b7b..134e02b 100644
  sasa = { workspace = true, default-features = false, features = ["ohos"] }
  
 diff --git a/prpr-avc/build.rs b/prpr-avc/build.rs
-index 961b032..eb2c684 100644
 --- a/prpr-avc/build.rs
 +++ b/prpr-avc/build.rs
-@@ -1,10 +1,7 @@
- use std::path::Path;
- 
+@@ -1,10 +1,5 @@
+-use std::path::Path;
+-
  fn main() {
 -    let libs_dir = std::env::var("PRPR_AVC_LIBS").unwrap_or_else(|_| format!("{}/static-lib", std::env::var("CARGO_MANIFEST_DIR").unwrap()));
 -    let libs_path = Path::new(&libs_dir).join(std::env::var("TARGET").unwrap());
@@ -27,14 +25,13 @@ index 961b032..eb2c684 100644
 -    println!("cargo:rustc-link-lib=z");
 -    println!("cargo:rerun-if-changed={libs_path}");
 +    for lib in ["libavformat", "libavcodec", "libavutil", "libswscale", "libswresample"] {
-+        let _ = pkg_config::Config::new().statik(false).probe(lib);
++        pkg_config::Config::new().statik(false).probe(lib).unwrap();
 +    }
  }
 diff --git a/prpr-avc/src/ffi.rs b/prpr-avc/src/ffi.rs
-index c1060be..5dfcb6c 100644
 --- a/prpr-avc/src/ffi.rs
 +++ b/prpr-avc/src/ffi.rs
-@@ -10,7 +10,6 @@ pub const AV_ROUND_UP: AVRounding = 0;
+@@ -17,7 +17,6 @@
  
  pub const AVSEEK_FLAG_BACKWARD: i32 = 1;
  
@@ -42,7 +39,7 @@ index c1060be..5dfcb6c 100644
  extern "C" {
      pub fn avformat_alloc_context() -> *mut AVFormatContext;
      pub fn avformat_free_context(s: *mut AVFormatContext);
-@@ -30,7 +29,6 @@ extern "C" {
+@@ -37,7 +36,6 @@
      ) -> ::std::os::raw::c_int;
  }
  
@@ -50,7 +47,7 @@ index c1060be..5dfcb6c 100644
  extern "C" {
      pub fn av_strerror(errnum: ::std::os::raw::c_int, errbuf: *mut ::std::os::raw::c_char, errbuf_size: usize) -> ::std::os::raw::c_int;
      pub fn av_frame_alloc() -> *mut AVFrame;
-@@ -39,7 +37,6 @@ extern "C" {
+@@ -46,7 +44,6 @@
      pub fn av_rescale_rnd(a: i64, b: i64, c: i64, r: AVRounding) -> i64;
  }
  
@@ -58,7 +55,7 @@ index c1060be..5dfcb6c 100644
  extern "C" {
      pub fn avcodec_find_decoder(id: AVCodecID) -> *mut AVCodec;
      pub fn avcodec_alloc_context3(codec: *const AVCodec) -> *mut AVCodecContext;
-@@ -54,7 +51,6 @@ extern "C" {
+@@ -61,7 +58,6 @@
      pub fn avcodec_flush_buffers(avctx: *mut AVCodecContext);
  }
  
@@ -66,57 +63,11 @@ index c1060be..5dfcb6c 100644
  extern "C" {
      pub fn sws_getContext(
          srcW: ::std::os::raw::c_int,
-@@ -79,10 +75,9 @@ extern "C" {
+@@ -86,7 +82,6 @@
      ) -> ::std::os::raw::c_int;
  }
  
 -#[link(name = "swresample", kind = "static")]
  extern "C" {
--    pub fn swr_alloc_set_opts(
--        s: *mut SwrContext,
-+    pub fn swr_alloc_set_opts2(
-+        ps: *mut *mut SwrContext,
-         out_ch_layout: i64,
-         out_sample_fmt: AVSampleFormat,
-         out_sample_rate: ::std::os::raw::c_int,
-@@ -91,7 +86,7 @@ extern "C" {
-         in_sample_rate: ::std::os::raw::c_int,
-         log_offset: ::std::os::raw::c_int,
-         log_ctx: *mut ::std::os::raw::c_void,
--    ) -> *mut SwrContext;
-+    ) -> ::std::os::raw::c_int;
-     pub fn swr_init(s: *mut SwrContext) -> ::std::os::raw::c_int;
-     pub fn swr_get_delay(s: *const SwrContext, base: ::std::os::raw::c_int) -> i64;
-     pub fn swr_convert(
-diff --git a/prpr-avc/src/swr.rs b/prpr-avc/src/swr.rs
-index f2a18f8..9128ef6 100644
---- a/prpr-avc/src/swr.rs
-+++ b/prpr-avc/src/swr.rs
-@@ -5,8 +5,9 @@ pub struct SwrContext(OwnedPtr<ffi::SwrContext>);
- impl SwrContext {
-     pub fn new(in_format: &AudioStreamFormat, out_format: &AudioStreamFormat) -> Result<Self> {
-         unsafe {
--            OwnedPtr::new(ffi::swr_alloc_set_opts(
--                null_mut(),
-+            let mut raw: *mut ffi::SwrContext = null_mut();
-+            let ret = ffi::swr_alloc_set_opts2(
-+                &mut raw,
-                 out_format.channel_layout as _,
-                 out_format.sample_fmt,
-                 out_format.sample_rate,
-@@ -15,9 +16,12 @@ impl SwrContext {
-                 in_format.sample_rate,
-                 0,
-                 null_mut(),
--            ))
--            .map(Self)
--            .ok_or(Error::AllocationFailed)
-+            );
-+            if ret < 0 || raw.is_null() {
-+                Err(Error::AllocationFailed)
-+            } else {
-+                OwnedPtr::new(raw).map(|ctx| Self(ctx)).ok_or(Error::AllocationFailed)
-+            }
-         }
-     }
- 
+     pub fn swr_alloc_set_opts2(
+         ps: *mut *mut SwrContext,
diff --git a/pkgs/by-name/ph/phira-unwrapped/package.nix b/pkgs/by-name/ph/phira-unwrapped/package.nix
index 53ccd77e6905..f1087416b8f8 100644
--- a/pkgs/by-name/ph/phira-unwrapped/package.nix
+++ b/pkgs/by-name/ph/phira-unwrapped/package.nix
@@ -7,14 +7,14 @@
   rustPlatform,
   pkg-config,
   perl,
-  ffmpeg,
+  ffmpeg_8,
   alsa-lib,
   gtk3,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "phira-unwrapped";
-  version = "0.8.0";
+  version = "0.8.2";
 
   __structuredAttrs = true;
 
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "TeamFlos";
     repo = "phira";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/ziX3rkHs38BKNQU8Q9NJC51ArJbs/HBSKN7BIozCBY=";
+    hash = "sha256-SjqWdMv2BF7+5IURex45yWpHH5iPnXhyZoLf1eCcI6E=";
   };
 
   nativeBuildInputs = [
@@ -35,7 +35,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    ffmpeg
+    # The handwritten FFI bindings in prpr-avc target FFmpeg 8.
+    ffmpeg_8
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib # for crate alsa-sys
@@ -53,7 +54,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./assets.patch
   ];
 
-  cargoHash = "sha256-R4JljAElhxT88Ar1cvBlv0qSquyrvia7Rbygr9NSxwY=";
+  cargoHash = "sha256-Mfrwxz/j1ksJMBnOXEheV85GevMwbI1oDj8xhEMuaEQ=";
 
   # The developer put assets necessary for this test in gitignore, so it cannot run.
   checkFlags = [ "--skip=test_parse_chart" ];
diff --git a/pkgs/by-name/ph/phira/package.nix b/pkgs/by-name/ph/phira/package.nix
index ccbe8e8244fd..c145af754179 100644
--- a/pkgs/by-name/ph/phira/package.nix
+++ b/pkgs/by-name/ph/phira/package.nix
@@ -12,7 +12,7 @@
   # A derivation or a path that contains a dir `assets`.
   overrideAssets ? fetchzip {
     url = "https://github.com/TeamFlos/phira/releases/download/v${phira-unwrapped.version}/Phira-windows-x86_64-v${phira-unwrapped.version}.zip";
-    hash = "sha256-1/FBg1i8O83yusEAFlXiYWyabv04n1qkXwLgWaw8sTc=";
+    hash = "sha256-HmpHLiaCFfM+qdlduwst46FsgFRykRRJmw7iOmTnHJU=";
     stripRoot = false;
     meta.license = lib.licenses.unfree;
   },
