From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] logseq-og: 1.0.0-unstable-2026-05-28 -> 1.0.0-unstable-2026-11-18
Date: Wed, 18 Nov 2026 17:12:49 +0000
Message-ID: <590003.patch.018de791b651@nixpkgs.nixlore.dev>
In-Reply-To: <590003@nixpkgs.nixlore.dev>
References: <590003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590003/commits/018de791b6516ceffc1ef06c0f75b6d79a76163b
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add 26.11 release notes for new logseq-og config directory.
---
 doc/release-notes/rl-2611.section.md       |  2 +
 pkgs/by-name/lo/logseq-og/bump-yauzl.patch | 61 ----------------------
 pkgs/by-name/lo/logseq-og/package.nix      | 20 +++----
 3 files changed, 9 insertions(+), 74 deletions(-)
 delete mode 100644 pkgs/by-name/lo/logseq-og/bump-yauzl.patch

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 1b408361c13f..1905253bf422 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -148,6 +148,8 @@
 
 - `hurl` has been updated to `8.x.x` which has some breaking changes. See [upstream changelog](https://github.com/Orange-OpenSource/hurl/releases/tag/8.0.0) for details.
 
+- `logseq` has been updated to version 1.0.0, which upstream renamed to `logseq-og`. Due to the rename, the config directory moved to `$HOME/.logseq-og`. Users will need to point `logseq-og` to their Markdown files again, or move `$HOME/.logseq` to the new config location.
+
 - `amtterm` has been updated to 1.8. `amtterm` and `amtider` now connect with TLS on port 16995 by default, and verify the certificate only when given `-C <cacert>`. Use `-P` to connect without TLS on port 16994 as before, for AMT that doesn't have TLS configured. AMT accepts only TLS from CSME 16.1 on. `amttool` no longer verifies certificates for HTTPS connections.
 
 - The existing `wasm32-wasi` target has become `wasm32-wasip1` and `pkgsCross.wasi32` has become `pkgsCross.wasm32-wasip1`, aligning with LLVM's nomenclature. Aliases are in place and old forms will continue to be parsed but there might be some breakage if you're relying on the exact form of these (e.g., in sysroot paths).
diff --git a/pkgs/by-name/lo/logseq-og/bump-yauzl.patch b/pkgs/by-name/lo/logseq-og/bump-yauzl.patch
deleted file mode 100644
index 842de7c67125..000000000000
--- a/pkgs/by-name/lo/logseq-og/bump-yauzl.patch
+++ /dev/null
@@ -1,61 +0,0 @@
-diff --git a/resources/package.json b/resources/package.json
-index d42b7fb..6e66826 100644
---- a/resources/package.json
-+++ b/resources/package.json
-@@ -60,6 +60,7 @@
-     "electron-forge-maker-appimage": "https://github.com/logseq/electron-forge-maker-appimage.git"
-   },
-   "resolutions": {
-+    "yauzl": "^3.3.1",
-     "**/electron": "41.7.1",
-     "**/node-abi": "4.31.0",
-     "**/node-gyp": "12.0.0",
-diff --git a/static/yarn.lock b/static/yarn.lock
-index 4738ef9..413dcd9 100644
---- a/static/yarn.lock
-+++ b/static/yarn.lock
-@@ -1729,11 +1729,6 @@ browserslist@^4.26.3:
-     node-releases "^2.0.27"
-     update-browserslist-db "^1.1.4"
- 
--buffer-crc32@~0.2.3:
--  version "0.2.13"
--  resolved "https://registry.yarnpkg.com/buffer-crc32/-/buffer-crc32-0.2.13.tgz#0d333e3f00eac50aa1454abd30ef8c2a5d9a7242"
--  integrity sha512-VO9Ht/+p3SN7SKWqcrgEzjGbRSJYTx+Q1pTQC0wrWqHx0vpJraQ6GtHx8tvcg1rlK1byhU5gccxgOgj7B0TDkQ==
--
- buffer-equal@^1.0.0:
-   version "1.0.1"
-   resolved "https://registry.yarnpkg.com/buffer-equal/-/buffer-equal-1.0.1.tgz#2f7651be5b1b3f057fcd6e7ee16cf34767077d90"
-@@ -2839,13 +2834,6 @@ fastq@^1.17.1, fastq@^1.6.0:
-   dependencies:
-     reusify "^1.0.4"
- 
--fd-slicer@~1.1.0:
--  version "1.1.0"
--  resolved "https://registry.yarnpkg.com/fd-slicer/-/fd-slicer-1.1.0.tgz#25c7c89cb1f9077f8891bbe61d8f390eae256f1e"
--  integrity sha512-cE1qsB/VwyQozZ+q1dGxR8LBYNZeofhEdUNGSMbQD3Gw2lAzX9Zb3uIU6Ebc/Fmyjo9AWWfnn0AUCHqtevs/8g==
--  dependencies:
--    pend "~1.2.0"
--
- fdir@^6.5.0:
-   version "6.5.0"
-   resolved "https://registry.yarnpkg.com/fdir/-/fdir-6.5.0.tgz#ed2ab967a331ade62f18d077dae192684d50d350"
-@@ -5771,13 +5759,12 @@ yargs@^17.0.1, yargs@^17.6.2:
-     y18n "^5.0.5"
-     yargs-parser "^21.1.1"
- 
--yauzl@^2.10.0:
--  version "2.10.0"
--  resolved "https://registry.yarnpkg.com/yauzl/-/yauzl-2.10.0.tgz#c7eb17c93e112cb1086fa6d8e51fb0667b79a5f9"
--  integrity sha512-p4a9I6X6nu6IhoGmBqAcbJy1mlC4j27vEPZX9F4L4/vZT3Lyq1VkFHw/V/PUcB9Buo+DG3iHkT0x3Qya58zc3g==
-+yauzl@^2.10.0, yauzl@^3.3.1:
-+  version "3.4.0"
-+  resolved "https://registry.yarnpkg.com/yauzl/-/yauzl-3.4.0.tgz#88b2a21455f37ca7dccf2eeb33bacb4392322719"
-+  integrity sha512-jIH9yLR9wqr0wOS0TpBvo/g/2UgZH5qePVbjgRliiF0BYvOZyaBknKsF+x9Iht0O6sqgnB93rCICdOZFecJuDw==
-   dependencies:
--    buffer-crc32 "~0.2.3"
--    fd-slicer "~1.1.0"
-+    pend "~1.2.0"
- 
- yocto-queue@^0.1.0:
-   version "0.1.0"
diff --git a/pkgs/by-name/lo/logseq-og/package.nix b/pkgs/by-name/lo/logseq-og/package.nix
index c5362e526614..801294bffa85 100644
--- a/pkgs/by-name/lo/logseq-og/package.nix
+++ b/pkgs/by-name/lo/logseq-og/package.nix
@@ -21,25 +21,22 @@
   xcbuild,
   zip,
 
-  electron_39,
+  electron_43,
   git,
 }:
 
 let
