From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/56] fluxer-server: make hashes overrideable
Date: Wed, 14 Oct 2026 17:10:52 +0000
Message-ID: <574069.patch.d9c47f6c858c@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/d9c47f6c858cc1167ea130dcc94109db688d7495
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/admin.nix       |  9 ++---
 pkgs/servers/web-apps/fluxer/api.nix         |  8 ++--
 pkgs/servers/web-apps/fluxer/app-proxy.nix   | 15 ++++---
 pkgs/servers/web-apps/fluxer/default.nix     | 39 +++++++++++++------
 pkgs/servers/web-apps/fluxer/gateway.nix     | 17 ++++----
 pkgs/servers/web-apps/fluxer/gifs.nix        | 10 ++---
 pkgs/servers/web-apps/fluxer/media-proxy.nix | 41 ++++++++++++++++----
 pkgs/servers/web-apps/fluxer/messages.nix    | 10 ++---
 pkgs/servers/web-apps/fluxer/push.nix        | 10 ++---
 pkgs/servers/web-apps/fluxer/snowflakes.nix  | 10 ++---
 pkgs/servers/web-apps/fluxer/static.nix      |  9 ++---
 pkgs/servers/web-apps/fluxer/unfurl.nix      | 10 ++---
 pkgs/servers/web-apps/fluxer/users.nix       | 10 ++---
 pkgs/servers/web-apps/fluxer/versioning.json | 13 -------
 14 files changed, 118 insertions(+), 93 deletions(-)
 delete mode 100644 pkgs/servers/web-apps/fluxer/versioning.json

diff --git a/pkgs/servers/web-apps/fluxer/admin.nix b/pkgs/servers/web-apps/fluxer/admin.nix
index 3c05ca86e096..9dd22d1739ae 100644
--- a/pkgs/servers/web-apps/fluxer/admin.nix
+++ b/pkgs/servers/web-apps/fluxer/admin.nix
@@ -4,18 +4,17 @@
   tailwindcss_4,
   cacert,
   lib,
+  fluxerHashes,
 }:
-let
-  versioning = lib.importJSON ./versioning.json;
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fluxer-admin";
-  inherit (versioning) version cargoHash;
+  inherit (fluxerHashes) version;
+  cargoHash = fluxerHashes.cargo.hash;
 
   src = fetchFromGitHub {
     owner = "fluxerapp";
     repo = "fluxer";
-    inherit (versioning) rev hash;
+    inherit (fluxerHashes) rev hash;
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/servers/web-apps/fluxer/api.nix b/pkgs/servers/web-apps/fluxer/api.nix
index 5a6447d15c31..ce28367e9792 100644
--- a/pkgs/servers/web-apps/fluxer/api.nix
+++ b/pkgs/servers/web-apps/fluxer/api.nix
@@ -9,20 +9,20 @@
   fetchFromGitHub,
   fetchPnpmDeps,
   lib,
+  fluxerHashes,
 }:
 let
   nodejs = nodejs_26;
   pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_26; };
-  versioning = lib.importJSON ./versioning.json;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fluxer-api";
-  inherit (versioning) version;
+  inherit (fluxerHashes) version;
 
   src = fetchFromGitHub {
     owner = "fluxerapp";
     repo = "fluxer";
-    inherit (versioning) rev hash;
+    inherit (fluxerHashes) rev hash;
   };
 
   env.npm_config_nodedir = nodejs;
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = versioning.apiPnpmHash;
+    hash = fluxerHashes.pnpm.api;
   };
 
   buildPhase = ''
diff --git a/pkgs/servers/web-apps/fluxer/app-proxy.nix b/pkgs/servers/web-apps/fluxer/app-proxy.nix
index 7442afb95905..0ce758b5637f 100644
--- a/pkgs/servers/web-apps/fluxer/app-proxy.nix
+++ b/pkgs/servers/web-apps/fluxer/app-proxy.nix
@@ -18,6 +18,7 @@
   rustPlatform,
   runCommand,
   lib,
