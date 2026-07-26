From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zandronum: build without gtk2 support
Date: Sun, 26 Jul 2026 11:25:50 +0000
Message-ID: <545919.patch.1a4991a36b93@nixpkgs.nixlore.dev>
In-Reply-To: <545919@nixpkgs.nixlore.dev>
References: <545919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545919/commits/1a4991a36b9394d3b9645a15102140d09f29e289
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zandronum/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zandronum/package.nix b/pkgs/by-name/za/zandronum/package.nix
index 91d4f57ab137..4ee029e48576 100644
--- a/pkgs/by-name/za/zandronum/package.nix
+++ b/pkgs/by-name/za/zandronum/package.nix
@@ -17,7 +17,6 @@
   fluidsynth,
   fmodex,
   openssl,
-  gtk2,
   python3,
   game-music-emu,
   copyDesktopItems,
@@ -67,7 +66,6 @@ stdenv.mkDerivation (finalAttrs: {
     fmod
     fluidsynth
     libopus
-    gtk2
   ];
 
   nativeBuildInputs = [
@@ -93,6 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     "-DFORCE_INTERNAL_GME=OFF"
+    "-DNO_GTK=ON"
   ]
   ++ (if serverOnly then [ "-DSERVERONLY=ON" ] else [ "-DFMOD_LIBRARY=${fmod}/lib/libfmodex.so" ]);
 