-  # upstream bumped the electron version in the used unstable revision to electron_41
-  # however, plugin loading was not actually fixed
-  # See: https://github.com/logseq/og/issues/32
-  electron = electron_39;
+  electron = electron_43;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "logseq-og";
-  version = "1.0.0-unstable-2026-05-28";
+  version = "1.0.0-unstable-2026-11-18";
 
   src = fetchFromGitHub {
     owner = "logseq";
     repo = "og";
-    rev = "6e7afa8eb040686ff057156ee877193b581dd369";
-    hash = "sha256-LJuZDyfGQW28ARn9RTqQ1bRI1htfoqt8zhb6UuJLek0=";
+    rev = "321a8c607715a331becaf76b9cdb62331c7bbf82";
+    hash = "sha256-Ubrqto1Y9AQe+9ypty0RRHY3+bKcZA+bswz/OgLqIEE=";
   };
 
   patches = [
@@ -60,9 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     ./electron-forge-package-instead-of-make.patch
     ./electron-forge-disable-signing.patch
-
-    # zip extraction fails on newer nodejs versions without this fix
-    ./bump-yauzl.patch
   ];
 
   mavenRepo = stdenv.mkDerivation {
@@ -108,7 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
   yarnOfflineCacheRoot = fetchYarnDeps {
     name = "logseq-og-${finalAttrs.version}-yarn-deps-root";
     inherit (finalAttrs) src patches;
-    hash = "sha256-dYzozo2wo4lZRi3R7S/f5yqVlLlF/TmrwkD4/xsGQAE=";
+    hash = "sha256-KH5/KQ9LBlp6VHahURxun9jcIMGFRl4YcI6mK0RX71c=";
   };
 
   # ./static and ./resources are combined into ./static by the build process
@@ -117,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     name = "logseq-og-${finalAttrs.version}-yarn-deps-static-resources";
     inherit (finalAttrs) src patches;
     postPatch = "cd ./static";
-    hash = "sha256-aqQwKwRxR8OPI/EnKVy9HgpuQx5MQGvXwoTCyWwrB7U=";
+    hash = "sha256-mbzUXa3kUSdCZzIZXaYr0onz17BEW3eW9/iuR57qp5o=";
   };
 
   yarnOfflineCacheAmplify = fetchYarnDeps {
