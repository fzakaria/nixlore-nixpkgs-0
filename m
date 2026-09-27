From: "shinbunbun" <34409044+shinbunbun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] copybara: use jdk25_headless, add versionCheckHook
Date: Sun, 27 Sep 2026 03:17:02 +0000
Message-ID: <567325.patch.bec18912eb46@nixpkgs.nixlore.dev>
In-Reply-To: <567325@nixpkgs.nixlore.dev>
References: <567325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567325/commits/bec18912eb46f5f533c5a7bfe88a0ac20557aea6
X-GitHub-Login: shinbunbun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since v20260824, upstream builds copybara_deploy.jar with class file
version 69 (Java 25), but the wrapper still launched it with
jdk21_headless. The package has been failing at startup since the
update to 20260831:

  java.lang.UnsupportedClassVersionError: com/google/copybara/Main has
  been compiled by a more recent version of the Java Runtime (class
  file version 69.0), this version of the Java Runtime only recognizes
  class file versions up to 65.0

Switch to jdk25_headless and add versionCheckHook so that a future
jar/JDK mismatch fails the build instead of producing a broken
package. copybara creates a log directory under the JVM's user.home
at startup, which comes from the passwd entry rather than $HOME. On
darwin that is /var/empty, so skip the check there.

The wrapper references java by store path, so drop the JDK from
buildInputs. Since the package can only run where the JDK is
available, take meta.platforms from jdk25_headless instead of
lib.platforms.all.

Also add myself as a maintainer.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/co/copybara/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/co/copybara/package.nix b/pkgs/by-name/co/copybara/package.nix
index 26eff83c1435..77ba28ff559a 100644
--- a/pkgs/by-name/co/copybara/package.nix
+++ b/pkgs/by-name/co/copybara/package.nix
@@ -2,13 +2,14 @@
   lib,
   stdenv,
   fetchurl,
-  jdk21_headless,
+  jdk25_headless,
   makeWrapper,
   git,
   gnused,
   gnugrep,
   gawk,
   which,
+  versionCheckHook,
   nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -24,10 +25,6 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
-  buildInputs = [
-    jdk21_headless
-  ];
-
   runtimeDeps = [
     git
     gnused
@@ -45,13 +42,17 @@ stdenv.mkDerivation (finalAttrs: {
     cp $src $out/share/java/copybara.jar
 
     mkdir -p $out/bin
-    makeWrapper ${jdk21_headless}/bin/java $out/bin/copybara \
+    makeWrapper ${jdk25_headless}/bin/java $out/bin/copybara \
       --add-flags "-jar $out/share/java/copybara.jar" \
       --prefix PATH : ${lib.makeBinPath finalAttrs.runtimeDeps}
 
     runHook postInstall
   '';
 
+  doInstallCheck = !stdenv.hostPlatform.isDarwin;
+  versionCheckProgramArg = "version";
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
@@ -69,8 +70,8 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/google/copybara";
     changelog = "https://github.com/google/copybara/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
-    maintainers = [ ];
-    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ shinbunbun ];
+    inherit (jdk25_headless.meta) platforms;
     mainProgram = "copybara";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
   };
