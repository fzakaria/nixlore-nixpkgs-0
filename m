From: "tuxcoder" <tuxcoder+git@o-g.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] draupnir: hotfix for nodejs_24 bug
Date: Sun, 30 Aug 2026 09:36:24 +0000
Message-ID: <557949.patch.fcda62ac1084@nixpkgs.nixlore.dev>
In-Reply-To: <557949@nixpkgs.nixlore.dev>
References: <557949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557949/commits/fcda62ac10847fe90726bec101e4c17ead5aaf81
X-GitHub-Login: TuxCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream nodejs bug prevents draupnir from working
https://github.com/nodejs/node/issues/65446
see also https://github.com/NixOS/nixpkgs/pull/548839
switch to nodejs_22 for now looks to work stable
---
 pkgs/by-name/dr/draupnir/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
index 590a7a4e298f..b30b0a8bba1a 100644
--- a/pkgs/by-name/dr/draupnir/package.nix
+++ b/pkgs/by-name/dr/draupnir/package.nix
@@ -2,7 +2,9 @@
   lib,
   fetchFromGitHub,
   makeBinaryWrapper,
-  nodejs_24,
+  # use nodejs_22 as there is currently an upstream bug in nodejs_24.19
+  # see https://github.com/nodejs/node/issues/65446
+  nodejs_22,
   matrix-sdk-crypto-nodejs,
   python3,
   sqlite,
@@ -16,7 +18,7 @@
   fetchpatch2,
 }:
 let
-  nodeSources = srcOnly nodejs_24;
+  nodeSources = srcOnly nodejs_22;
 in
 
 buildNpmPackage (finalAttrs: {
@@ -81,7 +83,7 @@ buildNpmPackage (finalAttrs: {
     rm $out/lib/node_modules/draupnir/node_modules/draupnir
 
     # Create wrapper executable
-    makeWrapper ${lib.getExe nodejs_24} $out/bin/draupnir \
+    makeWrapper ${lib.getExe nodejs_22} $out/bin/draupnir \
       --add-flags "--enable-source-maps" \
       --add-flags "$out/lib/node_modules/draupnir/dist/index.js"
 
