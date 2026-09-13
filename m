From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blastem: 0.6.2-unstable-2024-08-14 -> 1.0.0
Date: Sun, 13 Sep 2026 14:23:52 +0000
Message-ID: <562901.patch.43113bce5b92@nixpkgs.nixlore.dev>
In-Reply-To: <562901@nixpkgs.nixlore.dev>
References: <562901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562901/commits/43113bce5b927c58c6772bb0b14262fae4582b11
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blastem/package.nix | 43 +++++++++++++++++------------
 1 file changed, 25 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/bl/blastem/package.nix b/pkgs/by-name/bl/blastem/package.nix
index b58c6bb6101a..32abf6dd8f23 100644
--- a/pkgs/by-name/bl/blastem/package.nix
+++ b/pkgs/by-name/bl/blastem/package.nix
@@ -2,43 +2,48 @@
   lib,
   stdenv,
   fetchhg,
-  pkg-config,
+
   makeBinaryWrapper,
-  SDL2,
+  pkg-config,
+  python3,
+
   glew,
   gtk3,
+  SDL2,
+
   testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "blastem";
-  version = "0.6.2-unstable-2024-08-14";
+  version = "1.0.0";
 
   src = fetchhg {
     url = "https://www.retrodev.com/repos/blastem";
-    rev = "aa888682faa0";
-    hash = "sha256-0xw9O0o1pkJiXHyZer4nMJeLlRXS3Z4YYoLgfkrz3Yo=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Fs78GFmvndJz+Ngpzw3bRyL8IX8UUJBAbV3TcNbHJHA=";
   };
 
-  # will probably be fixed in https://github.com/NixOS/nixpkgs/pull/302481
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  postPatch = ''
     substituteInPlace Makefile \
-        --replace-fail "-flto" ""
+      --replace-fail '/bin/echo' 'echo'
+    patchShebangs cpu_dsl.py
   '';
 
   nativeBuildInputs = [
-    pkg-config
     makeBinaryWrapper
+    pkg-config
+    python3
   ];
 
   buildInputs = [
     gtk3
-    SDL2
     glew
+    SDL2
   ];
 
   # Note: menu.bin cannot be generated yet, because it would
-  # need the `vasmm68k_mot` executable (part of vbcc for amigaos68k
+  # need the `vasmm68k_mot` executable (part of vbcc for amigaos68k)
   # Luckily, menu.bin doesn't need to be present for the emulator to function
 
   makeFlags = [ "HOST_ZLIB=1" ];
@@ -49,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     # not sure if any executable other than blastem is really needed here
-    install -Dm755 blastem dis zdis termhelper -t $out/share/blastem
+    install -Dm755 blastem dis zdis upddis sh2dis termhelper -t $out/share/blastem
     install -Dm644 gamecontrollerdb.txt default.cfg rom.db -t $out/share/blastem
     cp -r shaders $out/share/blastem/shaders
 
@@ -62,18 +67,20 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.tests.version = testers.testVersion {
     package = finalAttrs.finalPackage;
     command = "blastem -v";
-    version = "0.6.3-pre"; # remove line when moving to a stable version
   };
 
   meta = {
-    description = "Fast and accurate Genesis emulator";
+    description = "Fast and accurate emulator for Sega's 16-bit and 8-bit consoles";
+    longDescription = ''
+      BlastEm is a free and Open Source emulator for Sega's 16-bit and 8-bit consoles.
+      It's fast enough for your old PC and accurate enough for the most demanding demos.
+      While BlastEm's primary focus is the Genesis (known as the Megadrive outside North America),
+      it also supports the Sega CD, 32X, Master System, Game Gear, SG-1000, SC-3000, Sega Pico and Yamaha Copera.
+    '';
     homepage = "https://www.retrodev.com/blastem/";
     license = lib.licenses.gpl3Plus;
     mainProgram = "blastem";
     maintainers = with lib.maintainers; [ tomasajt ];
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
