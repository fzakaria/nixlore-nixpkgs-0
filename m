From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraria-server: 1.4.5.0 -> 1.4.5.3
Date: Sat, 31 Jan 2026 14:22:43 +0000
Message-ID: <485637.patch.45dbc7635f4d@nixpkgs.nixlore.dev>
In-Reply-To: <485637@nixpkgs.nixlore.dev>
References: <485637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485637/commits/45dbc7635f4da827ad84c014ef434389a4917349
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraria-server/package.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/te/terraria-server/package.nix b/pkgs/by-name/te/terraria-server/package.nix
index a19b3c102f92..25160a968d9f 100644
--- a/pkgs/by-name/te/terraria-server/package.nix
+++ b/pkgs/by-name/te/terraria-server/package.nix
@@ -5,26 +5,26 @@
 
   autoPatchelfHook,
   unzip,
-  zlib,
+  sdl3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "terraria-server";
-  version = "1.4.5.0";
-  urlVersion = lib.replaceStrings [ "." ] [ "" ] version;
+  version = "1.4.5.3";
+  urlVersion = lib.replaceStrings [ "." ] [ "" ] finalAttrs.version;
 
   src = fetchurl {
-    url = "https://terraria.org/api/download/pc-dedicated-server/terraria-server-${urlVersion}.zip";
-    hash = "sha256-PRA7cCFL2WJlT5Bat24PSgs9rhLu4C2mu5zWbut3kdQ=";
+    url = "https://terraria.org/api/download/pc-dedicated-server/terraria-server-${finalAttrs.urlVersion}.zip";
+    hash = "sha256-5W6XpGaWQTs9lSy1UJq60YR6mfvb3LTts9ppK05XNCg=";
   };
 
   nativeBuildInputs = [
     autoPatchelfHook
     unzip
   ];
+
   buildInputs = [
     stdenv.cc.cc.libgcc
-    zlib
   ];
 
   installPhase = ''
@@ -35,6 +35,10 @@ stdenv.mkDerivation rec {
     chmod +x "$out/Linux/TerrariaServer.bin.x86_64"
     ln -s "$out/Linux/TerrariaServer.bin.x86_64" $out/bin/TerrariaServer
 
+    # use our own SDL3 library
+    rm $out/Linux/lib64/libSDL3.so.0
+    ln -s ${lib.getLib sdl3}/lib/libSDL3.so.0 $out/Linux/lib64/libSDL3.so.0
+
     runHook postInstall
   '';
 
@@ -49,4 +53,4 @@ stdenv.mkDerivation rec {
       tomasajt
     ];
   };
-}
+})
