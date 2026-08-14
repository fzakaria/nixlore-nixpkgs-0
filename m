From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] mill: require Java 17 or newer
Date: Fri, 14 Aug 2026 21:09:08 +0000
Message-ID: <552787.patch.142941fdcf87@nixpkgs.nixlore.dev>
In-Reply-To: <552787@nixpkgs.nixlore.dev>
References: <552787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552787/commits/142941fdcf873189b43cf8fe075b06401411f212
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The daemon mill starts is Java 17 bytecode. Upstream saying it "supports
every JVM version from 11 onward" is about the JVMs a build may target,
not the one mill itself runs on.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/mi/mill/package.nix | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mi/mill/package.nix b/pkgs/by-name/mi/mill/package.nix
index 086d7a829ed4..07ffca752226 100644
--- a/pkgs/by-name/mi/mill/package.nix
+++ b/pkgs/by-name/mi/mill/package.nix
@@ -62,17 +62,23 @@ stdenvNoCC.mkDerivation rec {
   # this is mostly downloading a pre-built artifact
   preferLocalBuild = true;
 
-  installPhase = ''
-    runHook preInstall
+  # the daemon mill starts is Java 17 bytecode; upstream's "every JVM from 11
+  # onward" is about the JVMs a build may target, not the one mill runs on
+  installPhase =
+    assert lib.assertMsg (lib.versionAtLeast jre.version "17.0.0") ''
+      mill requires Java 17 or newer, but ${jre.name} is ${jre.version}
+    '';
+    ''
+      runHook preInstall
 
-    install -Dm 555 $src $out/bin/.mill-wrapped
-    # can't use wrapProgram because it sets --argv0
-    makeWrapper $out/bin/.mill-wrapped $out/bin/mill \
-      --prefix PATH : "${lib.makeBinPath [ jre ]}" \
-      --set JAVA_HOME "${jre.home}"
+      install -Dm 555 $src $out/bin/.mill-wrapped
+      # can't use wrapProgram because it sets --argv0
+      makeWrapper $out/bin/.mill-wrapped $out/bin/mill \
+        --prefix PATH : "${lib.makeBinPath [ jre ]}" \
+        --set JAVA_HOME "${jre.home}"
 
-    runHook postInstall
-  '';
+      runHook postInstall
+    '';
 
   passthru.updateScript = {
     command = lib.getExe (writeShellApplication {
