From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] duckmarines: build from source
Date: Tue, 30 Dec 2025 00:32:08 +0000
Message-ID: <475186.patch.59036bfd2986@nixpkgs.nixlore.dev>
In-Reply-To: <475186@nixpkgs.nixlore.dev>
References: <475186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475186/commits/59036bfd2986fc8eba850a276eebe766dc74ef72
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/games/duckmarines/default.nix | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/games/duckmarines/default.nix b/pkgs/games/duckmarines/default.nix
index 6f733132cde0..5158b3d24188 100644
--- a/pkgs/games/duckmarines/default.nix
+++ b/pkgs/games/duckmarines/default.nix
@@ -1,11 +1,14 @@
 {
   lib,
   stdenv,
+  fetchFromGitHub,
   fetchurl,
   love,
   lua,
   makeWrapper,
   makeDesktopItem,
+  strip-nondeterminism,
+  zip,
 }:
 
 stdenv.mkDerivation rec {
@@ -27,24 +30,35 @@ stdenv.mkDerivation rec {
     categories = [ "Game" ];
   };
 
-  src = fetchurl {
-    url = "https://github.com/SimonLarsen/duckmarines/releases/download/v${version}/duckmarines-1.0c.love";
-    sha256 = "1rvgpkvi4h9zhc4fwb4knhsa789yjcx4a14fi4vqfdyybhvg5sh9";
+  src = fetchFromGitHub {
+    owner = "SimonLarsen";
+    repo = "duckmarines";
+    tag = "v${version}";
+    hash = "sha256-0WzqYbK18IL8VY7NsVONwJCI5+me5SPulfkkLCifLvY=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    strip-nondeterminism
+    zip
+  ];
   buildInputs = [
     lua
     love
   ];
 
-  dontUnpack = true;
+  buildPhase = ''
+    runHook preBuild
+    zip -9 -r duckmarines.love ./*
+    strip-nondeterminism --type zip duckmarines.love
+    runHook postBuild
+  '';
 
   installPhase = ''
     mkdir -p $out/bin
     mkdir -p $out/share/games/lovegames
 
-    cp -v ${src} $out/share/games/lovegames/duckmarines.love
+    cp -v duckmarines.love $out/share/games/lovegames/duckmarines.love
 
     makeWrapper ${love}/bin/love $out/bin/duckmarines --add-flags $out/share/games/lovegames/duckmarines.love
 
