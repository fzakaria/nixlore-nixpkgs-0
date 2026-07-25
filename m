From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onscripter: replace smpeg with smpeg2
Date: Sat, 25 Jul 2026 13:58:43 +0000
Message-ID: <545616.patch.fafa81e6225a@nixpkgs.nixlore.dev>
In-Reply-To: <545616@nixpkgs.nixlore.dev>
References: <545616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545616/commits/fafa81e6225a0e3fabfeff4ca4e6302e0d773d2a
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onscripter/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/on/onscripter/package.nix b/pkgs/by-name/on/onscripter/package.nix
index fdf5f537ed31..8f4e159e1946 100644
--- a/pkgs/by-name/on/onscripter/package.nix
+++ b/pkgs/by-name/on/onscripter/package.nix
@@ -14,7 +14,7 @@
   libvorbis,
   lua5_1,
   runCommand,
-  smpeg,
+  smpeg2,
   stdenv,
 }:
 
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
       let
         commands = [
           "${lib.getDev SDL}/bin/sdl-config"
-          "${lib.getDev smpeg}/bin/smpeg-config"
+          "${lib.getDev smpeg2}/bin/smpeg2-config"
         ]
         ++ lib.optionals isDarwin [
           "${lib.getDev freetype}/bin/freetype-config"
@@ -62,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
       runCommand "onscripter-host-deps" { } ''
         mkdir -p $out/bin
         ln -s ${lib.escapeShellArgs commands} $out/bin
+        ln -s $out/bin/smpeg{2,}-config
       ''
     )
   ];
@@ -77,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     libvorbis
     lua5_1
-    smpeg
+    smpeg2
   ]
   ++ (if isDarwin then [ freetype ] else [ fontconfig ]);
 
