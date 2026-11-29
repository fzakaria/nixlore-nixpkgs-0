From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraria-server: 1.4.5.8 -> 1.4.6.1
Date: Sun, 29 Nov 2026 12:16:20 +0000
Message-ID: <595009.patch.630c457118b1@nixpkgs.nixlore.dev>
In-Reply-To: <595009@nixpkgs.nixlore.dev>
References: <595009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595009/commits/630c457118b1c4940107a4f27fd450e34deb846d
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraria-server/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/te/terraria-server/package.nix b/pkgs/by-name/te/terraria-server/package.nix
index eab25c93b734..236aa3159779 100644
--- a/pkgs/by-name/te/terraria-server/package.nix
+++ b/pkgs/by-name/te/terraria-server/package.nix
@@ -4,22 +4,24 @@
   fetchurl,
 
   autoPatchelfHook,
+  makeBinaryWrapper,
   unzip,
   sdl3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "terraria-server";
-  version = "1.4.5.8";
+  version = "1.4.6.1";
   urlVersion = lib.replaceStrings [ "." ] [ "" ] finalAttrs.version;
 
   src = fetchurl {
     url = "https://terraria.org/api/download/pc-dedicated-server/terraria-server-${finalAttrs.urlVersion}.zip";
-    hash = "sha256-9ROkrJeJ00r3Zika4hfJzX2UcuE3gqDisXUS9w16gzQ=";
+    hash = "sha256-D7WG378rzuRIYSyQdoZI2JUy7tarNFqtu7CCn51EdHY=";
   };
 
   nativeBuildInputs = [
     autoPatchelfHook
+    makeBinaryWrapper
     unzip
   ];
 
@@ -30,10 +32,12 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin
+    mkdir -p $out
     cp -r Linux $out/
     chmod +x "$out/Linux/TerrariaServer.bin.x86_64"
-    ln -s "$out/Linux/TerrariaServer.bin.x86_64" $out/bin/TerrariaServer
+
+    makeWrapper "$out/Linux/TerrariaServer.bin.x86_64" "$out/bin/TerrariaServer" \
+      --prefix LD_LIBRARY_PATH : "$out/Linux/lib64" # for some reason the search path is not working by default
 
     # use our own SDL3 library
     rm $out/Linux/lib64/libSDL3.so.0
