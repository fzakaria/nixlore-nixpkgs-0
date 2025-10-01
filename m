From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] _90secondportraits: build from source
Date: Wed, 01 Oct 2025 17:30:09 +0000
Message-ID: <447789.patch.0a38c9f51497@nixpkgs.nixlore.dev>
In-Reply-To: <447789@nixpkgs.nixlore.dev>
References: <447789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447789/commits/0a38c9f514973a7b51ee82669e314702f32de20e
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/games/90secondportraits/default.nix | 27 ++++++++++++++++++------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/pkgs/games/90secondportraits/default.nix b/pkgs/games/90secondportraits/default.nix
index 3d0f95f304a8..96d12f818f31 100644
--- a/pkgs/games/90secondportraits/default.nix
+++ b/pkgs/games/90secondportraits/default.nix
@@ -1,11 +1,14 @@
 {
   lib,
   stdenv,
+  fetchFromGitHub,
   fetchurl,
   love,
   makeWrapper,
   makeDesktopItem,
   copyDesktopItems,
+  strip-nondeterminism,
+  zip,
 }:
 
 let
@@ -33,23 +36,33 @@ stdenv.mkDerivation rec {
   inherit pname desktopItems;
   version = "1.01b";
 
-  src = fetchurl {
-    url = "https://github.com/SimonLarsen/90-Second-Portraits/releases/download/${version}/${pname}-${version}.love";
-    sha256 = "0jj3k953r6vb02212gqcgqpb4ima87gnqgls43jmylxq2mcm33h5";
+  src = fetchFromGitHub {
+    owner = "SimonLarsen";
+    repo = "90-Second-Portraits";
+    tag = version;
+    hash = "sha256-xxgB8Aw7QTK9lPus7Q4E7iP2/rRfCwwiYbk5NqzujHI=";
+    fetchSubmodules = true;
   };
 
   nativeBuildInputs = [
     makeWrapper
     copyDesktopItems
+    strip-nondeterminism
+    zip
   ];
 
-  dontUnpack = true;
+  buildPhase = ''
+    runHook preBuild
+    zip -9 -r 90secondportraits.love ./*
+    strip-nondeterminism --type zip 90secondportraits.love
+    runHook postBuild
+  '';
 
   installPhase = ''
     runHook preInstall
-    install -Dm444 $src $out/share/games/lovegames/${pname}.love
-    makeWrapper ${love}/bin/love $out/bin/${pname} \
-      --add-flags $out/share/games/lovegames/${pname}.love
+    install -Dm444 90secondportraits.love $out/share/games/lovegames/90secondportraits.love
+    makeWrapper ${love}/bin/love $out/bin/90secondportraits \
+      --add-flags $out/share/games/lovegames/90secondportraits.love
     runHook postInstall
   '';
 
