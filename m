From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopher64: 1.1.20 -> 1.1.34
Date: Sun, 02 Aug 2026 01:59:37 +0000
Message-ID: <548293.patch.764c28542a73@nixpkgs.nixlore.dev>
In-Reply-To: <548293@nixpkgs.nixlore.dev>
References: <548293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548293/commits/764c28542a73803550eed0527285aca2f2d9c0d3
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopher64/no-homebrew.patch    |  8 --
 pkgs/by-name/go/gopher64/package.nix          | 99 +++----------------
 pkgs/by-name/go/gopher64/skia-externals.json  | 42 --------
 .../go/gopher64/use-sdl3-via-pkg-config.patch | 73 ++------------
 .../go/gopher64/volk-linking-order.patch      | 12 ---
 5 files changed, 24 insertions(+), 210 deletions(-)
 delete mode 100644 pkgs/by-name/go/gopher64/no-homebrew.patch
 delete mode 100644 pkgs/by-name/go/gopher64/skia-externals.json
 delete mode 100644 pkgs/by-name/go/gopher64/volk-linking-order.patch

diff --git a/pkgs/by-name/go/gopher64/no-homebrew.patch b/pkgs/by-name/go/gopher64/no-homebrew.patch
deleted file mode 100644
index 3ef1857da481..000000000000
--- a/pkgs/by-name/go/gopher64/no-homebrew.patch
+++ /dev/null
@@ -1,8 +0,0 @@
---- a/Cargo.toml
-+++ b/Cargo.toml
-@@ -59,5 +59,4 @@
- identifier = "io.github.gopher64.gopher64"
- category = "public.app-category.games"
- icon = ["data/icon/gopher64_128x128.png","data/icon/gopher64_256x256.png","data/icon/gopher64_512x512.png"]
--osx_frameworks = ["/opt/homebrew/opt/molten-vk/lib/libMoltenVK.dylib","/opt/homebrew/opt/freetype/lib/libfreetype.6.dylib","/opt/homebrew/opt/libpng/lib/libpng16.16.dylib"]
- osx_minimum_system_version = "15.0"
diff --git a/pkgs/by-name/go/gopher64/package.nix b/pkgs/by-name/go/gopher64/package.nix
index abb9740accc7..65665380c736 100644
--- a/pkgs/by-name/go/gopher64/package.nix
+++ b/pkgs/by-name/go/gopher64/package.nix
@@ -1,37 +1,26 @@
 {
   lib,
-  clangStdenv,
-  linkFarm,
-  llvmPackages,
   fetchFromGitHub,
-  fetchgit,
-  runCommand,
   rustPlatform,
+  stdenv,
 
   # nativeBuildInputs
-  cargo-bundle,
-  cctools,
-  gn,
-  ninja,
   pkg-config,
-  python3,
 
   # buildInputs
   fontconfig,
-  moltenvk,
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
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gopher64";
-  version = "1.1.20";
+  version = "1.1.34";
 
   __structuredAttrs = true;
 
@@ -40,7 +29,7 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } (finalAttrs: {
     repo = "gopher64";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-gss0ZGTptk5O67SS+r3i3Caf9I7GQxP0RlHx7GfBihw=";
+    hash = "sha256-RbP+dBJezQanqsUoM3shyCFK1JUt5uOGEp+/H5IXL4c=";
   };
 
   cargoPatches = [
@@ -50,63 +39,25 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } (finalAttrs: {
 
     ./no-lto.patch
     ./no-git-describe.patch
-    ./volk-linking-order.patch
-    ./no-homebrew.patch
   ];
 
-  cargoHash = "sha256-rmt2b8lk/9ts8v33yguuSFcbFvUX00icg1onmhCbDTQ=";
-
-  # don't use lld on aarch64-linux
-  postPatch = ''
-    substituteInPlace .cargo/config.toml \
-      --replace-fail 'rustflags = ["-C", "link-arg=-fuse-ld=lld"]' ""
-  '';
+  cargoHash = "sha256-iAuWK0E9gy1cpxFeY0l7VCOHCRQwpE4/WL31Ma+6n78=";
 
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
-    ZSTD_SYS_USE_PKG_CONFIG = true;
-
-    LIBCLANG_PATH = "${lib.getLib llvmPackages.libclang}/lib";
+    OPENSSL_NO_VENDOR = 1;
+    ZSTD_SYS_USE_PKG_CONFIG = 1;
+
     GIT_DESCRIBE = finalAttrs.version;
   };
 
   nativeBuildInputs = [
     pkg-config
-    python3
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    cargo-bundle
-    cctools.libtool
+    rustPlatform.bindgenHook
   ];
 
   buildInputs = [
     fontconfig
+    openssl
     sdl3
     sdl3-ttf
     zstd
@@ -115,31 +66,11 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } (finalAttrs: {
   # no checks
   doCheck = false;
 
-  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    runHook preInstall
-
-    # cargo-bundle expects the binary in target/release
-    release_target="target/${stdenv.hostPlatform.rust.cargoShortTarget}/release"
-    mv $release_target/gopher64 target/release/gopher64
-
-    export CARGO_BUNDLE_SKIP_BUILD=true
-    app_path=$(cargo bundle --release | xargs)
-
-    mkdir -p $out/Applications $out/bin
-    mv $app_path $out/Applications/
-
-    ln -s $out/Applications/Gopher64.app/Contents/MacOS/gopher64 $out/bin/gopher64
-
-    runHook postInstall
-  '';
-
-  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    install_name_tool $out/Applications/Gopher64.app/Contents/MacOS/gopher64 \
-      -add_rpath "${lib.makeLibraryPath [ moltenvk ]}"
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf $out/bin/gopher64 --add-rpath ${lib.makeLibraryPath [ vulkan-loader ]}
   '';
 
-  # Error: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
-  doInstallCheck = !stdenv.hostPlatform.isDarwin;
+  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   meta = {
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
index 014c744fb4d9..6f61f2ad2764 100644
--- a/pkgs/by-name/go/gopher64/use-sdl3-via-pkg-config.patch
+++ b/pkgs/by-name/go/gopher64/use-sdl3-via-pkg-config.patch
@@ -1,6 +1,6 @@
 --- a/build.rs
 +++ b/build.rs
-@@ -63,14 +63,7 @@
+@@ -66,14 +66,7 @@
          .include("parallel-rdp/parallel-rdp-standalone/volk")
          .include("parallel-rdp/parallel-rdp-standalone/vulkan")
          .include("parallel-rdp/parallel-rdp-standalone/vulkan-headers/include")
@@ -16,71 +16,16 @@
  
      let mut retroachievements_build = cc::Build::new();
      retroachievements_build
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -4782,12 +4782,6 @@
- ]
- 
- [[package]]
--name = "rpkg-config"
--version = "0.1.2"
--source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "5a2d2f3481209a6b42eec2fbb49063fb4e8d35b57023401495d4fe0f85c817f0"
--
--[[package]]
- name = "rspolib"
- version = "0.1.2"
- source = "registry+https://github.com/rust-lang/crates.io-index"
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
-- "cc",
-- "cmake",
-- "rpkg-config",
-- "sdl3-src",
--]
--
--[[package]]
--name = "sdl3-ttf-src"
--version = "3.2.3"
--source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "f28923d2ce72ff317d8eb7cec97ddfb8f351c330d7bcbf8c76e91332122c93b3"
- 
- [[package]]
- name = "sdl3-ttf-sys"
-@@ -5031,10 +5007,7 @@
- source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "c30da3dcd7e062f19350b47a532f7629c42801b801687535fd31e8ba2adfd71d"
- dependencies = [
-- "cmake",
-- "rpkg-config",
-  "sdl3-sys",
-- "sdl3-ttf-src",
- ]
- 
- [[package]]
 --- a/Cargo.toml
 +++ b/Cargo.toml
-@@ -19,8 +19,8 @@
- slint = { version = "1.16", default-features = false, features = ["compat-1-2", "std", "unstable-winit-030", "backend-winit", "renderer-skia", "accessibility"], optional = true }
- open = "5.3"
- sha2 = "0.11"
+@@ -43,8 +43,8 @@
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
