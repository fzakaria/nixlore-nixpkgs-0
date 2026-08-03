From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] switchfin: use bundled tweeny
Date: Mon, 03 Aug 2026 09:02:46 +0000
Message-ID: <548731.patch.0d167eca7b44@nixpkgs.nixlore.dev>
In-Reply-To: <548731@nixpkgs.nixlore.dev>
References: <548731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548731/commits/0d167eca7b446188612a9e8f1c6b709378a660af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/dragonflylee/switchfin/issues/242
---
 pkgs/by-name/sw/switchfin/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/switchfin/package.nix b/pkgs/by-name/sw/switchfin/package.nix
index 0cb4bf667030..8432728ea63d 100644
--- a/pkgs/by-name/sw/switchfin/package.nix
+++ b/pkgs/by-name/sw/switchfin/package.nix
@@ -41,7 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     mpv
     SDL2
     tinyxml-2
-    tweeny
   ];
 
   cmakeFlags = [
@@ -55,7 +54,9 @@ stdenv.mkDerivation (finalAttrs: {
     "-DUSE_SYSTEM_FMT=ON"
     "-DUSE_SYSTEM_SDL2=ON"
     "-DUSE_SYSTEM_TINYXML2=ON"
-    "-DUSE_SYSTEM_TWEENY=ON"
+    # Should be enabled in the next release, see:
+    # https://github.com/dragonflylee/switchfin/issues/242
+    "-DUSE_SYSTEM_TWEENY=OFF"
   ];
 
   meta = {
