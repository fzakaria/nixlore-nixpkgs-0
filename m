From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tradingview: 2.9.6 -> 2.12.0
Date: Tue, 02 Sep 2025 01:40:38 +0000
Message-ID: <439393.patch.e49221f6f146@nixpkgs.nixlore.dev>
In-Reply-To: <439393@nixpkgs.nixlore.dev>
References: <439393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439393/commits/e49221f6f14646b63a42c07471fafee2aa07e989
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.tradingview.com/support/solutions/43000673888/
---
 pkgs/by-name/tr/tradingview/package.nix | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/tr/tradingview/package.nix b/pkgs/by-name/tr/tradingview/package.nix
index 11fb0e6cd3a1..af6e1619e7a3 100644
--- a/pkgs/by-name/tr/tradingview/package.nix
+++ b/pkgs/by-name/tr/tradingview/package.nix
@@ -14,6 +14,7 @@
   libsecret,
   libxkbcommon,
   libgbm,
+  libGL,
   pango,
   sqlite,
   systemd,
@@ -23,12 +24,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tradingview";
-  version = "2.9.6";
-  revision = "63";
+  version = "2.12.0";
+  revision = "66";
 
   src = fetchurl {
     url = "https://api.snapcraft.io/api/v1/snaps/download/nJdITJ6ZJxdvfu8Ch7n5kH5P99ClzBYV_${finalAttrs.revision}.snap";
-    hash = "sha256-WmeGtR/rOzlgTpa1JZKskxre2ONtzppYsA/yhDhv5TI=";
+    hash = "sha512-ydk0/mJh4M02oIEfU3PKTwEO+nMpeJGuxQAly8WqJLx5GOQAb/J7VRB8IQpHHqWGeRfbwhantdZryQF8ngFJ/g==";
   };
 
   nativeBuildInputs = [
@@ -48,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsecret
     libxkbcommon
     libgbm
+    libGL
     pango
     sqlite
     systemd
@@ -71,21 +73,21 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/share
     cp -r squashfs-root $out/share/tradingview
     rm -rf $out/share/tradingview/meta
-
-    install -Dm444 squashfs-root/meta/gui/tradingview.desktop -t $out/share/applications
-    substituteInPlace $out/share/applications/tradingview.desktop \
+    substituteInPlace squashfs-root/meta/gui/tradingview.desktop \
       --replace-fail \$\{SNAP}/meta/gui/icon.png tradingview
-
-    mkdir $out/share/icons
-    cp squashfs-root/meta/gui/icon.png $out/share/icons/tradingview.png
-
+    install -D --mode 644 squashfs-root/meta/gui/tradingview.desktop -t $out/share/applications
+    install -D --mode 644 squashfs-root/meta/gui/icon.png $out/share/icons/hicolor/512x512/apps/tradingview.png
     mkdir $out/bin
-    makeBinaryWrapper $out/share/tradingview/tradingview $out/bin/tradingview \
+    makeWrapper $out/share/tradingview/tradingview $out/bin/tradingview \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs}
 
     runHook postInstall
   '';
 
+  preFixup = ''
+    patchelf --add-needed libGL.so.1 $out/share/tradingview/tradingview
+  '';
+
   passthru.updateScript = ./update.sh;
 
   meta = {
