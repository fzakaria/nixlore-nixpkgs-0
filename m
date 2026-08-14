From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] metals: require Java 17 or newer
Date: Fri, 14 Aug 2026 21:08:03 +0000
Message-ID: <552786.patch.2fe0012f9484@nixpkgs.nixlore.dev>
In-Reply-To: <552786@nixpkgs.nixlore.dev>
References: <552786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552786/commits/2fe0012f9484941e26cba0247590a3c45d03fc94
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its main class is class-file 61, so on an older jre it dies with
UnsupportedClassVersionError at run time. The minimum of 11 in the metals
docs is the floor for the jdk it indexes and builds against, which
metals.javaHome still selects independently of this.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/me/metals/package.nix | 32 ++++++++++++++++++------------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/me/metals/package.nix b/pkgs/by-name/me/metals/package.nix
index b676bf4bf151..b5ae05b864ab 100644
--- a/pkgs/by-name/me/metals/package.nix
+++ b/pkgs/by-name/me/metals/package.nix
@@ -21,23 +21,29 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontUnpack = true;
 
-  installPhase = ''
-    runHook preInstall
+  # metals itself is class-file 61; its own docs' minimum of 11 is the floor for
+  # the jdk it indexes and builds against, which metals.javaHome still selects.
+  installPhase =
+    assert lib.assertMsg (lib.versionAtLeast jre.version "17.0.0") ''
+      metals requires Java 17 or newer, but ${jre.name} is ${jre.version}
+    '';
+    ''
+      runHook preInstall
 
-    mkdir -p $out/bin
+      mkdir -p $out/bin
 
-    makeWrapper ${jre}/bin/java $out/bin/metals \
-      --prefix PATH : ${lib.makeBinPath [ jre ]} \
-      --set JAVA_HOME ${jre.home} \
-      --add-flags "${extraJavaOpts} -cp $CLASSPATH scala.meta.metals.Main"
+      makeWrapper ${jre}/bin/java $out/bin/metals \
+        --prefix PATH : ${lib.makeBinPath [ jre ]} \
+        --set JAVA_HOME ${jre.home} \
+        --add-flags "${extraJavaOpts} -cp $CLASSPATH scala.meta.metals.Main"
 
-    makeWrapper ${jre}/bin/java $out/bin/metals-mcp \
-      --prefix PATH : ${lib.makeBinPath [ jre ]} \
-      --set JAVA_HOME ${jre.home} \
-      --add-flags "${extraJavaOpts} -cp $CLASSPATH scala.meta.metals.McpMain"
+      makeWrapper ${jre}/bin/java $out/bin/metals-mcp \
+        --prefix PATH : ${lib.makeBinPath [ jre ]} \
+        --set JAVA_HOME ${jre.home} \
+        --add-flags "${extraJavaOpts} -cp $CLASSPATH scala.meta.metals.McpMain"
 
-    runHook postInstall
-  '';
+      runHook postInstall
+    '';
 
   passthru.updateScript = {
     command = lib.getExe (callPackage ./update.nix { });
