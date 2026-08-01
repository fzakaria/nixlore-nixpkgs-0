From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gopher64: 1.1.20 -> 1.1.34
Date: Sat, 01 Aug 2026 21:38:46 +0000
Message-ID: <548230.patch.3c4bd86d486a@nixpkgs.nixlore.dev>
In-Reply-To: <548230@nixpkgs.nixlore.dev>
References: <548230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548230/commits/3c4bd86d486a4b27d4a6ecd4aabadf09eb8cb11c
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopher64/no-homebrew.patch    |  2 +-
 pkgs/by-name/go/gopher64/package.nix          | 74 +++++----------
 pkgs/by-name/go/gopher64/skia-externals.json  | 42 --------
 .../go/gopher64/use-sdl3-via-pkg-config.patch | 95 +++++++++++--------
 .../go/gopher64/volk-linking-order.patch      | 12 ---
 5 files changed, 81 insertions(+), 144 deletions(-)
 delete mode 100644 pkgs/by-name/go/gopher64/skia-externals.json
 delete mode 100644 pkgs/by-name/go/gopher64/volk-linking-order.patch

diff --git a/pkgs/by-name/go/gopher64/no-homebrew.patch b/pkgs/by-name/go/gopher64/no-homebrew.patch
index 3ef1857da481..79fa2e34031e 100644
--- a/pkgs/by-name/go/gopher64/no-homebrew.patch
+++ b/pkgs/by-name/go/gopher64/no-homebrew.patch
@@ -4,5 +4,5 @@
  identifier = "io.github.gopher64.gopher64"
  category = "public.app-category.games"
  icon = ["data/icon/gopher64_128x128.png","data/icon/gopher64_256x256.png","data/icon/gopher64_512x512.png"]
--osx_frameworks = ["/opt/homebrew/opt/molten-vk/lib/libMoltenVK.dylib","/opt/homebrew/opt/freetype/lib/libfreetype.6.dylib","/opt/homebrew/opt/libpng/lib/libpng16.16.dylib"]
+-osx_frameworks = ["/opt/homebrew/opt/molten-vk/lib/libMoltenVK.dylib"]
  osx_minimum_system_version = "15.0"
diff --git a/pkgs/by-name/go/gopher64/package.nix b/pkgs/by-name/go/gopher64/package.nix
index abb9740accc7..422648812df9 100644
--- a/pkgs/by-name/go/gopher64/package.nix
+++ b/pkgs/by-name/go/gopher64/package.nix
@@ -1,37 +1,30 @@
 {
   lib,
-  clangStdenv,
-  linkFarm,
-  llvmPackages,
+  stdenv,
   fetchFromGitHub,
-  fetchgit,
-  runCommand,
   rustPlatform,
 
   # nativeBuildInputs
   cargo-bundle,
   cctools,
-  gn,
-  ninja,
   pkg-config,
-  python3,
 
   # buildInputs
   fontconfig,
   moltenvk,
+  openssl,
   sdl3,
   sdl3-ttf,
+  vulkan-loader,
   zstd,
 
   # nativeInstallCheckInputs
   versionCheckHook,
 }:
