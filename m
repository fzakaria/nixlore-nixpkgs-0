From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mrrescue: build from source
Date: Wed, 01 Oct 2025 18:25:05 +0000
Message-ID: <447801.patch.c19ad0abc010@nixpkgs.nixlore.dev>
In-Reply-To: <447801@nixpkgs.nixlore.dev>
References: <447801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447801/commits/c19ad0abc01013cc080880b17de1b526e65d18b7
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/games/mrrescue/default.nix | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/mrrescue/default.nix b/pkgs/games/mrrescue/default.nix
index c42364f0d71d..77212984874b 100644
--- a/pkgs/games/mrrescue/default.nix
+++ b/pkgs/games/mrrescue/default.nix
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
 
 let
@@ -32,24 +35,33 @@ in
 stdenv.mkDerivation {
   name = "${pname}-${version}";
 
-  src = fetchurl {
-    url = "https://github.com/SimonLarsen/${pname}/releases/download/v${version}/${pname}-${version}.love";
-    sha256 = "0kzahxrgpb4vsk9yavy7f8nc34d62d1jqjrpsxslmy9ywax4yfpi";
+  src = fetchFromGitHub {
+    owner = "SimonLarsen";
+    repo = "mrrescue";
+    tag = "v${version}";
+    hash = "sha256-/g4SzaI1tSJZg1wW0onQwLMMam5v8PvM45tqP2FxZCA=";
   };
 
   nativeBuildInputs = [
     lua
     love
     makeWrapper
+    strip-nondeterminism
+    zip
   ];
 
-  dontUnpack = true;
+  buildPhase = ''
+    runHook preBuild
+    zip -9 -r mrrescue.love ./*
+    strip-nondeterminism --type zip mrrescue.love
+    runHook postBuild
+  '';
 
   installPhase = ''
     mkdir -p $out/bin
     mkdir -p $out/share/games/lovegames
 
-    cp -v $src $out/share/games/lovegames/${pname}.love
+    cp -v mrrescue.love $out/share/games/lovegames/${pname}.love
 
     makeWrapper ${love}/bin/love $out/bin/${pname} --add-flags $out/share/games/lovegames/${pname}.love
 
