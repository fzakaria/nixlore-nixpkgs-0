From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jython: build from source
Date: Sun, 25 Oct 2026 14:19:38 +0000
Message-ID: <578816.patch.514f28e5a205@nixpkgs.nixlore.dev>
In-Reply-To: <578816@nixpkgs.nixlore.dev>
References: <578816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578816/commits/514f28e5a205ec058b569057af297911dad6b94d
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jy/jython/package.nix | 40 ++++++++++++++++++++++--------
 1 file changed, 29 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/jy/jython/package.nix b/pkgs/by-name/jy/jython/package.nix
index b5d3ddde71bb..31dd29487ab5 100644
--- a/pkgs/by-name/jy/jython/package.nix
+++ b/pkgs/by-name/jy/jython/package.nix
@@ -1,9 +1,11 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  makeWrapper,
+  fetchFromGitHub,
+  ant,
+  jdk,
   jre,
+  makeWrapper,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -11,26 +13,42 @@ stdenv.mkDerivation (finalAttrs: {
 
   version = "2.7.4";
 
-  src = fetchurl {
-    url = "https://search.maven.org/remotecontent?filepath=org/python/jython-standalone/${finalAttrs.version}/jython-standalone-${finalAttrs.version}.jar";
-    sha256 = "sha256-H7oXae/8yLGfXhBDa8gnShWM6YhVnyV5J8JMc7sTfzw=";
+  src = fetchFromGitHub {
+    owner = "jython";
+    repo = "jython";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Ef5pabXjQlVLn+8RE5rSwmxbjr04okBN4jRDMWBMOJo=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    ant
+    jdk
+    makeWrapper
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    ant jar-standalone
 
-  dontUnpack = true;
+    runHook postBuild
+  '';
 
   installPhase = ''
-    mkdir -pv $out/bin
-    cp $src $out/jython.jar
-    makeWrapper ${jre}/bin/java $out/bin/jython --add-flags "-jar $out/jython.jar"
+    runHook preInstall
+
+    install -Dm644 dist/jython-standalone.jar $out/share/jython.jar
+
+    makeWrapper ${lib.getExe jre} $out/bin/jython \
+      --add-flags "-jar $out/share/jython.jar"
+
+    runHook postInstall
   '';
 
   meta = {
     description = "Python interpreter written in Java";
     mainProgram = "jython";
     homepage = "https://jython.org/";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.psfl;
     platforms = jre.meta.platforms;
   };
