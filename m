From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/68] avro-tools: refactor
Date: Fri, 06 Feb 2026 21:29:36 +0000
Message-ID: <487760.patch.49220e1fc8bd@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/49220e1fc8bd9138bdfffa27513753fd9cc90d25
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/av/avro-tools/package.nix | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/av/avro-tools/package.nix b/pkgs/by-name/av/avro-tools/package.nix
index b4d831af3bf4..962349c2119f 100644
--- a/pkgs/by-name/av/avro-tools/package.nix
+++ b/pkgs/by-name/av/avro-tools/package.nix
@@ -5,31 +5,29 @@
   jre,
   lib,
 }:
-let
+stdenv.mkDerivation (finalAttrs: {
   pname = "avro-tools";
   version = "1.12.0";
-in
-stdenv.mkDerivation {
-  inherit pname version;
 
   src = fetchurl {
-    url = "mirror://maven/org/apache/avro/avro-tools/${version}/${pname}-${version}.jar";
+    url = "mirror://maven/org/apache/avro/avro-tools/${finalAttrs.version}/avro-tools-${finalAttrs.version}.jar";
     sha256 = "sha256-+OTQ2UWFLcL5HDv4j33LjKvADg/ClbuS6JPlSUXggIU=";
   };
+  sourceRoot = ".";
 
-  dontUnpack = true;
+  nativeBuildInputs = [ makeWrapper ];
 
   buildInputs = [ jre ];
-  nativeBuildInputs = [ makeWrapper ];
-  sourceRoot = ".";
+
+  dontUnpack = true;
 
   installPhase = ''
     mkdir -p $out/bin
     mkdir -p $out/libexec/avro-tools
-    cp $src $out/libexec/avro-tools/${pname}.jar
+    cp $src $out/libexec/avro-tools/avro-tools.jar
 
     makeWrapper ${jre}/bin/java $out/bin/avro-tools \
-    --add-flags "-jar $out/libexec/avro-tools/${pname}.jar"
+    --add-flags "-jar $out/libexec/avro-tools/avro-tools.jar"
   '';
 
   meta = {
@@ -40,4 +38,4 @@ stdenv.mkDerivation {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ momeemt ];
   };
-}
+})