-let
-  stdenv = clangStdenv;
-in
-rustPlatform.buildRustPackage.override { inherit stdenv; } (finalAttrs: {
+
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gopher64";
-  version = "1.1.20";
+  version = "1.1.34";
 
   __structuredAttrs = true;
 
@@ -40,21 +33,20 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } (finalAttrs: {
     repo = "gopher64";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-gss0ZGTptk5O67SS+r3i3Caf9I7GQxP0RlHx7GfBihw=";
+    hash = "sha256-RbP+dBJezQanqsUoM3shyCFK1JUt5uOGEp+/H5IXL4c=";
   };
 
   cargoPatches = [
-    # upstream rebuilds SDL3 from source
-    # this patch makes it use the SDL3 library provided by nixpkgs
+    # upstream builds SDL3 from source or uses a prebuilt binary
+    # this patch makes the package use the SDL3 dynamic library provided by nixpkgs
     ./use-sdl3-via-pkg-config.patch
 
     ./no-lto.patch
     ./no-git-describe.patch
-    ./volk-linking-order.patch
     ./no-homebrew.patch
   ];
 
-  cargoHash = "sha256-rmt2b8lk/9ts8v33yguuSFcbFvUX00icg1onmhCbDTQ=";
+  cargoHash = "sha256-KONuRVpV2D6ciiI+x8ijy9B0NiDtMhPkNI4XF3OdjxU=";
 
   # don't use lld on aarch64-linux
   postPatch = ''
@@ -63,42 +55,14 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } (finalAttrs: {
   '';
 
   env = {
-    # See pkgs/by-name/ne/neovide/package.nix
-    SKIA_SOURCE_DIR =
-      let
-        repo = fetchFromGitHub {
-          owner = "rust-skia";
-          repo = "skia";
-          # see rust-skia:skia-bindings/Cargo.toml#package.metadata skia
-          tag = "m142-0.89.1";
-          hash = "sha256-J7mBQ124/dODxX6MsuMW1NHizCMATAqdSzwxpP2afgk=";
-        };
-        # The externals for skia are taken from skia/DEPS
-        externals = linkFarm "skia-externals" (
-          lib.mapAttrsToList (name: value: {
-            inherit name;
-            path = fetchgit value;
-          }) (lib.importJSON ./skia-externals.json)
-        );
-      in
-      runCommand "source" { } ''
-        cp -R ${repo} $out
-        chmod -R +w $out
-        ln -s ${externals} $out/third_party/externals
-      '';
-
-    SKIA_GN_COMMAND = lib.getExe gn;
-    SKIA_NINJA_COMMAND = lib.getExe ninja;
-
+    OPENSSL_NO_VENDOR = "1";
     ZSTD_SYS_USE_PKG_CONFIG = true;
-
-    LIBCLANG_PATH = "${lib.getLib llvmPackages.libclang}/lib";
     GIT_DESCRIBE = finalAttrs.version;
   };
 
   nativeBuildInputs = [
     pkg-config
-    python3
+    rustPlatform.bindgenHook
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     cargo-bundle
@@ -107,6 +71,7 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } (finalAttrs: {
 
   buildInputs = [
     fontconfig
+    openssl
     sdl3
     sdl3-ttf
     zstd
@@ -133,10 +98,15 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } (finalAttrs: {
     runHook postInstall
   '';
 
-  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    install_name_tool $out/Applications/Gopher64.app/Contents/MacOS/gopher64 \
-      -add_rpath "${lib.makeLibraryPath [ moltenvk ]}"
-  '';
+  postFixup =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      patchelf "$out/bin/gopher64" \
+        --add-rpath "${lib.makeLibraryPath [ vulkan-loader ]}"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      install_name_tool $out/Applications/Gopher64.app/Contents/MacOS/gopher64 \
+        -add_rpath "${lib.makeLibraryPath [ moltenvk ]}"
+    '';
 
   # Error: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
   doInstallCheck = !stdenv.hostPlatform.isDarwin;
diff --git a/pkgs/by-name/go/gopher64/skia-externals.json b/pkgs/by-name/go/gopher64/skia-externals.json
deleted file mode 100644
index de4076526c25..000000000000
--- a/pkgs/by-name/go/gopher64/skia-externals.json
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  "expat": {
-    "url": "https://chromium.googlesource.com/external/github.com/libexpat/libexpat.git",
-    "rev": "8e49998f003d693213b538ef765814c7d21abada",
-    "hash": "sha256-zP2kiB4nyLi0/I8OsRhxKG0qRGPe2ALLQ+HHfqlBJ6Y="
-  },
-  "harfbuzz": {
-    "url": "https://chromium.googlesource.com/external/github.com/harfbuzz/harfbuzz.git",
-    "rev": "08b52ae2e44931eef163dbad71697f911fadc323",
-    "hash": "sha256-sP9FQLUEgTZFlvfYqSZnzZqBMxVotzD0FKKsu3/OdUw="
-  },
-  "icu": {
-    "url": "https://chromium.googlesource.com/chromium/deps/icu.git",
-    "rev": "364118a1d9da24bb5b770ac3d762ac144d6da5a4",
-    "hash": "sha256-frsmwYMiFixEULsE91x5+p98DvkyC0s0fNupqjoRnvg="
-  },
-  "libjpeg-turbo": {
-    "url": "https://chromium.googlesource.com/chromium/deps/libjpeg_turbo.git",
-    "rev": "e14cbfaa85529d47f9f55b0f104a579c1061f9ad",
-    "hash": "sha256-Ig+tmprZDvlf/M72/DTar2pbxat9ZElgSqdXdoM0lPs="
-  },
-  "libpng": {
-    "url": "https://skia.googlesource.com/third_party/libpng.git",
-    "rev": "ed217e3e601d8e462f7fd1e04bed43ac42212429",
-    "hash": "sha256-Mo1M8TuVaoSIb7Hy2u6zgjZ1DKgpmgNmGRP6dGg/aTs="
-  },
-  "vulkanmemoryallocator": {
-    "url": "https://chromium.googlesource.com/external/github.com/GPUOpen-LibrariesAndSDKs/VulkanMemoryAllocator",
-    "rev": "a6bfc237255a6bac1513f7c1ebde6d8aed6b5191",
-    "hash": "sha256-urUebQaPTgCECmm4Espri1HqYGy0ueAqTBu/VSiX/8I="
-  },
-  "wuffs": {
-    "url": "https://skia.googlesource.com/external/github.com/google/wuffs-mirror-release-c.git",
-    "rev": "e3f919ccfe3ef542cfc983a82146070258fb57f8",
-    "hash": "sha256-373d2F/STcgCHEq+PO+SCHrKVOo6uO1rqqwRN5eeBCw="
-  },
-  "zlib": {
-    "url": "https://chromium.googlesource.com/chromium/src/third_party/zlib",
-    "rev": "646b7f569718921d7d4b5b8e22572ff6c76f2596",
-    "hash": "sha256-jNj6SuTZ5/a7crtYhxW3Q/TlfRMNMfYIVxDlr7bYdzQ="
-  }
-}
diff --git a/pkgs/by-name/go/gopher64/use-sdl3-via-pkg-config.patch b/pkgs/by-name/go/gopher64/use-sdl3-via-pkg-config.patch
index 014c744fb4d9..d1afbe1b13aa 100644
--- a/pkgs/by-name/go/gopher64/use-sdl3-via-pkg-config.patch
+++ b/pkgs/by-name/go/gopher64/use-sdl3-via-pkg-config.patch
@@ -1,10 +1,11 @@
+diff --git a/build.rs b/build.rs
+index 90d8632..f90afba 100644
 --- a/build.rs
 +++ b/build.rs
-@@ -63,14 +63,7 @@
-         .include("parallel-rdp/parallel-rdp-standalone/volk")
+@@ -67,13 +67,7 @@ fn main() {
          .include("parallel-rdp/parallel-rdp-standalone/vulkan")
          .include("parallel-rdp/parallel-rdp-standalone/vulkan-headers/include")
--        .include("parallel-rdp/parallel-rdp-standalone/util")
+         .include("parallel-rdp/parallel-rdp-standalone/util")
 -        .include(
 -            std::path::PathBuf::from(std::env::var("DEP_SDL3_OUT_DIR").unwrap()).join("include"),
 -        )
@@ -12,75 +13,95 @@
 -            std::path::PathBuf::from(std::env::var("DEP_SDL3_TTF_OUT_DIR").unwrap())
 -                .join("include"),
 -        );
-+        .include("parallel-rdp/parallel-rdp-standalone/util");
++        ;
  
      let mut retroachievements_build = cc::Build::new();
      retroachievements_build
+diff --git a/Cargo.lock b/Cargo.lock
+index 6262078..c3dd550 100644
 --- a/Cargo.lock
 +++ b/Cargo.lock
-@@ -4782,12 +4782,6 @@
+@@ -1357,15 +1357,6 @@ dependencies = [
+  "hashbrown 0.16.1",
  ]
  
+-[[package]]
+-name = "cmake"
+-version = "0.1.58"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "c0f78a02292a74a88ac736019ab962ece0bc380e3f977bf72e376c5d78ff0678"
+-dependencies = [
+- "cc",
+-]
+-
  [[package]]
+ name = "cmov"
+ version = "0.5.4"
+@@ -6227,12 +6218,6 @@ dependencies = [
+  "memchr",
+ ]
+ 
+-[[package]]
 -name = "rpkg-config"
 -version = "0.1.2"
 -source = "registry+https://github.com/rust-lang/crates.io-index"
 -checksum = "5a2d2f3481209a6b42eec2fbb49063fb4e8d35b57023401495d4fe0f85c817f0"
 -
--[[package]]
+ [[package]]
  name = "rspolib"
  version = "0.1.2"
+@@ -6494,31 +6479,18 @@ version = "0.6.7+SDL-3.4.12"
  source = "registry+https://github.com/rust-lang/crates.io-index"
-@@ -5002,28 +4996,10 @@
- ]
- 
- [[package]]
--name = "sdl3-src"
--version = "3.4.8"
--source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "997bff4c8d3d9d1e846d7ad8caa33e6fe18a07ec9dc474e1efbbb20923d87bd9"
--
--[[package]]
- name = "sdl3-sys"
- version = "0.6.5+SDL-3.4.8"
- source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "51ca7a36c908d1d2b6c259d426a5000fbb70e764dcc430f6a373cc151f614f68"
--dependencies = [
+ checksum = "e89cde1ff23eb110e348da9b5be904381235163272a424938a2c99c86ea33041"
+ dependencies = [
 - "cc",
 - "cmake",
+  "pkg-config",
 - "rpkg-config",
 - "sdl3-src",
--]
--
+  "vcpkg",
+ ]
+ 
 -[[package]]
 -name = "sdl3-ttf-src"
--version = "3.2.3"
+-version = "3.2.2"
 -source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "f28923d2ce72ff317d8eb7cec97ddfb8f351c330d7bcbf8c76e91332122c93b3"
- 
+-checksum = "e8deaa09c46d6aa8e8a81a601eb4685b2a57f2ce8a4ea3c59e8b623b526d1125"
+-
  [[package]]
  name = "sdl3-ttf-sys"
-@@ -5031,10 +5007,7 @@
+ version = "0.6.1+SDL-ttf-3.2.2"
  source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "c30da3dcd7e062f19350b47a532f7629c42801b801687535fd31e8ba2adfd71d"
+ checksum = "8137096072109d6c834d4cb30b8a617ded4f150c7766757eddc834108bbcefd2"
  dependencies = [
 - "cmake",
+  "pkg-config",
 - "rpkg-config",
   "sdl3-sys",
 - "sdl3-ttf-src",
+  "vcpkg",
  ]
  
- [[package]]
+diff --git a/Cargo.toml b/Cargo.toml
+index 2c4a216..df12aba 100644
 --- a/Cargo.toml
 +++ b/Cargo.toml
-@@ -19,8 +19,8 @@
- slint = { version = "1.16", default-features = false, features = ["compat-1-2", "std", "unstable-winit-030", "backend-winit", "renderer-skia", "accessibility"], optional = true }
- open = "5.3"
- sha2 = "0.11"
+@@ -43,14 +43,14 @@ slint = { version = "1.16", default-features = false, features = ["compat-1-2",
+ rfd = {version = "0.17", optional = true }
+ dirs = "6.0"
+ open = { version = "5.3", optional = true }
 -sdl3-sys = { version = "0.6", features = ["build-from-source-static"] }
--sdl3-ttf-sys = { version = "0.6", features = ["build-from-source-static", "no-sdlttf-harfbuzz", "no-sdlttf-plutosvg"] }
+-sdl3-ttf-sys = { version = "0.6", features = ["build-static-vendored", "no-sdlttf-harfbuzz", "no-sdlttf-plutosvg"] }
 +sdl3-sys = { version = "0.6" }
 +sdl3-ttf-sys = { version = "0.6" }
- rfd = {version = "0.17", optional = true }
- tokio = {version = "1.46", features = ["rt-multi-thread", "macros", "fs", "process"] }
- spin_sleep = "1.3"
+ 
+ [target.'cfg(target_os = "android")'.dependencies]
+ slint = { version = "1.16", default-features = false, features = ["compat-1-2", "std", "backend-android-activity-06", "accessibility"], optional = true }
+ jni = "0.22"
+-sdl3-sys = { version = "0.6", features = ["build-from-source"] }
+-sdl3-ttf-sys = { version = "0.6", features = ["build-from-source", "no-sdlttf-harfbuzz", "no-sdlttf-plutosvg"] }
++sdl3-sys = { version = "0.6" }
++sdl3-ttf-sys = { version = "0.6" }
+ 
+ [build-dependencies]
+ winresource = "0.1"
diff --git a/pkgs/by-name/go/gopher64/volk-linking-order.patch b/pkgs/by-name/go/gopher64/volk-linking-order.patch
deleted file mode 100644
index ccd68546b647..000000000000
--- a/pkgs/by-name/go/gopher64/volk-linking-order.patch
+++ /dev/null
@@ -1,12 +0,0 @@
---- a/build.rs
-+++ b/build.rs
-@@ -155,8 +155,8 @@
-     simd_build.flag("-flto=thin");
-     retroachievements_build.flag("-flto=thin");
- 
--    volk_build.compile("volk");
-     rdp_build.compile("parallel-rdp");
-+    volk_build.compile("volk");
-     retroachievements_build.compile("retroachievements");
- 
-     let out_path = std::path::PathBuf::from(std::env::var("OUT_DIR").unwrap());
