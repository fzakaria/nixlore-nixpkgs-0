From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdrangel: fix macOS linker flag for flac
Date: Wed, 22 Apr 2026 14:51:55 +0000
Message-ID: <512422.patch.420ec0e65fa9@nixpkgs.nixlore.dev>
In-Reply-To: <512422@nixpkgs.nixlore.dev>
References: <512422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512422/commits/420ec0e65fa94dd0117ce10c2812f73bebed686c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdrangel/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/sdrangel/package.nix b/pkgs/by-name/sd/sdrangel/package.nix
index 203ac01b72c9..f9dcd3133f1a 100644
--- a/pkgs/by-name/sd/sdrangel/package.nix
+++ b/pkgs/by-name/sd/sdrangel/package.nix
@@ -101,7 +101,6 @@ stdenv.mkDerivation (finalAttrs: {
     qt6Packages.qtspeech
     qt6Packages.qttools
     qt6Packages.qtwebsockets
-    qt6Packages.qtwebengine
     rtl-sdr
     serialdv
     sgp4
@@ -109,7 +108,13 @@ stdenv.mkDerivation (finalAttrs: {
     uhd
     zlib
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ qt6Packages.qtwayland ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    qt6Packages.qtwayland
+  ]
+  # FIX: Conditionally include WebEngine only on non-Darwin systems
+  ++ lib.optionals (!stdenv.isDarwin) [
+    qt6Packages.qtwebengine
+  ]
   ++ lib.optionals withSDRplay [ sdrplay ];
 
   cmakeFlags = [
@@ -121,6 +126,9 @@ stdenv.mkDerivation (finalAttrs: {
     "-DENABLE_QT6=ON"
   ];
 
+  # FIX: Force macOS linker to globally resolve FLAC symbols for all compiled plugins
+  NIX_LDFLAGS = lib.optionalString stdenv.isDarwin "-lFLAC";
+
   meta = {
     description = "Software defined radio (SDR) software";
     homepage = "https://github.com/f4exb/sdrangel";