+  fluxerHashes,
 }:
 let
   nodejs = nodejs_26;
@@ -48,17 +49,15 @@ let
 
       ${lib.join "\n" (lib.map copyVendorDeps extra-dep-list)}
     '';
-
-  versioning = lib.importJSON ./versioning.json;
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fluxer-app-proxy";
-  inherit (versioning) version;
+  inherit (fluxerHashes) version;
 
   src = fetchFromGitHub {
     owner = "fluxerapp";
     repo = "fluxer";
-    inherit (versioning) rev hash;
+    inherit (fluxerHashes) rev hash;
   };
 
   env.npm_config_nodedir = nodejs;
@@ -85,17 +84,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoRootDep = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = versioning.cargoHash;
+    hash = fluxerHashes.cargo.hash;
   };
   cargoExtraDeps = [
     (rustPlatform.fetchCargoVendor {
       inherit (finalAttrs) src;
-      hash = versioning.libfluxcoreHash;
+      hash = fluxerHashes.cargo.lib.fluxcore;
       sourceRoot = "${finalAttrs.src.name}/fluxer_app/rust/libfluxcore";
     })
     (rustPlatform.fetchCargoVendor {
       inherit (finalAttrs) src;
-      hash = versioning.libfluxwebpHash;
+      hash = fluxerHashes.cargo.lib.fluxwebp;
       sourceRoot = "${finalAttrs.src.name}/fluxer_app/rust/libfluxwebp";
     })
   ];
@@ -114,7 +113,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = versioning.appproxyPnpmHash;
+    hash = fluxerHashes.pnpm.appProxy;
   };
 
   postPatch = ''
diff --git a/pkgs/servers/web-apps/fluxer/default.nix b/pkgs/servers/web-apps/fluxer/default.nix
index 62c3ddf6b334..f1f66247d8a5 100644
--- a/pkgs/servers/web-apps/fluxer/default.nix
+++ b/pkgs/servers/web-apps/fluxer/default.nix
@@ -1,15 +1,30 @@
 { callPackage, ... }:
+let
+  fluxerHashes = {
+    rev = "83bb9d89c8f24f1975ee3a3e4c8c9ddb38d53929";
+    version = "2026.1010.xxx";
+    hash = "sha256-Vw988gKlwT/c83A5B4T2pgCso4Peq9zOrUmeQTND3F0=";
+    cargo.hash = "sha256-LBbkzQ3FBR0WBgDT8+DZWgX+7hyFQf0FgnlzSWY8ifc=";
+    cargo.lib.fluxcore = "sha256-n9hA0WaUyYpXV9ply8QwUgq4NvmBERIebrfzz2lCd/A=";
+    cargo.lib.fluxwebp = "sha256-zz5JD3jiNCx8FOReZmCm4O2F20s7UbMsfZIM2sIcSS0=";
+    cargo.lib.guildMemberListNif = "sha256-lECOMdkbdWAeL829MrWPWGQI44P+4VMnLIp9Jd+xJJo=";
+    cargo.lib.pushMarkdownPlaintext = "sha256-9HDcMd1qfIOJPIw6D9bLR4rSfbz8Zv/wz9zQe3PoZjM=";
+    pnpm.appProxy = "sha256-/CrJW3DyRkMm3HVSw8wBD/SnK9odbNg6p1mlhKF7KjE=";
+    pnpm.api = "sha256-vrBibeznQIJyMA/56p/5IM3pdnURR6XOjhCRvxZcDng=";
+    rebar = "sha256-rGSvSCUjH+BedJga2Kq2B7diDT5M68l2xmp9hbDD5xI=";
+  };
+in
 {
-  admin = callPackage ./admin.nix { };
-  api = callPackage ./api.nix { };
-  app-proxy = callPackage ./app-proxy.nix { };
-  gateway = callPackage ./gateway.nix { };
-  gifs = callPackage ./gifs.nix { };
-  media-proxy = callPackage ./media-proxy.nix { };
-  messages = callPackage ./messages.nix { };
-  push = callPackage ./push.nix { };
-  snowflakes = callPackage ./snowflakes.nix { };
-  static = callPackage ./static.nix { };
-  unfurl = callPackage ./unfurl.nix { };
-  users = callPackage ./users.nix { };
+  admin = callPackage ./admin.nix { inherit fluxerHashes; };
+  api = callPackage ./api.nix { inherit fluxerHashes; };
+  app-proxy = callPackage ./app-proxy.nix { inherit fluxerHashes; };
+  gateway = callPackage ./gateway.nix { inherit fluxerHashes; };
+  gifs = callPackage ./gifs.nix { inherit fluxerHashes; };
+  media-proxy = callPackage ./media-proxy.nix { inherit fluxerHashes; };
+  messages = callPackage ./messages.nix { inherit fluxerHashes; };
+  push = callPackage ./push.nix { inherit fluxerHashes; };
+  snowflakes = callPackage ./snowflakes.nix { inherit fluxerHashes; };
+  static = callPackage ./static.nix { inherit fluxerHashes; };
+  unfurl = callPackage ./unfurl.nix { inherit fluxerHashes; };
+  users = callPackage ./users.nix { inherit fluxerHashes; };
 }
