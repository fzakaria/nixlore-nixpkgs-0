From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] chromium: prepare to stop recompressing source tarballs
Date: Wed, 18 Nov 2026 01:14:30 +0000
Message-ID: <589711.patch.b88ab4ef4cff@nixpkgs.nixlore.dev>
In-Reply-To: <589711@nixpkgs.nixlore.dev>
References: <589711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589711/commits/b88ab4ef4cff79e5550f9e6ea67a48cc973426d6
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the interest of reducing the differences between chromium and
electron-source, let's stop recompressing our tarballs and adopt
electron-source's approach instead. This also unblocks us from replacing
our custom unpackPhase with gclient2nix, which electron-source switched
to a while ago.

NixOS Infra bumped hydra.nixos.org's max output limit a bunch of times
since this was originally implemented, and chromium recently made a
notion to offload more vendored blobs like node_modules out of git and
into gcs buckets, so I am positive this is the way to go.

(cherry picked from commit 2d006fdce97aa25077a99f03d77a89a50487863c)
---
 .../networking/browsers/chromium/common.nix      |  3 ++-
 .../networking/browsers/chromium/update.mjs      | 16 ++++++++++++++--
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 4c84dfc97566..7c2b5d9401d7 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -430,7 +430,8 @@ let
     npmDeps =
       (fetchNpmDeps {
         src = chromiumDeps."src";
-        sourceRoot = npmRoot;
+        sourceRoot =
+          lib.optionalString (!chromiumDeps."src".unpack or false) "${chromiumDeps."src".name}/" + npmRoot;
         hash = upstream-info.deps.npmHash;
       }).overrideAttrs
         (p: {
diff --git a/pkgs/applications/networking/browsers/chromium/update.mjs b/pkgs/applications/networking/browsers/chromium/update.mjs
index 9aab0753db78..9468f6d926c8 100755
--- a/pkgs/applications/networking/browsers/chromium/update.mjs
+++ b/pkgs/applications/networking/browsers/chromium/update.mjs
@@ -85,7 +85,19 @@ for (const attr_path of Object.keys(lockfile)) {
       delete value.postFetch
 
       if (value.url === 'https://chromium.googlesource.com/chromium/src.git') {
-        value.recompress = true
+        // Tries to vaguely mirror upstream's export_tarball.py to delete some
+        // non-essential files to stay below hydra.nixos.org's max output size.
+        // https://chromium.googlesource.com/chromium/tools/build/+/HEAD/recipes/recipe_modules/chromium/resources/export_tarball.py
+        value.postFetch = [
+          'find',
+          '$out/third_party/blink/{manual_tests,perf_tests,tools,web_tests}',
+          '$out/{chrome,chrome/updater,media,components,content}/test/data',
+          '$out/third_party/sqlite/fuzz',
+          '$out/tools/perf/testdata',
+          '-type f',
+          `! -regex '.*\\.\\(gn\\|gni\\|grd\\|grdp\\|pydeps\\)$'`,
+          '-delete',
+        ].join(" ")
       }
 
       const cache_hit = (() => {
@@ -95,7 +107,7 @@ for (const attr_path of Object.keys(lockfile)) {
             cache !== undefined &&
             value.url === cache.url &&
             value.rev === cache.rev &&
-            value.recompress === cache.recompress &&
+            value.postFetch === cache.postFetch &&
             cache.hash !== undefined &&
             cache.hash !== '' &&
             cache.hash !== dummy_hash
