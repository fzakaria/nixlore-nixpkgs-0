From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] logseq: fix build with newer nodejs versions by bumping yauzl
Date: Mon, 29 Jun 2026 15:11:56 +0000
Message-ID: <536698.patch.1498aaf62c28@nixpkgs.nixlore.dev>
In-Reply-To: <536698@nixpkgs.nixlore.dev>
References: <536698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536698/commits/1498aaf62c28076ff198827751e3b5371eca1739
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aaebc6348141458de502eb791ad54974a7fc100c)
---
 pkgs/by-name/lo/logseq/bump-yauzl.patch | 61 +++++++++++++++++++++++++
 pkgs/by-name/lo/logseq/package.nix      |  5 +-
 2 files changed, 65 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/lo/logseq/bump-yauzl.patch

diff --git a/pkgs/by-name/lo/logseq/bump-yauzl.patch b/pkgs/by-name/lo/logseq/bump-yauzl.patch
new file mode 100644
index 000000000000..bbb5118dc3e6
--- /dev/null
+++ b/pkgs/by-name/lo/logseq/bump-yauzl.patch
@@ -0,0 +1,61 @@
+diff --git a/resources/package.json b/resources/package.json
+index d42b7fb..6e66826 100644
+--- a/resources/package.json
++++ b/resources/package.json
+@@ -60,6 +60,7 @@
+     "electron-forge-maker-appimage": "https://github.com/logseq/electron-forge-maker-appimage.git"
+   },
+   "resolutions": {
++    "yauzl": "^3.3.1",
+     "**/electron": "38.4.0",
+     "**/node-abi": "4.14.0",
+     "**/node-gyp": "12.0.0",
+diff --git a/static/yarn.lock b/static/yarn.lock
+index 4738ef9..413dcd9 100644
+--- a/static/yarn.lock
++++ b/static/yarn.lock
+@@ -1729,11 +1729,6 @@ browserslist@^4.26.3:
+     node-releases "^2.0.27"
+     update-browserslist-db "^1.1.4"
+ 
+-buffer-crc32@~0.2.3:
+-  version "0.2.13"
+-  resolved "https://registry.yarnpkg.com/buffer-crc32/-/buffer-crc32-0.2.13.tgz#0d333e3f00eac50aa1454abd30ef8c2a5d9a7242"
+-  integrity sha512-VO9Ht/+p3SN7SKWqcrgEzjGbRSJYTx+Q1pTQC0wrWqHx0vpJraQ6GtHx8tvcg1rlK1byhU5gccxgOgj7B0TDkQ==
+-
+ buffer-equal@^1.0.0:
+   version "1.0.1"
+   resolved "https://registry.yarnpkg.com/buffer-equal/-/buffer-equal-1.0.1.tgz#2f7651be5b1b3f057fcd6e7ee16cf34767077d90"
+@@ -2839,13 +2834,6 @@ fastq@^1.17.1, fastq@^1.6.0:
+   dependencies:
+     reusify "^1.0.4"
+ 
+-fd-slicer@~1.1.0:
+-  version "1.1.0"
+-  resolved "https://registry.yarnpkg.com/fd-slicer/-/fd-slicer-1.1.0.tgz#25c7c89cb1f9077f8891bbe61d8f390eae256f1e"
+-  integrity sha512-cE1qsB/VwyQozZ+q1dGxR8LBYNZeofhEdUNGSMbQD3Gw2lAzX9Zb3uIU6Ebc/Fmyjo9AWWfnn0AUCHqtevs/8g==
+-  dependencies:
+-    pend "~1.2.0"
+-
+ fdir@^6.5.0:
+   version "6.5.0"
+   resolved "https://registry.yarnpkg.com/fdir/-/fdir-6.5.0.tgz#ed2ab967a331ade62f18d077dae192684d50d350"
+@@ -5771,13 +5759,12 @@ yargs@^17.0.1, yargs@^17.6.2:
+     y18n "^5.0.5"
+     yargs-parser "^21.1.1"
+ 
+-yauzl@^2.10.0:
+-  version "2.10.0"
+-  resolved "https://registry.yarnpkg.com/yauzl/-/yauzl-2.10.0.tgz#c7eb17c93e112cb1086fa6d8e51fb0667b79a5f9"
+-  integrity sha512-p4a9I6X6nu6IhoGmBqAcbJy1mlC4j27vEPZX9F4L4/vZT3Lyq1VkFHw/V/PUcB9Buo+DG3iHkT0x3Qya58zc3g==
++yauzl@^2.10.0, yauzl@^3.3.1:
++  version "3.4.0"
++  resolved "https://registry.yarnpkg.com/yauzl/-/yauzl-3.4.0.tgz#88b2a21455f37ca7dccf2eeb33bacb4392322719"
++  integrity sha512-jIH9yLR9wqr0wOS0TpBvo/g/2UgZH5qePVbjgRliiF0BYvOZyaBknKsF+x9Iht0O6sqgnB93rCICdOZFecJuDw==
+   dependencies:
+-    buffer-crc32 "~0.2.3"
+-    fd-slicer "~1.1.0"
++    pend "~1.2.0"
+ 
+ yocto-queue@^0.1.0:
+   version "0.1.0"
diff --git a/pkgs/by-name/lo/logseq/package.nix b/pkgs/by-name/lo/logseq/package.nix
index b00e0193c009..efd95b1c3ba8 100644
--- a/pkgs/by-name/lo/logseq/package.nix
+++ b/pkgs/by-name/lo/logseq/package.nix
@@ -62,6 +62,9 @@ stdenv.mkDerivation (finalAttrs: {
     # bumps better-sqlite3 to work with electron 39+
     # also fixes outdated yarn.lock
     ./bump-better-sqlite3.patch
+
+    # zip extraction fails on newer nodejs versions without this fix
+    ./bump-yauzl.patch
   ];
 
   mavenRepo = stdenv.mkDerivation {
@@ -116,7 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
     name = "logseq-${finalAttrs.version}-yarn-deps-static-resources";
     inherit (finalAttrs) src patches;
     postPatch = "cd ./static";
-    hash = "sha256-5DBVlCWlUXYvo0bJWQwvSNMW4P9E8kjE9RQe9/ViJM0=";
+    hash = "sha256-TFisR5GwcKmuddGhe0i6rAmr2wDWzed/mXnxVGARYK0=";
   };
 
   yarnOfflineCacheAmplify = fetchYarnDeps {
