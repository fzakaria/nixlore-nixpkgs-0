From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zecwallet-lite: use finalAttrs
Date: Thu, 19 Nov 2026 20:47:52 +0000
Message-ID: <590589.patch.7242f205437e@nixpkgs.nixlore.dev>
In-Reply-To: <590589@nixpkgs.nixlore.dev>
References: <590589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590589/commits/7242f205437e086fc32417a1edd3452240a16250
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zecwallet-lite/package.nix | 22 +++++++++-------------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ze/zecwallet-lite/package.nix b/pkgs/by-name/ze/zecwallet-lite/package.nix
index 845bf409e6f5..71bb88cc47e2 100644
--- a/pkgs/by-name/ze/zecwallet-lite/package.nix
+++ b/pkgs/by-name/ze/zecwallet-lite/package.nix
@@ -4,25 +4,21 @@
   appimageTools,
 }:
 
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 (finalAttrs: {
   pname = "zecwallet-lite";
   version = "1.8.8";
 
   src = fetchurl {
-    url = "https://github.com/adityapk00/zecwallet-lite/releases/download/v${version}/Zecwallet.Lite-${version}.AppImage";
+    url = "https://github.com/adityapk00/zecwallet-lite/releases/download/v${finalAttrs.version}/Zecwallet.Lite-${finalAttrs.version}.AppImage";
     hash = "sha256-6jppP3V7R8tCR5Wv5UWfbWKkAdsgrCjSiO/bbpLNcw4=";
   };
 
-  extraInstallCommands =
-    let
-      contents = appimageTools.extract { inherit pname version src; };
-    in
-    ''
-      install -m 444 -D ${contents}/zecwallet-lite.desktop -t $out/share/applications
-      substituteInPlace $out/share/applications/zecwallet-lite.desktop \
-        --replace 'Exec=AppRun' "Exec=$out/bin/zecwallet-lite"
-      cp -r ${contents}/usr/share/icons $out/share
-    '';
+  extraInstallCommands = ''
+    install -m 444 -D ${finalAttrs.contents}/zecwallet-lite.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/zecwallet-lite.desktop \
+      --replace 'Exec=AppRun' "Exec=$out/bin/zecwallet-lite"
+    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
+  '';
 
   meta = {
     description = "Fully featured shielded wallet for Zcash";
@@ -32,4 +28,4 @@ appimageTools.wrapType2 rec {
     platforms = [ "x86_64-linux" ];
     mainProgram = "zecwallet-lite";
   };
-}
+})
