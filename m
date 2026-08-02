From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jpmml-evaluator: fix build
Date: Sun, 02 Aug 2026 11:13:00 +0000
Message-ID: <548390.patch.73c8af72fa0e@nixpkgs.nixlore.dev>
In-Reply-To: <548390@nixpkgs.nixlore.dev>
References: <548390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548390/commits/73c8af72fa0e3bcd892fe18eca9208215db292c3
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jpmml-evaluator/package.nix | 42 ++++++++++++++-------
 1 file changed, 28 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/jp/jpmml-evaluator/package.nix b/pkgs/by-name/jp/jpmml-evaluator/package.nix
index 3ca614f03a80..9436fcc34834 100644
--- a/pkgs/by-name/jp/jpmml-evaluator/package.nix
+++ b/pkgs/by-name/jp/jpmml-evaluator/package.nix
@@ -7,23 +7,37 @@
   nix-update-script,
 }:
 
-let
+maven.buildMavenPackage (finalAttrs: {
   pname = "jpmml-evaluator";
   version = "1.7.7";
-in
-maven.buildMavenPackage {
-  inherit pname version;
+
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jpmml";
     repo = "jpmml-evaluator";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-DtI/cHmiKVH0IAp3mWJr2sDDjAzM5d9/cBx4KJm74WM=";
   };
 
-  mvnHash = "sha256-PBkRDMPF/btYROGs4bl71wl2em05N6T2Klf1qFZLHDI=";
+  # Upstream's pom.xml declares commons-math3 and guava as open Maven version
+  # ranges ("[3.1, 3.6.1]", "[19.0, 33.5.0-jre]"), which forces Maven to
+  # query Central's maven-metadata.xml at resolve time to pick the highest
+  # matching version — a live network lookup that produces different results
+  # across machines/times, causing mvnHash drift. Pin them to the exact
+  # upper-bound versions the ranges resolve to today.
+  postPatch = ''
+    substituteInPlace pom.xml \
+      --replace-fail \
+        '<commons-math3.version>[3.1, 3.6.1]</commons-math3.version>' \
+        '<commons-math3.version>3.6.1</commons-math3.version>' \
+      --replace-fail \
+        '<guava.version>[19.0, 33.5.0-jre]</guava.version>' \
+        '<guava.version>33.5.0-jre</guava.version>'
+  '';
+
+  mvnHash = "sha256-xnFwQGjLEX59zeYKX+R7+F9hRRmRXtkP6Xw2hRi6Jbc=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
@@ -35,7 +49,7 @@ maven.buildMavenPackage {
     mkdir -p $out/share/java $out/bin
     cp pmml-evaluator-example/target/pmml-evaluator-example-executable-*.jar $out/share/java/jpmml-evaluator.jar
 
-    makeBinaryWrapper ${jre_headless}/bin/java $out/bin/jpmml-evaluator \
+    makeBinaryWrapper ${lib.getExe jre_headless} $out/bin/jpmml-evaluator \
       --add-flags "-jar $out/share/java/jpmml-evaluator.jar"
 
     runHook postInstall
@@ -43,14 +57,14 @@ maven.buildMavenPackage {
 
   passthru.updateScript = nix-update-script { };
 
-  meta = {
+  meta = with lib; {
     description = "Java Evaluator API for PMML";
     homepage = "https://github.com/jpmml/jpmml-evaluator";
-    changelog = "https://github.com/jpmml/jpmml-evaluator/releases/tag/${version}";
-    license = lib.licenses.agpl3Only;
-    maintainers = [ lib.maintainers.b-rodrigues ];
+    changelog = "https://github.com/jpmml/jpmml-evaluator/releases/tag/${finalAttrs.version}";
+    license = licenses.agpl3Only;
+    maintainers = [ maintainers.b-rodrigues ];
     mainProgram = "jpmml-evaluator";
-    platforms = lib.platforms.all;
-    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    platforms = platforms.all;
+    sourceProvenance = with sourceTypes; [ fromSource ];
   };
-}
+})
