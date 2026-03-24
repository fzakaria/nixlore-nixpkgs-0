From: "sigboe" <sigboe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] winboat: Update build unpinning nodejs and pinning Electron to v40 with Go 1.25 for guest server
Date: Tue, 24 Mar 2026 22:29:18 +0000
Message-ID: <503185.patch.e3c7fb832554@nixpkgs.nixlore.dev>
In-Reply-To: <503185@nixpkgs.nixlore.dev>
References: <503185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503185/commits/e3c7fb832554d581a4c078862f094980b3ca4423
X-GitHub-Login: sigboe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Rexiel Scarlet <37258415+Rexcrazy804@users.noreply.github.com>
---
 pkgs/by-name/wi/winboat/guest-server.nix |  5 +++--
 pkgs/by-name/wi/winboat/package.nix      | 10 ++++------
 2 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/wi/winboat/guest-server.nix b/pkgs/by-name/wi/winboat/guest-server.nix
index 8651c181da91..9413eeaff72e 100644
--- a/pkgs/by-name/wi/winboat/guest-server.nix
+++ b/pkgs/by-name/wi/winboat/guest-server.nix
@@ -1,9 +1,10 @@
 {
   lib,
-  buildGoModule,
+  buildGo125Module,
   winboat,
 }:
-buildGoModule {
+
+buildGo125Module {
   inherit (winboat) version src;
   modRoot = "guest_server";
   pname = "winboat-guest-server";
diff --git a/pkgs/by-name/wi/winboat/package.nix b/pkgs/by-name/wi/winboat/package.nix
index 838aa63d7790..c3d3efa6a501 100644
--- a/pkgs/by-name/wi/winboat/package.nix
+++ b/pkgs/by-name/wi/winboat/package.nix
@@ -1,8 +1,7 @@
 {
   lib,
-  electron,
+  electron_40,
   zip,
-  nodejs_24,
   makeWrapper,
   udev,
   usbutils,
@@ -43,7 +42,6 @@ buildNpmPackage (finalAttrs: {
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
   npmDepsHash = "sha256-DLkI9a030uM2X1et94e4nd/HEyw5ugtK8NEAn/J8p9U=";
-  nodejs = nodejs_24;
   makeCacheWritable = true;
 
   guest-server = pkgsCross.mingwW64.callPackage ./guest-server.nix { };
@@ -61,8 +59,8 @@ buildNpmPackage (finalAttrs: {
     node scripts/build.ts
     npm exec electron-builder --linux -- \
       --dir \
-      -c.electronDist=${electron.dist} \
-      -c.electronVersion=${electron.version}
+      -c.electronDist=${electron_40.dist} \
+      -c.electronVersion=${electron_40.version}
   '';
 
   installPhase = ''
@@ -83,7 +81,7 @@ buildNpmPackage (finalAttrs: {
     ln -sf $out/share/winboat/resources/data $out/share/winboat/data
     ln -sf $out/share/winboat/resources/guest_server $out/share/winboat/guest_server
 
-    makeWrapper ${electron}/bin/electron $out/bin/winboat \
+    makeWrapper ${electron_40}/bin/electron $out/bin/winboat \
       --add-flag "$out/share/winboat/resources/app.asar" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
       --suffix PATH : ${
