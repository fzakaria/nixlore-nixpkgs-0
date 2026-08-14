From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] eclipse-mat: fix launch on darwin
Date: Fri, 14 Aug 2026 20:33:10 +0000
Message-ID: <552770.patch.f1617099b1ee@nixpkgs.nixlore.dev>
In-Reply-To: <552770@nixpkgs.nixlore.dev>
References: <552770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552770/commits/f1617099b1ee4ab9f302cfcb36f57fc83de74dbb
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eclipse defaults its workspace to the working directory, which in the app
bundle is the read-only store, so the app failed to start. Set the
locations and the JVM in the launcher ini, which also covers launching
from Finder.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/ec/eclipse-mat/package.nix | 29 +++++++++++++++++++------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ec/eclipse-mat/package.nix b/pkgs/by-name/ec/eclipse-mat/package.nix
index ca009a3e19b5..14d721bc959f 100644
--- a/pkgs/by-name/ec/eclipse-mat/package.nix
+++ b/pkgs/by-name/ec/eclipse-mat/package.nix
@@ -37,6 +37,16 @@ stdenvNoCC.mkDerivation (
 
     inherit (stdenvNoCC.hostPlatform) system;
     source = sources.${system} or (throw "Unsupported system: ${system}");
+
+    launcherArgs = lib.concatStringsSep "\n" [
+      "-data"
+      "@user.home/.eclipse-mat/${finalAttrs.version}/workspace"
+      "-configuration"
+      "@user.home/.eclipse-mat/${finalAttrs.version}/configuration"
+      "-vm"
+      (lib.getExe' jdk "java")
+      "-vmargs"
+    ];
   in
   {
     pname = "eclipse-mat";
@@ -69,13 +79,18 @@ stdenvNoCC.mkDerivation (
       gtk3
     ];
 
-    # Keep the .app's notarized upstream signature valid
-    dontPatchShebangs = stdenvNoCC.hostPlatform.isDarwin;
-
     # The bundle ships JNA natives for every OS, so auditTmpdir finds Linux ELF
     # objects and calls patchelf, which does not exist on Darwin.
     noAuditTmpdir = stdenvNoCC.hostPlatform.isDarwin;
 
+    # Finder launches bypass the wrapper, so the paths and the JVM go in the
+    # ini. That invalidates the bundle's resource seal but not the executable's
+    # own signature, which is all an unquarantined store path needs.
+    postPatch = lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
+      substituteInPlace MemoryAnalyzer.app/Contents/Eclipse/MemoryAnalyzer.ini \
+        --replace-fail '-vmargs' ${lib.escapeShellArg launcherArgs}
+    '';
+
     desktopItems = lib.optionals stdenvNoCC.hostPlatform.isLinux [
       (makeDesktopItem {
         name = "eclipse-mat";
@@ -99,10 +114,10 @@ stdenvNoCC.mkDerivation (
           mkdir -p $out/Applications
           cp -R MemoryAnalyzer.app $out/Applications/
 
-          makeWrapper $out/Applications/MemoryAnalyzer.app/Contents/MacOS/MemoryAnalyzer $out/bin/eclipse-mat \
-            --prefix PATH : ${lib.makeBinPath [ jdk ]} \
-            --set JAVA_HOME ${jdk.home} \
-            --add-flags "-configuration \$HOME/.eclipse-mat/${finalAttrs.version}/configuration"
+          # Not a symlink: the launcher finds its ini and startup jar relative
+          # to its own path, and fails silently when reached through one.
+          makeWrapper $out/Applications/MemoryAnalyzer.app/Contents/MacOS/MemoryAnalyzer \
+            $out/bin/eclipse-mat
 
           runHook postInstall
         ''
