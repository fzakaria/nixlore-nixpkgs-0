From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] system-syzygy: add macOS support
Date: Tue, 02 Jun 2026 18:19:38 +0000
Message-ID: <527244.patch.86811838616e@nixpkgs.nixlore.dev>
In-Reply-To: <527244@nixpkgs.nixlore.dev>
References: <527244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527244/commits/86811838616e0c34ec2b212dee5079b9a2b2665f
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/system-syzygy/package.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/system-syzygy/package.nix b/pkgs/by-name/sy/system-syzygy/package.nix
index 7dd4cbb40267..3d2d93a8099b 100644
--- a/pkgs/by-name/sy/system-syzygy/package.nix
+++ b/pkgs/by-name/sy/system-syzygy/package.nix
@@ -7,6 +7,7 @@
   makeBinaryWrapper,
   copyDesktopItems,
   makeDesktopItem,
+  desktopToDarwinBundle,
 }:
 
 let
@@ -34,6 +35,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     makeBinaryWrapper
     copyDesktopItems
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    desktopToDarwinBundle
   ];
   buildInputs = [ SDL2 ];
 
@@ -67,8 +71,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wrapProgram $out/bin/syzygy ${dataDirFlag}
   '';
 
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    app="$out/Applications/System Syzygy.app/Contents"
+    install -m755 "$out/bin/syzygy" "$app/MacOS/System Syzygy"
+
+    makeBinaryWrapper "$app/MacOS/System Syzygy" "$out/bin/syzygy" \
+      ${dataDirFlag}
+
+    ln -s "$out/share/syzygy" "$app/Resources/data"
+  '';
+
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "Narrative meta-puzzle game in the style of The Fool's Errand";
     longDescription = ''
       System Syzygy is a story and a puzzle game, in the style of Cliff
@@ -81,5 +94,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/mdsteele/syzygy/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.marius851000 ];
+    platforms = lib.platforms.unix;
   };
 })
