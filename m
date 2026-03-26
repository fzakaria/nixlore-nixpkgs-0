From: "Fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bombsquad: 1.7.37 -> 1.7.62
Date: Thu, 26 Mar 2026 18:46:02 +0000
Message-ID: <503820.patch.76b39a07651f@nixpkgs.nixlore.dev>
In-Reply-To: <503820@nixpkgs.nixlore.dev>
References: <503820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503820/commits/76b39a07651f5e002936ec4bf964099bea1e7231
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bombsquad/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bo/bombsquad/package.nix b/pkgs/by-name/bo/bombsquad/package.nix
index 054f1b11d491..f3c4630a40d1 100644
--- a/pkgs/by-name/bo/bombsquad/package.nix
+++ b/pkgs/by-name/bo/bombsquad/package.nix
@@ -2,9 +2,11 @@
   lib,
   stdenv,
   fetchurl,
-  python312,
+  python313,
   SDL2,
   libvorbis,
+  pango,
+  cairo,
   openal,
   curl,
   gnugrep,
@@ -22,7 +24,7 @@ let
     {
       x86_64-linux = {
         name = "BombSquad_Linux_x86_64";
-        hash = "sha256-ICjaNZSCUbslB5pELbI4e+1zXWrZzkCkv69jLRx4dr0=";
+        hash = "sha256-r7A89FR2QFOaGT7dcJJOrkSpiw/7kC1VrZt7BjKXqqk=";
       };
       aarch-64-linux = {
         name = "BombSquad_Linux_Arm64";
@@ -35,14 +37,13 @@ let
     url = "https://files.ballistica.net/bombsquad/promo/BombSquadIcon.png";
     hash = "sha256-MfOvjVmjhLejrJmdLo/goAM9DTGubnYGhlN6uF2GugA=";
   };
-
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "bombsquad";
-  version = "1.7.37";
+  version = "1.7.62";
 
   src = fetchurl {
-    url = "https://web.archive.org/web/20240825230506if_/https://files.ballistica.net/bombsquad/builds/${archive.name}_${finalAttrs.version}.tar.gz";
+    url = "https://web.archive.org/web/20260326183600/https://files.ballistica.net/bombsquad/builds/${archive.name}_${finalAttrs.version}.tar.gz";
     inherit (archive) hash;
   };
 
@@ -53,7 +54,9 @@ stdenv.mkDerivation (finalAttrs: {
     libgcc
     libvorbis
     openal
-    python312
+    python313
+    pango
+    cairo
   ];
 
   nativeBuildInputs = [
