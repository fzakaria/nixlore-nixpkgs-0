From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] qoi: use default Makefile instead of custom buildPhase
Date: Sat, 03 Jan 2026 11:39:44 +0000
Message-ID: <476559.patch.c56727f63a4a@nixpkgs.nixlore.dev>
In-Reply-To: <476559@nixpkgs.nixlore.dev>
References: <476559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476559/commits/c56727f63a4aa0cb362a8eb51aa4c651987a7883
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/qo/qoi/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/qo/qoi/package.nix b/pkgs/by-name/qo/qoi/package.nix
index a95fd712eb1d..8d28b7406898 100644
--- a/pkgs/by-name/qo/qoi/package.nix
+++ b/pkgs/by-name/qo/qoi/package.nix
@@ -1,6 +1,7 @@
 {
   fetchFromGitHub,
   lib,
+  libpng,
   stb,
   stdenv,
 }:
@@ -21,15 +22,10 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  nativeBuildInputs = [ stb ];
+  strictDeps = true;
+  enableParalleBuilding = true;
 
-  buildPhase = ''
-    runHook preBuild
-
-    make CFLAGS_CONV="-I${stb}/include/stb -O3" qoiconv
-
-    runHook postBuild
-  '';
+  buildInputs = [ libpng ];
 
   installPhase = ''
     runHook preInstall
@@ -45,6 +41,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  makeFlags = [
+    "CFLAGS=-I${lib.getDev stb}/include/stb"
+  ];
+
   meta = {
     description = "'Quite OK Image Format' for fast, lossless image compression";
     mainProgram = "qoiconv";
