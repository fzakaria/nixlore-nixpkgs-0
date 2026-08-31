From: "Rory&" <root@rory.gay>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] draupnir: Use NodeJS 26
Date: Mon, 31 Aug 2026 07:48:34 +0000
Message-ID: <558283.patch.9895b81ff74f@nixpkgs.nixlore.dev>
In-Reply-To: <558283@nixpkgs.nixlore.dev>
References: <558283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558283/commits/9895b81ff74f42285e5019a241995e768dc8289c
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/draupnir/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
index 1307918c2209..83e8de422918 100644
--- a/pkgs/by-name/dr/draupnir/package.nix
+++ b/pkgs/by-name/dr/draupnir/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   makeBinaryWrapper,
-  nodejs_24,
+  nodejs_26,
   matrix-sdk-crypto-nodejs,
   python3,
   sqlite,
@@ -16,7 +16,7 @@
   fetchpatch2,
 }:
 let
-  nodeSources = srcOnly nodejs_24;
+  nodeSources = srcOnly nodejs_26;
 in
 
 buildNpmPackage (finalAttrs: {
@@ -81,7 +81,7 @@ buildNpmPackage (finalAttrs: {
     rm $out/lib/node_modules/draupnir/node_modules/draupnir
 
     # Create wrapper executable
-    makeWrapper ${lib.getExe nodejs_24} $out/bin/draupnir \
+    makeWrapper ${lib.getExe nodejs_26} $out/bin/draupnir \
       --add-flags "--enable-source-maps" \
       --add-flags "$out/lib/node_modules/draupnir/dist/index.js"
 
