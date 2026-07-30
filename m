From: "Justin !" <just1602@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-java-format: use `finalAttrs` instead of `rec`
Date: Thu, 30 Jul 2026 18:12:27 +0000
Message-ID: <547478.patch.ea3fd0a5632a@nixpkgs.nixlore.dev>
In-Reply-To: <547478@nixpkgs.nixlore.dev>
References: <547478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547478/commits/ea3fd0a5632ae81b0a4a871021b1475b07b4cdb1
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-java-format/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/go/google-java-format/package.nix b/pkgs/by-name/go/google-java-format/package.nix
index f4f0ac8f918c..8d276be81072 100644
--- a/pkgs/by-name/go/google-java-format/package.nix
+++ b/pkgs/by-name/go/google-java-format/package.nix
@@ -6,13 +6,14 @@
   makeWrapper,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "google-java-format";
   version = "1.36.0";
+  __structuredAttrs = true;
 
   src = fetchurl {
-    url = "https://github.com/google/google-java-format/releases/download/v${version}/google-java-format-${version}-all-deps.jar";
     sha256 = "sha256-I2lt4F3SDYXBRJyN6fJBkDB5lQj1NWVw6Xn3+W5Z2NY=";
+    url = "https://github.com/google/google-java-format/releases/download/v${finalAttrs.version}/google-java-format-${finalAttrs.version}-all-deps.jar";
   };
 
   dontUnpack = true;
@@ -23,17 +24,17 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/{bin,share/${pname}}
-    install -D ${src} $out/share/${pname}/google-java-format-${version}-all-deps.jar
+    mkdir -p $out/{bin,share/${finalAttrs.pname}}
+    install -D ${finalAttrs.src} $out/share/${finalAttrs.pname}/google-java-format-${finalAttrs.version}-all-deps.jar
 
-    makeWrapper ${jre}/bin/java $out/bin/${pname} \
-      --argv0 ${pname} \
+    makeWrapper ${jre}/bin/java $out/bin/${finalAttrs.pname} \
+      --argv0 ${finalAttrs.pname} \
       --add-flags "--add-exports jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED" \
       --add-flags "--add-exports jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED" \
       --add-flags "--add-exports jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED" \
       --add-flags "--add-exports jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED" \
       --add-flags "--add-exports jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED" \
-      --add-flags "-jar $out/share/${pname}/google-java-format-${version}-all-deps.jar"
+      --add-flags "-jar $out/share/${finalAttrs.pname}/google-java-format-${finalAttrs.version}-all-deps.jar"
 
     runHook postInstall
   '';
@@ -50,4 +51,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.all;
     mainProgram = "google-java-format";
   };
-}
+})
