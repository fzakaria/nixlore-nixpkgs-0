From: "Maxim Schuwalow" <maxim.schuwalow@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metals: set required vm options
Date: Sat, 03 Oct 2026 01:43:44 +0000
Message-ID: <569638.patch.24b653b01f26@nixpkgs.nixlore.dev>
In-Reply-To: <569638@nixpkgs.nixlore.dev>
References: <569638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569638/commits/24b653b01f2690a315898fae28b7f16c7222aece
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metals/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/metals/package.nix b/pkgs/by-name/me/metals/package.nix
index 58a3d94c1f0d..c25e2e27b343 100644
--- a/pkgs/by-name/me/metals/package.nix
+++ b/pkgs/by-name/me/metals/package.nix
@@ -7,6 +7,7 @@
   setJavaClassPath,
   callPackage,
   testers,
+  unzip,
   extraJavaOpts ? "-XX:+UseG1GC -XX:+UseStringDeduplication -Xss4m -Xms100m",
 }:
 
@@ -17,6 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     makeWrapper
     setJavaClassPath
+    unzip
   ];
   buildInputs = [ finalAttrs.passthru.deps ];
 
@@ -33,15 +35,17 @@ stdenv.mkDerivation (finalAttrs: {
 
       mkdir -p $out/bin
 
+      requiredVmOpts=$(unzip -p ${finalAttrs.passthru.deps}/share/java/metals_2.13-${finalAttrs.version}.jar META-INF/metals-required-vm-options.txt | tr '\n' ' ')
+
       makeWrapper ${jre}/bin/java $out/bin/metals \
         --prefix PATH : ${lib.makeBinPath [ jre ]} \
         --set JAVA_HOME ${jre.home} \
-        --add-flags "${extraJavaOpts} -cp $CLASSPATH scala.meta.metals.Main"
+        --add-flags "${extraJavaOpts} $requiredVmOpts -cp $CLASSPATH scala.meta.metals.Main"
 
       makeWrapper ${jre}/bin/java $out/bin/metals-mcp \
         --prefix PATH : ${lib.makeBinPath [ jre ]} \
         --set JAVA_HOME ${jre.home} \
-        --add-flags "${extraJavaOpts} -cp $CLASSPATH scala.meta.metals.McpMain"
+        --add-flags "${extraJavaOpts} $requiredVmOpts -cp $CLASSPATH scala.meta.metals.McpMain"
 
       runHook postInstall
     '';
