From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gopher64: 1.1.20 -> 1.1.42, fix build on darwin
Date: Sun, 18 Oct 2026 16:03:48 +0000
Message-ID: <548230.c6252042424@nixpkgs.nixlore.dev>
In-Reply-To: <548230@nixpkgs.nixlore.dev>
References: <548230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548230#issuecomment-6252042424
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it, but there is a newer upstream release that fixes some of the patched issues, this worked for me on darwin using 1.1.42 (needs to test on linux):

Diff vs. local gopher64
```diff
diff --git a/pkgs/by-name/go/gopher64/no-homebrew.patch b/pkgs/by-name/go/gopher64/no-homebrew.patch
index 79fa2e34031e..6b482218cf07 100644
--- a/pkgs/by-name/go/gopher64/no-homebrew.patch
+++ b/pkgs/by-name/go/gopher64/no-homebrew.patch
@@ -1,8 +1,8 @@
 --- a/Cargo.toml
 +++ b/Cargo.toml
-@@ -59,5 +59,4 @@
- identifier = "io.github.gopher64.gopher64"
- category = "public.app-category.games"
+@@ -77,5 +77,4 @@ category = "public.app-category.games"
  icon = ["data/icon/gopher64_128x128.png","data/icon/gopher64_256x256.png","data/icon/gopher64_512x512.png"]
--osx_frameworks = ["/opt/homebrew/opt/molten-vk/lib/libMoltenVK.dylib"]
- osx_minimum_system_version = "15.0"
+ 
+ [package.metadata.bundle.osx]
+-frameworks = ["/opt/homebrew/opt/molten-vk/lib/libMoltenVK.dylib"]
+ minimum_system_version = "15.0"
diff --git a/pkgs/by-name/go/gopher64/no-lto.patch b/pkgs/by-name/go/gopher64/no-lto.patch
index bc26d6e7c7b7..506880e78644 100644
--- a/pkgs/by-name/go/gopher64/no-lto.patch
+++ b/pkgs/by-name/go/gopher64/no-lto.patch
@@ -1,7 +1,7 @@
 --- a/build.rs
 +++ b/build.rs
-@@ -150,11 +143,6 @@
-         println!("cargo:rustc-link-lib=dylib=freetype");
+@@ -147,11 +147,6 @@ fn main() {
+         println!("cargo:rustc-link-lib=static=clang_rt.osx");
      }
  
 -    volk_build.flag("-flto=thin");
diff --git a/pkgs/by-name/go/gopher64/package.nix b/pkgs/by-name/go/gopher64/package.nix
index 7966d2eab946..7e79532b2ef7 100644
--- a/pkgs/by-name/go/gopher64/package.nix
+++ b/pkgs/by-name/go/gopher64/package.nix
@@ -24,7 +24,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gopher64";
-  version = "1.1.36";
+  version = "1.1.42";
 
   __structuredAttrs = true;
 
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "gopher64";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-OgQrinAYwBt+35HYQFPbfeyEexlf3GoDyWULdxPltOU=";
+    hash = "sha256-kVX0lcdo9tuUr5rFyipeXh6Ru6RngUHgYz44CMWxses=";
   };
 
   cargoPatches = [
@@ -46,17 +46,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./no-homebrew.patch
   ];
 
-  cargoHash = "sha256-6vUuom2jdRi5BgBVap6/sDr1MrciUH43sy4PAXZj6XY=";
+  cargoHash = "sha256-JFTe2Tpiej3G56rRfyn62pAA7PK8C/fQEcgQwChz2mw=";
 
   postPatch = ''
     # don't use lld on aarch64-linux
     substituteInPlace .cargo/config.toml \
       --replace-fail 'rustflags = ["-C", "link-arg=-fuse-ld=lld"]' ""
-
-    # fix compat with cargo-bundle 0.12.0+
-    # can be removed after updating to gopher64 1.1.38+
-    substituteInPlace Cargo.toml \
-      --replace-fail 'osx_minimum_system_version' 'osx.minimum_system_version'
   '';
 
   env = {
diff --git a/pkgs/by-name/go/gopher64/use-sdl3-via-pkg-config.patch b/pkgs/by-name/go/gopher64/use-sdl3-via-pkg-config.patch
index d1afbe1b13aa..57431b8e9738 100644
--- a/pkgs/by-name/go/gopher64/use-sdl3-via-pkg-config.patch
+++ b/pkgs/by-name/go/gopher64/use-sdl3-via-pkg-config.patch
@@ -1,27 +1,8 @@
-diff --git a/build.rs b/build.rs
-index 90d8632..f90afba 100644
---- a/build.rs
-+++ b/build.rs
-@@ -67,13 +67,7 @@ fn main() {
-         .include("parallel-rdp/parallel-rdp-standalone/vulkan")
-         .include("parallel-rdp/parallel-rdp-standalone/vulkan-headers/include")
-         .include("parallel-rdp/parallel-rdp-standalone/util")
--        .include(
--            std::path::PathBuf::from(std::env::var("DEP_SDL3_OUT_DIR").unwrap()).join("include"),
--        )
--        .include(
--            std::path::PathBuf::from(std::env::var("DEP_SDL3_TTF_OUT_DIR").unwrap())
--                .join("include"),
--        );
-+        ;
- 
-     let mut retroachievements_build = cc::Build::new();
-     retroachievements_build
 diff --git a/Cargo.lock b/Cargo.lock
-index 6262078..c3dd550 100644
+index 5492b47..b35a2d2 100644
 --- a/Cargo.lock
 +++ b/Cargo.lock
-@@ -1357,15 +1357,6 @@ dependencies = [
+@@ -1267,15 +1267,6 @@ dependencies = [
   "hashbrown 0.16.1",
  ]
  
@@ -37,7 +18,7 @@ index 6262078..c3dd550 100644
  [[package]]
  name = "cmov"
  version = "0.5.4"
-@@ -6227,12 +6218,6 @@ dependencies = [
+@@ -5758,12 +5749,6 @@ dependencies = [
   "memchr",
  ]
  
@@ -50,9 +31,21 @@ index 6262078..c3dd550 100644
  [[package]]
  name = "rspolib"
  version = "0.1.2"
-@@ -6494,31 +6479,18 @@ version = "0.6.7+SDL-3.4.12"
+@@ -6034,43 +6019,24 @@ dependencies = [
+  "tiny-skia 0.11.4",
+ ]
+ 
+-[[package]]
+-name = "sdl3-src"
+-version = "3.4.18"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "400d0fb006a4485fde477cfc56a250c99d7bfb183fefd145c15fe7607db7fc49"
+-
+ [[package]]
+ name = "sdl3-sys"
+ version = "0.7.2+SDL-3.4.18"
  source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "e89cde1ff23eb110e348da9b5be904381235163272a424938a2c99c86ea33041"
+ checksum = "82b6a7f3cad40c5b318b3539bb4624389f4a03504cd5f4c65030787b962505ac"
  dependencies = [
 - "cc",
 - "cmake",
@@ -64,15 +57,15 @@ index 6262078..c3dd550 100644
  
 -[[package]]
 -name = "sdl3-ttf-src"
--version = "3.2.2"
+-version = "3.2.3"
 -source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "e8deaa09c46d6aa8e8a81a601eb4685b2a57f2ce8a4ea3c59e8b623b526d1125"
+-checksum = "f28923d2ce72ff317d8eb7cec97ddfb8f351c330d7bcbf8c76e91332122c93b3"
 -
  [[package]]
  name = "sdl3-ttf-sys"
- version = "0.6.1+SDL-ttf-3.2.2"
+ version = "0.7.1+SDL-ttf-3.2.2"
  source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "8137096072109d6c834d4cb30b8a617ded4f150c7766757eddc834108bbcefd2"
+ checksum = "d254e537d2d96b3e2d6e8a3dd4850a1361b8689c3d95c6c1dfdc02b091307eef"
  dependencies = [
 - "cmake",
   "pkg-config",
@@ -83,25 +76,44 @@ index 6262078..c3dd550 100644
  ]
  
 diff --git a/Cargo.toml b/Cargo.toml
-index 2c4a216..df12aba 100644
+index 55cac11..2ef57d3 100644
 --- a/Cargo.toml
 +++ b/Cargo.toml
-@@ -43,14 +43,14 @@ slint = { version = "1.16", default-features = false, features = ["compat-1-2",
+@@ -45,14 +45,14 @@ slint = { version = "1.16", default-features = false, features = ["compat-1-2",
  rfd = {version = "0.17", optional = true }
- dirs = "6.0"
+ dirs = "7.0"
  open = { version = "5.3", optional = true }
--sdl3-sys = { version = "0.6", features = ["build-from-source-static"] }
--sdl3-ttf-sys = { version = "0.6", features = ["build-static-vendored", "no-sdlttf-harfbuzz", "no-sdlttf-plutosvg"] }
-+sdl3-sys = { version = "0.6" }
-+sdl3-ttf-sys = { version = "0.6" }
+-sdl3-sys = { version = "0.7", features = ["build-from-source-static"] }
+-sdl3-ttf-sys = { version = "0.7", features = ["build-static-vendored", "no-sdlttf-harfbuzz", "no-sdlttf-plutosvg"] }
++sdl3-sys = { version = "0.7" }
++sdl3-ttf-sys = { version = "0.7" }
  
  [target.'cfg(target_os = "android")'.dependencies]
  slint = { version = "1.16", default-features = false, features = ["compat-1-2", "std", "backend-android-activity-06", "accessibility"], optional = true }
  jni = "0.22"
--sdl3-sys = { version = "0.6", features = ["build-from-source"] }
--sdl3-ttf-sys = { version = "0.6", features = ["build-from-source", "no-sdlttf-harfbuzz", "no-sdlttf-plutosvg"] }
-+sdl3-sys = { version = "0.6" }
-+sdl3-ttf-sys = { version = "0.6" }
+-sdl3-sys = { version = "0.7", features = ["build-from-source"] }
+-sdl3-ttf-sys = { version = "0.7", features = ["build-from-source", "no-sdlttf-harfbuzz", "no-sdlttf-plutosvg"] }
++sdl3-sys = { version = "0.7" }
++sdl3-ttf-sys = { version = "0.7" }
+ webpki-roots = "1.0"
  
  [build-dependencies]
- winresource = "0.1"
+diff --git a/build.rs b/build.rs
+index 103c6c9..696bf66 100644
+--- a/build.rs
++++ b/build.rs
+@@ -73,13 +73,7 @@ fn main() {
+         .include("parallel-rdp/parallel-rdp-standalone/vulkan")
+         .include("parallel-rdp/parallel-rdp-standalone/vulkan-headers/include")
+         .include("parallel-rdp/parallel-rdp-standalone/util")
+-        .include(
+-            std::path::PathBuf::from(std::env::var("DEP_SDL3_OUT_DIR").unwrap()).join("include"),
+-        )
+-        .include(
+-            std::path::PathBuf::from(std::env::var("DEP_SDL3_TTF_OUT_DIR").unwrap())
+-                .join("include"),
+-        );
++        ;
+ 
+     let mut retroachievements_build = cc::Build::new();
+     retroachievements_build
```
