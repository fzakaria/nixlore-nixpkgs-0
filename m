From: "sigboe" <sigboe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] winboat: Fix build by pinning Electron to v40 with Go 1.25 for guest server
Date: Sat, 11 Apr 2026 03:45:21 +0000
Message-ID: <508828.patch.650a5c3d4584@nixpkgs.nixlore.dev>
In-Reply-To: <508828@nixpkgs.nixlore.dev>
References: <508828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508828/commits/650a5c3d458400fb5dc7b0aff95e1d5913b7e0a6
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Rexiel Scarlet <37258415+Rexcrazy804@users.noreply.github.com>
Not-cherry-picked-because: Required changes from e3c7fb832554d581a4c078862f094980b3ca4423
---
 pkgs/by-name/wi/winboat/guest-server.nix | 5 +++--
 pkgs/by-name/wi/winboat/package.nix      | 8 ++++----
 2 files changed, 7 insertions(+), 6 deletions(-)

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
index 9a5725e2d263..d3fcd7dd5197 100644
--- a/pkgs/by-name/wi/winboat/package.nix
+++ b/pkgs/by-name/wi/winboat/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  electron,
+  electron_40,
   zip,
   nodejs_24,
   makeWrapper,
@@ -61,8 +61,8 @@ buildNpmPackage (final: {
     node scripts/build.ts
     npm exec electron-builder --linux -- \
       --dir \
-      -c.electronDist=${electron.dist} \
-      -c.electronVersion=${electron.version}
+      -c.electronDist=${electron_40.dist} \
+      -c.electronVersion=${electron_40.version}
   '';
 
   installPhase = ''
@@ -83,7 +83,7 @@ buildNpmPackage (final: {
     ln -sf $out/share/winboat/resources/data $out/share/winboat/data
     ln -sf $out/share/winboat/resources/guest_server $out/share/winboat/guest_server
 
-    makeWrapper ${electron}/bin/electron $out/bin/winboat \
+    makeWrapper ${electron_40}/bin/electron $out/bin/winboat \
       --add-flag "$out/share/winboat/resources/app.asar" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
       --suffix PATH : ${
