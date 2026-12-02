From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] moonlight-qt: capture system shortcuts on darwin
Date: Wed, 02 Dec 2026 14:22:20 +0000
Message-ID: <596626.patch.93d82a9c2027@nixpkgs.nixlore.dev>
In-Reply-To: <596626@nixpkgs.nixlore.dev>
References: <596626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596626/commits/93d82a9c20273a4f9a74622737c5dd0301e52ca4
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moonlight-qt/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/moonlight-qt/package.nix b/pkgs/by-name/mo/moonlight-qt/package.nix
index 8a2a8b8c22b1..14bc894a2472 100644
--- a/pkgs/by-name/mo/moonlight-qt/package.nix
+++ b/pkgs/by-name/mo/moonlight-qt/package.nix
@@ -7,6 +7,7 @@
   vulkan-headers,
   SDL2,
   SDL2_ttf,
+  sdl3,
   ffmpeg,
   libopus,
   libplacebo,
@@ -22,6 +23,15 @@
   nix-update-script,
 }:
 
+let
+  # matches upstream, so capturing the keyboard also captures system shortcuts
+  SDL2' =
+    if stdenv.hostPlatform.isDarwin then
+      SDL2.override { sdl3 = sdl3.override { extraDefines.SDL_MAC_NO_SANDBOX = "1"; }; }
+    else
+      SDL2;
+  SDL2_ttf' = SDL2_ttf.override { SDL2 = SDL2'; };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "moonlight-qt";
   version = "6.2.0";
@@ -48,8 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    SDL2
-    SDL2_ttf
+    SDL2'
+    SDL2_ttf'
     ffmpeg
     libopus
     libplacebo
