From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] azahar: 2126.2 -> 2127.1
Date: Sun, 29 Nov 2026 02:05:55 +0000
Message-ID: <594842.patch.1c8f33a84d63@nixpkgs.nixlore.dev>
In-Reply-To: <594842@nixpkgs.nixlore.dev>
References: <594842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594842/commits/1c8f33a84d63ac3b22b3f3dec5f0c889cb4beac7
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/az/azahar/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
index 8460680e4fd9..b800d78c064c 100644
--- a/pkgs/by-name/az/azahar/package.nix
+++ b/pkgs/by-name/az/azahar/package.nix
@@ -9,7 +9,7 @@
   enet,
   fetchFromGitHub,
   fmt,
-  ffmpeg_6-headless,
+  ffmpeg_7-headless,
   glslang,
   httplib,
   inih,
@@ -61,7 +61,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "azahar";
-  version = "2126.2";
+  version = "2127.1";
 
   src = fetchFromGitHub {
     owner = "azahar-emu";
@@ -70,11 +70,11 @@ stdenv.mkDerivation (finalAttrs: {
     postCheckout = ''
       git -C "$out/externals" submodule update --init \
         teakra zstd discord-rpc spirv-headers spirv-tools sirit xxHash \
-        faad2/faad2 lodepng/lodepng dds-ktx nihstro "$out/dist/compatibility_list"
+        faad2/faad2 lodepng/lodepng dds-ktx nihstro microtar "$out/dist/compatibility_list"
       echo "${finalAttrs.version}" > "$out/GIT-TAG"
       git -C "$out" rev-parse HEAD > "$out/GIT-COMMIT"
     '';
-    hash = "sha256-wgF7n2ju8rP5jphHAj+fTLjfdhSz1OVDBHGNKJFlP2E=";
+    hash = "sha256-et6TElQwa1ZJpEOc+NYsiCMcYLohmzwxicF5EJM+TUo=";
   };
 
   patches = [ ./quartzcore.patch ];
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     dynarmic
     enet
     fmt
-    ffmpeg_6-headless
+    ffmpeg_7-headless
     glslang
     httplib
     inih
@@ -198,7 +198,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Open-source 3DS emulator project based on Citra";
     homepage = "https://github.com/azahar-emu/azahar";
-    license = lib.licenses.gpl2Only;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ marcin-serwin ];
     mainProgram = "azahar";
     platforms = with lib.platforms; linux ++ darwin;
