From: "airone01" <airone01@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ant: build from source
Date: Sat, 16 May 2026 22:21:31 +0000
Message-ID: <521111.patch.758bea7395dd@nixpkgs.nixlore.dev>
In-Reply-To: <521111@nixpkgs.nixlore.dev>
References: <521111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521111/commits/758bea7395dd01e771a3a824d8df03662d717a38
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ant/package.nix | 31 ++++++++++++++++++++++++-------
 1 file changed, 24 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/an/ant/package.nix b/pkgs/by-name/an/ant/package.nix
index a175bb2c6628..eee0e7a89f33 100644
--- a/pkgs/by-name/an/ant/package.nix
+++ b/pkgs/by-name/an/ant/package.nix
@@ -5,22 +5,35 @@
   coreutils,
   makeWrapper,
   gitUpdater,
+  ant-bootstrap,
+  jdk,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "ant";
   version = "1.10.17";
 
-  nativeBuildInputs = [ makeWrapper ];
-
   src = fetchurl {
-    url = "mirror://apache/ant/binaries/apache-ant-${finalAttrs.version}-bin.tar.bz2";
-    hash = "sha256-UhD8nXfpa/X0Y5KH8pgm2oXlSlQuCkCUY7FkK8PKruc=";
+    url = "mirror://apache/ant/source/apache-ant-${finalAttrs.version}-src.tar.bz2";
+    hash = "sha256-WPU+khKoAFW/FOknicf1BCBqs1uLw5dfo7cocg2A79c=";
   };
 
+  nativeBuildInputs = [
+    makeWrapper
+    ant-bootstrap
+    jdk
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    ant dist -Djavadoc.notrequired=true
+    runHook postBuild
+  '';
+
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin $out/share/ant
-    mv * $out/share/ant/
+    # ant dist puts the distribution in apache-ant-${finalAttrs.version}/ directory
+    cp -r apache-ant-${finalAttrs.version}/* $out/share/ant/
 
     # Get rid of the manual (35 MiB).  Maybe we should put this in a
     # separate output.  Keep the antRun script since it's vanilla sh
@@ -77,6 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     EOF
 
     chmod +x $out/bin/ant
+    runHook postInstall
   '';
 
   passthru = {
@@ -113,7 +127,10 @@ stdenv.mkDerivation (finalAttrs: {
       by an object that implements a particular Task interface.
     '';
 
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    sourceProvenance = with lib.sourceTypes; [
+      # Ant source comes with prebuilt JUnit jars
+      binaryBytecode
+    ];
     license = lib.licenses.asl20;
     teams = [ lib.teams.java ];
     platforms = lib.platforms.all;
