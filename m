From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfr: build from source
Date: Sun, 12 Apr 2026 18:17:38 +0000
Message-ID: <509333.patch.a8853705c896@nixpkgs.nixlore.dev>
In-Reply-To: <509333@nixpkgs.nixlore.dev>
References: <509333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509333/commits/a8853705c896751fcfb4be5a72670b27e6632933
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfr/package.nix | 45 ++++++++++++++++++++++-----------
 1 file changed, 30 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/cf/cfr/package.nix b/pkgs/by-name/cf/cfr/package.nix
index 348c8f7a5949..589a73fa062f 100644
--- a/pkgs/by-name/cf/cfr/package.nix
+++ b/pkgs/by-name/cf/cfr/package.nix
@@ -1,39 +1,54 @@
 {
   lib,
-  stdenv,
+  fetchFromGitHub,
+  jre_headless,
   makeWrapper,
-  fetchurl,
-  jre,
+  maven,
+  jdk11,
 }:
-
-stdenv.mkDerivation (finalAttrs: {
+maven.buildMavenPackage (finalAttrs: {
   pname = "cfr";
   version = "0.152";
 
-  src = fetchurl {
-    url = "https://www.benf.org/other/cfr/cfr_${finalAttrs.version}.jar";
-    sha256 = "sha256-9obo897Td9e8h9IWqQ6elRLfQVbnWwbGVaFmSK6HZbI=";
+  src = fetchFromGitHub {
+    owner = "leibnitz27";
+    repo = "cfr";
+    tag = finalAttrs.version;
+    hash = "sha256-bT/qlMD2aNhW9i4DEYymSbfKqtE/m1m6h5UkbFIyj4E=";
   };
 
+  # Otherwise fails, because the .git folder is stripped
+  mvnParameters = "-Dmaven.gitcommitid.skip=true";
+
+  mvnJdk = jdk11;
+
+  mvnHash = "sha256-JvmOCMmZJIeIaYkGvhwRPGK/Q1LCHSVJFRF7WIBJFDg=";
+
   nativeBuildInputs = [ makeWrapper ];
 
-  buildCommand = ''
-    jar=$out/share/java/cfr_${finalAttrs.version}.jar
-    install -Dm444 $src $jar
-    makeWrapper ${jre}/bin/java $out/bin/cfr --add-flags "-jar $jar"
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/cfr
+    install -Dm644 target/cfr-${finalAttrs.version}.jar $out/share/cfr
+
+    makeWrapper ${lib.getExe jre_headless} $out/bin/cfr \
+      --add-flags "-jar $out/share/cfr/cfr-${finalAttrs.version}.jar"
+
+    runHook postInstall
   '';
 
   meta = {
     description = "Another java decompiler";
-    mainProgram = "cfr";
     longDescription = ''
       CFR will decompile modern Java features - Java 8 lambdas (pre and post
       Java beta 103 changes), Java 7 String switches etc, but is written
       entirely in Java 6.
     '';
-    homepage = "http://www.benf.org/other/cfr/";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    homepage = "https://github.com/leibnitz27/cfr";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ letgamer ];
+    mainProgram = "cfr";
   };
 })
