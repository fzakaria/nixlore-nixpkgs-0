From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovide: 0.16.2 -> 0.17.1
Date: Wed, 04 Nov 2026 08:57:48 +0000
Message-ID: <583110.patch.1aeb44c24eae@nixpkgs.nixlore.dev>
In-Reply-To: <583110@nixpkgs.nixlore.dev>
References: <583110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583110/commits/1aeb44c24eae6728e11350de19965ede922e8621
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neovide/package.nix         | 10 +--
 pkgs/by-name/ne/neovide/skia-externals.json | 89 +++++++++++++++------
 2 files changed, 71 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/ne/neovide/package.nix b/pkgs/by-name/ne/neovide/package.nix
index 4cf2e11ab585..621ea5f0f13d 100644
--- a/pkgs/by-name/ne/neovide/package.nix
+++ b/pkgs/by-name/ne/neovide/package.nix
@@ -30,16 +30,16 @@
 
 rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } (finalAttrs: {
   pname = "neovide";
-  version = "0.16.2";
+  version = "0.17.1";
 
   src = fetchFromGitHub {
     owner = "neovide";
     repo = "neovide";
     tag = finalAttrs.version;
-    hash = "sha256-mzlyw9NIBb35QJ5L7+ZxgJ5IUoHznAUQOLA0SglJ3bw=";
+    hash = "sha256-ahqSduR4sCkcEmoo++PpxfcH0SZH4o6k/n8ZZmB1aA0=";
   };
 
-  cargoHash = "sha256-WVNmG+KJK93yLrL2/KPc2czAxwt5brKxRkrPB7Bv46M=";
+  cargoHash = "sha256-ahqSduR4sCkcEmoo++PpxfcH0SZH4o6k/n8ZZmB1aA0=";
 
   env = {
     SKIA_SOURCE_DIR =
@@ -48,8 +48,8 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } (finalAttrs: {
           owner = "rust-skia";
           repo = "skia";
           # see rust-skia:skia-bindings/Cargo.toml#package.metadata skia
-          tag = "m145-0.92.0";
-          hash = "sha256-9N780AwheKBJRcZC4l/uWFNq+oOyoNp4M6dJAVVAFeo=";
+          tag = "m156.5";
+          hash = "sha256-ahqSduR4sCkcEmoo++PpxfcH0SZH4o6k/n8ZZmB1aA0=";
         };
         # The externals for skia are taken from skia/DEPS
         externals = linkFarm "skia-externals" (
diff --git a/pkgs/by-name/ne/neovide/skia-externals.json b/pkgs/by-name/ne/neovide/skia-externals.json
index 226e3f103ed4..3acbf3f5865d 100644
--- a/pkgs/by-name/ne/neovide/skia-externals.json
+++ b/pkgs/by-name/ne/neovide/skia-externals.json
@@ -1,37 +1,80 @@
 {
+  "brotli": {
+    "url": "https://skia.googlesource.com/external/github.com/google/brotli.git",
+    "rev": "cfa184a997ac19454d5a3ae97f6d600aac2445a6",
+    "sha256": "045p66i6yl4hwg3rwn5f46ih564z02zzr03ngb2697fx0faa5dh0",
+    "fetchSubmodules": false
+  },
+  "d3d12allocator": {
+    "url": "https://skia.googlesource.com/external/github.com/GPUOpen-LibrariesAndSDKs/D3D12MemoryAllocator.git",
+    "rev": "169895d529dfce00390a20e69c2f516066fe7a3b",
+    "sha256": "1r7m8lf0nnzmpkciz5yd1b8l5g9rb75yqpvklh0y7lfvfbzx2dp4",
+    "fetchSubmodules": false
+  },
   "expat": {
     "url": "https://chromium.googlesource.com/external/github.com/libexpat/libexpat.git",
-    "rev": "8e49998f003d693213b538ef765814c7d21abada",
-    "sha256": "sha256-zP2kiB4nyLi0/I8OsRhxKG0qRGPe2ALLQ+HHfqlBJ6Y="
+    "rev": "a76b1174c1ea52abb639a4c69d52b630a8a106a2",
+    "sha256": "1k79irbhqxw5d1rr4rsxkl5hz3c3cryphvqrb61kakjsa4fpa52i",
+    "fetchSubmodules": false
   },
-  "libjpeg-turbo": {
-    "url": "https://chromium.googlesource.com/chromium/deps/libjpeg_turbo.git",
-    "rev": "e14cbfaa85529d47f9f55b0f104a579c1061f9ad",
-    "sha256": "sha256-Ig+tmprZDvlf/M72/DTar2pbxat9ZElgSqdXdoM0lPs="
+  "freetype": {
+    "url": "https://chromium.googlesource.com/chromium/src/third_party/freetype2.git",
+    "rev": "891f904e2e7b4289f615598cd4b69832f87d2f3a",
+    "sha256": "133kh4slz06bd9wik51bi2g0xdazfv10fca9ad108i7lycvn9q8c",
+    "fetchSubmodules": false
+  },
+  "harfbuzz": {
+    "url": "https://chromium.googlesource.com/external/github.com/harfbuzz/harfbuzz.git",
+    "rev": "f5efbbef3841bdcdc6427bde7c2971f62ac8c8f1",
+    "sha256": "0pg5macq3gywp1f13971rina0w7m6wc4hfxbzp1zcrv8cmph4i61",
+    "fetchSubmodules": false
   },
   "icu": {
     "url": "https://chromium.googlesource.com/chromium/deps/icu.git",
-    "rev": "364118a1d9da24bb5b770ac3d762ac144d6da5a4",
-    "sha256": "sha256-frsmwYMiFixEULsE91x5+p98DvkyC0s0fNupqjoRnvg="
+    "rev": "2a51536dfb3b448bdf3dae70c782ea2879c90904",
+    "sha256": "09agrwwqkd3k9drqfa6nidmjs2sn3i7b9hchim45gra6rakgkhcc",
+    "fetchSubmodules": false
   },
-  "zlib": {
-    "url": "https://chromium.googlesource.com/chromium/src/third_party/zlib",
-    "rev": "646b7f569718921d7d4b5b8e22572ff6c76f2596",
-    "sha256": "sha256-jNj6SuTZ5/a7crtYhxW3Q/TlfRMNMfYIVxDlr7bYdzQ="
+  "libjpeg-turbo": {
+    "url": "https://chromium.googlesource.com/chromium/deps/libjpeg_turbo.git",
+    "rev": "640f254ad0fa03f6b1f29f89b7dd9366f2f6e533",
+    "sha256": "151b7bpzm653a64z5yvnfgh8r3vx51hp05ni5x2r1zvp652zi2n2",
+    "fetchSubmodules": false
   },
-  "harfbuzz": {
-    "url": "https://chromium.googlesource.com/external/github.com/harfbuzz/harfbuzz.git",
-    "rev": "31695252eb6ed25096893aec7f848889dad874bc",
-    "sha256": "sha256-Csyz08JTNXfY2fo27x1Eg1CqO/tt8Rt9udr3KflojSg="
+  "libpng": {
+    "url": "https://skia.googlesource.com/third_party/libpng.git",
+    "rev": "3061454d980de7d53608f594194cfac722721d2a",
+    "sha256": "1hsa5rscdfc2r2k0syg7vwkr9a4ih91pwzrhy3j3j1niqwz769r5",
+    "fetchSubmodules": false
+  },
+  "libwebp": {
+    "url": "https://chromium.googlesource.com/webm/libwebp.git",
+    "rev": "b43b2caa710c0c997c066cb32c7fea1391fad70a",
+    "sha256": "0d3333zckffm6grd78vyz4v8nddrk76xs0ka1x4w3ivbi77h3ai9",
+    "fetchSubmodules": false
+  },
+  "vulkanmemoryallocator": {
+    "url": "https://chromium.googlesource.com/external/github.com/GPUOpen-LibrariesAndSDKs/VulkanMemoryAllocator",
+    "rev": "eb744ea7a2b17040121b4bbb4d6f9e8a77e3cae7",
+    "sha256": "1wyh7wym8dyr42wpxsxj04kh150hjmbm2afw2ydbj6xvi5r4j5ic",
+    "fetchSubmodules": false
+  },
+  "spirv-cross": {
+    "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/SPIRV-Cross",
+    "rev": "b8fcf307f1f347089e3c46eb4451d27f32ebc8d3",
+    "sha256": "021x72k68z4q7idqf5ljhdnq8hlkz4vawfpspa5fq4nz6pscr38z",
+    "fetchSubmodules": false
   },
   "wuffs": {
     "url": "https://skia.googlesource.com/external/github.com/google/wuffs-mirror-release-c.git",
-    "rev": "e3f919ccfe3ef542cfc983a82146070258fb57f8",
-    "sha256": "sha256-373d2F/STcgCHEq+PO+SCHrKVOo6uO1rqqwRN5eeBCw="
+    "rev": "7411f488fe2e2c205c3d3b3d28638b7356522930",
+    "sha256": "14w3wa1r7h4gsd9rhaina6p7hj292590fdd7g798j9fd4rl81jq0",
+    "fetchSubmodules": false
   },
-  "libpng": {
-    "url": "https://skia.googlesource.com/third_party/libpng.git",
-    "rev": "4e3f57d50f552841550a36eabbb3fbcecacb7750",
-    "sha256": "sha256-tNRrA9RUp6Mi7dbIB/70a/4tn/JxAsTUb9EI9nlXLjM="
+  "zlib": {
+    "url": "https://chromium.googlesource.com/chromium/src/third_party/zlib",
+    "rev": "456ae730017b9b4bd3371927abc82627fd51feef",
+    "sha256": "0rgx8v96axy3aqap8jmcsyypa1n4nzifr9b26q9mpsnds1iwskib",
+    "fetchSubmodules": false
   }
-}
+}
\ No newline at end of file