diff --git a/pkgs/servers/web-apps/fluxer/gateway.nix b/pkgs/servers/web-apps/fluxer/gateway.nix
index 5d487ef26ada..ee44314f5ef8 100644
--- a/pkgs/servers/web-apps/fluxer/gateway.nix
+++ b/pkgs/servers/web-apps/fluxer/gateway.nix
@@ -13,19 +13,18 @@
   bash,
   zstd,
   lib,
+  fluxerHashes,
 }:
 let
   beamPackages = beamMinimal28Packages;
   zstdStatic = zstd.override { enableStatic = true; };
 
-  versioning = lib.importJSON ./versioning.json;
-
   pname = "fluxer-gateway";
 
   src = fetchFromGitHub {
     owner = "fluxerapp";
     repo = "fluxer";
-    inherit (versioning) rev hash;
+    inherit (fluxerHashes) rev hash;
   };
 
   copyVendorDeps =
@@ -43,24 +42,24 @@ let
 
   cargoRootDep = rustPlatform.fetchCargoVendor {
     inherit src;
-    hash = versioning.cargoHash;
+    hash = fluxerHashes.cargo.hash;
   };
   cargoExtraDeps = [
     (rustPlatform.fetchCargoVendor {
       inherit src;
-      hash = versioning.guildMemberListNifHash;
+      hash = fluxerHashes.cargo.lib.guildMemberListNif;
       sourceRoot = "${src.name}/fluxer_gateway/native/guild_member_list_oset_nif";
     })
     (rustPlatform.fetchCargoVendor {
       inherit src;
-      hash = versioning.pushMarkdownPlaintextHash;
+      hash = fluxerHashes.cargo.lib.pushMarkdownPlaintext;
       sourceRoot = "${src.name}/fluxer_gateway/native/push_markdown_plaintext_nif";
     })
   ];
 in
 beamPackages.rebar3Relx {
   inherit pname src;
-  inherit (versioning) version;
+  inherit (fluxerHashes) version;
 
   releaseType = "release";
   profile = "prod";
@@ -81,10 +80,10 @@ beamPackages.rebar3Relx {
 
   checkouts =
     (beamPackages.fetchRebar3Deps {
-      inherit (versioning) version;
+      inherit (fluxerHashes) version;
       name = pname;
       src = "${src}/fluxer_gateway";
-      sha256 = versioning.rebarHash;
+      sha256 = fluxerHashes.rebar;
     }).overrideAttrs
       (
         final: prev: {
diff --git a/pkgs/servers/web-apps/fluxer/gifs.nix b/pkgs/servers/web-apps/fluxer/gifs.nix
index d581a585abfe..4530cf378c7f 100644
--- a/pkgs/servers/web-apps/fluxer/gifs.nix
+++ b/pkgs/servers/web-apps/fluxer/gifs.nix
@@ -3,20 +3,20 @@
   fetchFromGitHub,
   rustPlatform,
   lib,
+  fluxerHashes,
 }:
-let
-  versioning = lib.importJSON ./versioning.json;
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fluxer-gifs";
-  inherit (versioning) version cargoHash;
+  inherit (fluxerHashes) version;
 
   src = fetchFromGitHub {
     owner = "fluxerapp";
     repo = "fluxer";
-    inherit (versioning) rev hash;
+    inherit (fluxerHashes) rev hash;
   };
 
+  cargoHash = fluxerHashes.cargo.hash;
+
   buildAndTestSubdir = "fluxer_gifs";
 
   nativeCheckInputs = [
diff --git a/pkgs/servers/web-apps/fluxer/media-proxy.nix b/pkgs/servers/web-apps/fluxer/media-proxy.nix
index 168a40d2eb23..1b4c92b4aa80 100644
--- a/pkgs/servers/web-apps/fluxer/media-proxy.nix
+++ b/pkgs/servers/web-apps/fluxer/media-proxy.nix
@@ -2,7 +2,11 @@
   pkg-config,
   vips,
   libheif,
-  ffmpeg,
+  nasm,
+  yasm,
+  jemalloc,
+  zlib,
+  ffmpeg-headless,
   lcms2,
   libwebp,
   libyuv,
@@ -13,24 +17,28 @@
   fetchFromGitHub,
   rustPlatform,
   lib,
+  fluxerHashes,
+  makeWrapper,
 }:
-let
-  versioning = lib.importJSON ./versioning.json;
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fluxer-media-proxy";
-  inherit (versioning) version cargoHash;
+  inherit (fluxerHashes) version;
 
   src = fetchFromGitHub {
     owner = "fluxerapp";
     repo = "fluxer";
-    inherit (versioning) rev hash;
+    inherit (fluxerHashes) rev hash;
   };
 
+  cargoHash = fluxerHashes.cargo.hash;
+
   buildAndTestSubdir = "fluxer_media_proxy";
 
   nativeBuildInputs = [
+    nasm
+    yasm
     pkg-config
+    makeWrapper
   ];
 
   nativeCheckInputs = [
@@ -38,17 +46,36 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    zlib
     vips
     libheif
-    ffmpeg
+    ffmpeg-headless
     lcms2
     libwebp
     libyuv
     libde265
     dav1d
     libaom
+    jemalloc
+  ];
+
+  # Seems like a mismatch with the upstream media libraries
+  checkFlags = [
+    "--skip=media_process::tests::animated_apng::apng_with_saturated_num_plays_clamps_per_format_instead_of_failing"
   ];
 
+  postInstall = ''
+    mv $out/bin/fluxer-media-proxy $out/bin/fluxer-media-proxy_unwrapped
+
+    makeWrapper \
+      $out/bin/fluxer-media-proxy_unwrapped \
+      $out/bin/fluxer-media-proxy \
+      --suffix LD_PRELOAD : ${jemalloc}/lib/libjemalloc.so \
+      --set-default MALLOC_CONF "background_thread:true,metadata_thp:auto,dirty_decay_ms:5000,muzzy_decay_ms:5000" \
+      --set-default VIPS_CONCURRENCY 1 \
+      --set-default VIPS_DISC_THRESHOLD 1g
+  '';
+
   meta = {
     description = "High-throughput media transcoding proxy for Fluxer, a free and open source instant messaging and VoIP chat app";
     license = lib.licenses.agpl3Plus;
diff --git a/pkgs/servers/web-apps/fluxer/messages.nix b/pkgs/servers/web-apps/fluxer/messages.nix
index 411337706c18..02422e90c7e7 100644
--- a/pkgs/servers/web-apps/fluxer/messages.nix
+++ b/pkgs/servers/web-apps/fluxer/messages.nix
@@ -3,20 +3,20 @@
   fetchFromGitHub,
   rustPlatform,
   lib,
+  fluxerHashes,
 }:
-let
-  versioning = lib.importJSON ./versioning.json;
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fluxer-messages";
-  inherit (versioning) version cargoHash;
+  inherit (fluxerHashes) version;
 
   src = fetchFromGitHub {
     owner = "fluxerapp";
     repo = "fluxer";
-    inherit (versioning) rev hash;
+    inherit (fluxerHashes) rev hash;
   };
 
+  cargoHash = fluxerHashes.cargo.hash;
+
   cargoBuildFlags = [
     "--features"
     "scylla"
diff --git a/pkgs/servers/web-apps/fluxer/push.nix b/pkgs/servers/web-apps/fluxer/push.nix
index 90bc03ab0775..5f38ddf1ed5a 100644
--- a/pkgs/servers/web-apps/fluxer/push.nix
+++ b/pkgs/servers/web-apps/fluxer/push.nix
@@ -3,20 +3,20 @@
   fetchFromGitHub,
   rustPlatform,
   lib,
+  fluxerHashes,
 }:
-let
-  versioning = lib.importJSON ./versioning.json;
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fluxer-push";
-  inherit (versioning) version cargoHash;
+  inherit (fluxerHashes) version;
 
   src = fetchFromGitHub {
     owner = "fluxerapp";
     repo = "fluxer";
-    inherit (versioning) rev hash;
+    inherit (fluxerHashes) rev hash;
   };
 
+  cargoHash = fluxerHashes.cargo.hash;
+
   buildAndTestSubdir = "fluxer_push";
 
   nativeCheckInputs = [
diff --git a/pkgs/servers/web-apps/fluxer/snowflakes.nix b/pkgs/servers/web-apps/fluxer/snowflakes.nix
index f1c490b77964..9801f6230094 100644
--- a/pkgs/servers/web-apps/fluxer/snowflakes.nix
+++ b/pkgs/servers/web-apps/fluxer/snowflakes.nix
@@ -3,20 +3,20 @@
   fetchFromGitHub,
   rustPlatform,
   lib,
+  fluxerHashes,
 }:
-let
-  versioning = lib.importJSON ./versioning.json;
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fluxer-snowflakes";
-  inherit (versioning) version cargoHash;
+  inherit (fluxerHashes) version;
 
   src = fetchFromGitHub {
     owner = "fluxerapp";
     repo = "fluxer";
-    inherit (versioning) rev hash;
+    inherit (fluxerHashes) rev hash;
   };
 
+  cargoHash = fluxerHashes.cargo.hash;
+
   buildAndTestSubdir = "fluxer_snowflakes";
 
   nativeCheckInputs = [
diff --git a/pkgs/servers/web-apps/fluxer/static.nix b/pkgs/servers/web-apps/fluxer/static.nix
index d3d072ac5263..ac8cbfcb7d84 100644
--- a/pkgs/servers/web-apps/fluxer/static.nix
+++ b/pkgs/servers/web-apps/fluxer/static.nix
@@ -2,18 +2,17 @@
   fetchFromGitHub,
   stdenv,
   lib,
+  fluxerHashes,
 }:
-let
-  versioning = lib.importJSON ./versioning.json;
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fluxer-static";
-  inherit (versioning) version cargoHash;
+
+  inherit (fluxerHashes) version;
 
   src = fetchFromGitHub {
     owner = "fluxerapp";
     repo = "fluxer";
-    inherit (versioning) rev hash;
+    inherit (fluxerHashes) rev hash;
   };
 
   installPhase = ''
diff --git a/pkgs/servers/web-apps/fluxer/unfurl.nix b/pkgs/servers/web-apps/fluxer/unfurl.nix
index c1c8ad2305e1..f9f48aef6741 100644
--- a/pkgs/servers/web-apps/fluxer/unfurl.nix
+++ b/pkgs/servers/web-apps/fluxer/unfurl.nix
@@ -3,20 +3,20 @@
   fetchFromGitHub,
   rustPlatform,
   lib,
+  fluxerHashes,
 }:
-let
-  versioning = lib.importJSON ./versioning.json;
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fluxer-unfurl";
-  inherit (versioning) version cargoHash;
+  inherit (fluxerHashes) version;
 
   src = fetchFromGitHub {
     owner = "fluxerapp";
     repo = "fluxer";
-    inherit (versioning) rev hash;
+    inherit (fluxerHashes) rev hash;
   };
 
+  cargoHash = fluxerHashes.cargo.hash;
+
   buildAndTestSubdir = "fluxer_unfurl";
 
   nativeCheckInputs = [
diff --git a/pkgs/servers/web-apps/fluxer/users.nix b/pkgs/servers/web-apps/fluxer/users.nix
index 7d6aab0e8bf3..9d205e08d5e2 100644
--- a/pkgs/servers/web-apps/fluxer/users.nix
+++ b/pkgs/servers/web-apps/fluxer/users.nix
@@ -3,20 +3,20 @@
   fetchFromGitHub,
   rustPlatform,
   lib,
+  fluxerHashes,
 }:
-let
-  versioning = lib.importJSON ./versioning.json;
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fluxer-users";
-  inherit (versioning) version cargoHash;
+  inherit (fluxerHashes) version;
 
   src = fetchFromGitHub {
     owner = "fluxerapp";
     repo = "fluxer";
-    inherit (versioning) rev hash;
+    inherit (fluxerHashes) rev hash;
   };
 
+  cargoHash = fluxerHashes.cargo.hash;
+
   cargoBuildFlags = [
     "--features"
     "scylla"
diff --git a/pkgs/servers/web-apps/fluxer/versioning.json b/pkgs/servers/web-apps/fluxer/versioning.json
deleted file mode 100644
index 4e9c9180218e..000000000000
--- a/pkgs/servers/web-apps/fluxer/versioning.json
+++ /dev/null
@@ -1,13 +0,0 @@
-{
-    "rev": "973aaced96098b77b8dd58c29405905bc999cd5a",
-    "version": "2026.1003.xxx",
-    "hash": "sha256-uDxYn5eWKExMWTNI/MYQNuvqMte01Q0CVFdo9N5JuaU=",
-    "cargoHash": "sha256-eGDObxKXGIDUG/7MC3QgOrHGuvThc5eOvTrJwvfAIak=",
-    "libfluxcoreHash": "sha256-Z9N2jQtXkLPqJP2Fbu6xsNGN25XAE58CbHRm/f0uEIQ=",
-    "libfluxwebpHash": "sha256-zz5JD3jiNCx8FOReZmCm4O2F20s7UbMsfZIM2sIcSS0=",
-    "guildMemberListNifHash": "sha256-lECOMdkbdWAeL829MrWPWGQI44P+4VMnLIp9Jd+xJJo=",
-    "pushMarkdownPlaintextHash": "sha256-9HDcMd1qfIOJPIw6D9bLR4rSfbz8Zv/wz9zQe3PoZjM=",
-    "appproxyPnpmHash": "sha256-vn4Mkzgh0b+xTbqQDwqGBe1RHQTHyA4YQXEUmUhD2/M=",
-    "apiPnpmHash": "sha256-AWmFV3j9+IqtHPihudl5EcSDvHddlDsy7fqQijBi3qk=",
-    "rebarHash": "sha256-rGSvSCUjH+BedJga2Kq2B7diDT5M68l2xmp9hbDD5xI="
-}
\ No newline at end of file
