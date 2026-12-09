From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovide: 0.17.3 -> 0.17.7
Date: Wed, 09 Dec 2026 06:36:36 +0000
Message-ID: <599708.patch.3ace44fb762c@nixpkgs.nixlore.dev>
In-Reply-To: <599708@nixpkgs.nixlore.dev>
References: <599708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599708/commits/3ace44fb762c8f029656edcb47f74e176db20a5c
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix: https://nixpkgs-update-logs.nixos.org/neovide/2026-12-04.log

Changelog: https://github.com/neovide/neovide/releases/tag/0.17.7
Diff: https://github.com/neovide/neovide/compare/0.17.3...0.17.7

Assisted-by: Crush (gemini-4-neon)
---
 pkgs/by-name/ne/neovide/package.nix         | 13 ++++++----
 pkgs/by-name/ne/neovide/skia-externals.json | 28 ++++++++++-----------
 2 files changed, 22 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ne/neovide/package.nix b/pkgs/by-name/ne/neovide/package.nix
index d977617f89c9..f5d579299b27 100644
--- a/pkgs/by-name/ne/neovide/package.nix
+++ b/pkgs/by-name/ne/neovide/package.nix
@@ -30,16 +30,16 @@
 
 rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } (finalAttrs: {
   pname = "neovide";
-  version = "0.17.3";
+  version = "0.17.7";
 
   src = fetchFromGitHub {
     owner = "neovide";
     repo = "neovide";
     tag = finalAttrs.version;
-    hash = "sha256-F2Z3NsbEaDyfIH27XsI62AgYKsySJUgcx4wtSP0RCKw=";
+    hash = "sha256-FUVwCja8XZlkt9YrDsWzWv48dIJFfYyk6YxlCoBvS8s=";
   };
 
-  cargoHash = "sha256-AplCrgM4iVZr/7rsy425weroxywgptl5nIFr6zS39vk=";
+  cargoHash = "sha256-SJ7CFUMZSpXj1j1wjwQDI6Qrzr6Yw5eMIZkvasZibu4=";
 
   env = {
     SKIA_SOURCE_DIR =
@@ -48,8 +48,8 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } (finalAttrs: {
           owner = "rust-skia";
           repo = "skia";
           # see rust-skia:skia-bindings/Cargo.toml#package.metadata skia
-          tag = "m156.5";
-          hash = "sha256-ahqSduR4sCkcEmoo++PpxfcH0SZH4o6k/n8ZZmB1aA0=";
+          tag = "m158.4";
+          hash = "sha256-kVjgrO1FbJScLVgNIvKsSWVq5PAPjTaIf039lofE/7U=";
         };
         # The externals for skia are taken from skia/DEPS
         externals = linkFarm "skia-externals" (
@@ -127,6 +127,9 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } (finalAttrs: {
       install -m444 -Dt $out/share/applications assets/neovide.desktop
     '';
 
+  # bridge::session tests bind a local TCP listener on 127.0.0.1:0
+  __darwinAllowLocalNetworking = true;
+
   disallowedReferences = [ finalAttrs.env.SKIA_SOURCE_DIR ];
 
   meta = {
diff --git a/pkgs/by-name/ne/neovide/skia-externals.json b/pkgs/by-name/ne/neovide/skia-externals.json
index 3acbf3f5865d..fc829c9e6efb 100644
--- a/pkgs/by-name/ne/neovide/skia-externals.json
+++ b/pkgs/by-name/ne/neovide/skia-externals.json
@@ -13,26 +13,26 @@
   },
   "expat": {
     "url": "https://chromium.googlesource.com/external/github.com/libexpat/libexpat.git",
-    "rev": "a76b1174c1ea52abb639a4c69d52b630a8a106a2",
-    "sha256": "1k79irbhqxw5d1rr4rsxkl5hz3c3cryphvqrb61kakjsa4fpa52i",
+    "rev": "a70841d9ffa64ddde29ab824ed6305035ebe4c47",
+    "sha256": "09q07hikalp695jmi8gfd4mvyy0zcmxypvmy7047xvs8qzdzwz7n",
     "fetchSubmodules": false
   },
   "freetype": {
     "url": "https://chromium.googlesource.com/chromium/src/third_party/freetype2.git",
-    "rev": "891f904e2e7b4289f615598cd4b69832f87d2f3a",
-    "sha256": "133kh4slz06bd9wik51bi2g0xdazfv10fca9ad108i7lycvn9q8c",
+    "rev": "a5877f48fff8dd6cf8d53c505ce055499376aee2",
+    "sha256": "0y8pchj1faxzvwbcr81mq3gabwr67dhqf1jqn1w92k8pvdfbz6rq",
     "fetchSubmodules": false
   },
   "harfbuzz": {
     "url": "https://chromium.googlesource.com/external/github.com/harfbuzz/harfbuzz.git",
-    "rev": "f5efbbef3841bdcdc6427bde7c2971f62ac8c8f1",
-    "sha256": "0pg5macq3gywp1f13971rina0w7m6wc4hfxbzp1zcrv8cmph4i61",
+    "rev": "12ee77ee00514c442bcd28f9aa9d56b708c37382",
+    "sha256": "0d18lg9ckn63zj2vnnlahmajlwbrv5wd3ccr2pdski2w1988mxac",
     "fetchSubmodules": false
   },
   "icu": {
     "url": "https://chromium.googlesource.com/chromium/deps/icu.git",
-    "rev": "2a51536dfb3b448bdf3dae70c782ea2879c90904",
-    "sha256": "09agrwwqkd3k9drqfa6nidmjs2sn3i7b9hchim45gra6rakgkhcc",
+    "rev": "c670d124c9b6aa92c0b492cf543808300e0e6103",
+    "sha256": "059zn1i4isfj4jid42k56cj6rh2yv84l0949r772k2zific3n8ip",
     "fetchSubmodules": false
   },
   "libjpeg-turbo": {
@@ -49,8 +49,8 @@
   },
   "libwebp": {
     "url": "https://chromium.googlesource.com/webm/libwebp.git",
-    "rev": "b43b2caa710c0c997c066cb32c7fea1391fad70a",
-    "sha256": "0d3333zckffm6grd78vyz4v8nddrk76xs0ka1x4w3ivbi77h3ai9",
+    "rev": "68dd1c3040d500f56fe7ffb754b1813fb64b5887",
+    "sha256": "15q8zly7d9nllf5k36sq4jsl2javia6s47pv7hv7a8kh5jx7hmfv",
     "fetchSubmodules": false
   },
   "vulkanmemoryallocator": {
@@ -67,14 +67,14 @@
   },
   "wuffs": {
     "url": "https://skia.googlesource.com/external/github.com/google/wuffs-mirror-release-c.git",
-    "rev": "7411f488fe2e2c205c3d3b3d28638b7356522930",
-    "sha256": "14w3wa1r7h4gsd9rhaina6p7hj292590fdd7g798j9fd4rl81jq0",
+    "rev": "3bbda65fd6e7266f6cd80bc48f0c7ebce4e8f24b",
+    "sha256": "1vw6x5qa1i3db1wwkks7r2mvxkql45dglki236l0qj30amzwkjvy",
     "fetchSubmodules": false
   },
   "zlib": {
     "url": "https://chromium.googlesource.com/chromium/src/third_party/zlib",
-    "rev": "456ae730017b9b4bd3371927abc82627fd51feef",
-    "sha256": "0rgx8v96axy3aqap8jmcsyypa1n4nzifr9b26q9mpsnds1iwskib",
+    "rev": "9f9f52c60a14e8e772fb561029ae0a121fef7609",
+    "sha256": "13ds9vypglz4izw4zjwgg7rhlf0pbr3avzcvmizg53357yxivghv",
     "fetchSubmodules": false
   }
 }
\ No newline at end of file
