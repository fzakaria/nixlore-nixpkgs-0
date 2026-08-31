From: "ReStranger" <restranger@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] pi-coding-agent: build with bun
Date: Mon, 31 Aug 2026 21:46:39 +0000
Message-ID: <558575.patch.6d29c456e2ed@nixpkgs.nixlore.dev>
In-Reply-To: <558575@nixpkgs.nixlore.dev>
References: <558575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558575/commits/6d29c456e2edd014812f4544dee38cedbc3f90bd
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pi-coding-agent/package.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
index 7900d76461c5..938c2d3c0bb5 100644
--- a/pkgs/by-name/pi/pi-coding-agent/package.nix
+++ b/pkgs/by-name/pi/pi-coding-agent/package.nix
@@ -9,6 +9,7 @@
   ripgrep,
   fd,
   makeBinaryWrapper,
+  bun,
 }:
 buildNpmPackage (finalAttrs: {
   pname = "pi-coding-agent";
@@ -48,6 +49,7 @@ buildNpmPackage (finalAttrs: {
 
   nativeBuildInputs = [
     makeBinaryWrapper
+    bun
   ];
 
   # Build workspace dependencies in order, then the coding-agent, using the
@@ -57,6 +59,12 @@ buildNpmPackage (finalAttrs: {
 
     npm run build:offline
 
+    pushd packages/coding-agent
+    bun build --compile --no-compile-autoload-bunfig --target=bun-linux-x64-baseline \
+      ./dist/bun/cli.js ./src/utils/image-resize-worker.ts \
+      --outfile $TMPDIR/pi
+    popd
+
     runHook postBuild
   '';
 
@@ -92,6 +100,16 @@ buildNpmPackage (finalAttrs: {
 
     # Clean up now-dangling .bin symlinks
     find "$nm/.bin" -xtype l -delete
+
+    # bun binary replaces node wrapper — bun-only
+    install -Dm755 $TMPDIR/pi $out/bin/pi
+
+    # bun binary needs package.json next to PI_PACKAGE_DIR for VERSION
+    mkdir -p $out/share/pi
+    cp packages/coding-agent/package.json $out/share/pi/package.json
+    cp -r packages/coding-agent/dist/modes/interactive/theme $out/share/pi/theme 2>/dev/null || true
+    cp -r packages/coding-agent/dist/modes/interactive/assets $out/share/pi/assets 2>/dev/null || true
+    cp -r packages/coding-agent/dist/core/export-html $out/share/pi/export-html 2>/dev/null || true
   '';
 
   postFixup = ''
@@ -101,6 +119,7 @@ buildNpmPackage (finalAttrs: {
         fd
       ]
     } \
+      --set PI_PACKAGE_DIR $out/share/pi \
       --set-default PI_SKIP_VERSION_CHECK 1 \
       --set-default PI_TELEMETRY 0
   '';
