From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] frostwire-bin: switch to finalAttrs, add strictDeps and structuredAttrs, replace-fail
Date: Thu, 11 Jun 2026 15:03:18 +0000
Message-ID: <530762.patch.7a05d33d8be0@nixpkgs.nixlore.dev>
In-Reply-To: <530762@nixpkgs.nixlore.dev>
References: <530762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530762/commits/7a05d33d8be0f35335c24cbcbe7dcb7b56e2fed3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 .../p2p/frostwire/frostwire-bin.nix           | 49 +++++++++++++------
 1 file changed, 34 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/networking/p2p/frostwire/frostwire-bin.nix b/pkgs/applications/networking/p2p/frostwire/frostwire-bin.nix
index 168a9525ae60..e9a99b4f7c34 100644
--- a/pkgs/applications/networking/p2p/frostwire/frostwire-bin.nix
+++ b/pkgs/applications/networking/p2p/frostwire/frostwire-bin.nix
@@ -4,36 +4,55 @@
   fetchurl,
   jre,
   makeWrapper,
+  autoPatchelfHook,
+  zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   version = "6.13.3";
   pname = "frostwire";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
-    url = "https://github.com/frostwire/frostwire/releases/download/frostwire-desktop-${version}-build-322/frostwire-${version}.amd64.tar.gz";
+    url = "https://github.com/frostwire/frostwire/releases/download/frostwire-desktop-${finalAttrs.version}-build-322/frostwire-${finalAttrs.version}.amd64.tar.gz";
     hash = "sha256-wRT8Oo+niOFBpEnq3pgjO9jpagZMgSE44V9RBYnGwig=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+    zlib
+  ];
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share/java
-    mv $(ls */*.jar) $out/share/java
+    mkdir -p $out/bin $out/share/frostwire $out/share/applications
 
-    makeWrapper $out/share/java/frostwire $out/bin/frostwire \
-      --prefix PATH : ${jre}/bin \
-      --prefix LD_LIBRARY_PATH : $out/share/java \
-      --set JAVA_HOME "${jre}"
+    cp -r * $out/share/frostwire/
+
+    rm -rf $out/share/frostwire/jre
 
-    substituteInPlace $out/share/java/frostwire \
-      --replace "export JAVA_PROGRAM_DIR=/usr/lib/frostwire/jre/bin" \
-        "export JAVA_PROGRAM_DIR=${jre}/bin/"
+    mv $out/share/frostwire/frostwire.desktop $out/share/applications/
+    substituteInPlace $out/share/applications/frostwire.desktop \
+      --replace-fail "Exec=/usr/bin/frostwire %U" "Exec=$out/bin/frostwire %U" \
+      --replace-fail "Icon=frostwire" "Icon=$out/share/frostwire/frostwire.png"
 
-    substituteInPlace $out/share/java/frostwire.desktop \
-      --replace "Exec=/usr/bin/frostwire %U" "Exec=${placeholder "out"}/bin/frostwire %U"
+    substituteInPlace $out/share/frostwire/frostwire \
+      --replace-fail "export JAVA_PROGRAM_DIR=/usr/lib/frostwire/jre/bin" "export JAVA_PROGRAM_DIR=${jre}/bin"
+
+    patchShebangs $out/share/frostwire/frostwire
+
+    makeWrapper $out/share/frostwire/frostwire $out/bin/frostwire \
+      --prefix PATH : ${jre}/bin \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}:$out/share/frostwire" \
+      --set JAVA_HOME "${jre}"
 
     runHook postInstall
   '';
@@ -50,4 +69,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ gavin ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
