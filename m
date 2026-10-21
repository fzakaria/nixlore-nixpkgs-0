From: =?utf-8?q?Miguel_Madrid-Menc=C3=ADa?= <miguel.madrid.mencia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cytoscape: modernize the expression
Date: Wed, 21 Oct 2026 16:46:15 +0000
Message-ID: <576918.patch.044ad951f9cb@nixpkgs.nixlore.dev>
In-Reply-To: <576918@nixpkgs.nixlore.dev>
References: <576918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576918/commits/044ad951f9cbde116a603a50bd55105fe6317472
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use the SRI hash attribute instead of the legacy sha256 spelling
- use jdk17, the current name behind the openjdk17 alias
- set strictDeps = true (build verified with properly separated
  native/host deps)
- call runHook pre/postInstall in the custom installPhase, so
  downstream overrideAttrs hooks keep working
- prefer an https homepage
- add a nix-update-script so the package can be bumped automatically

Assisted-by: opencode (qwen3.8-flash)
---
 pkgs/by-name/cy/cytoscape/package.nix | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cy/cytoscape/package.nix b/pkgs/by-name/cy/cytoscape/package.nix
index f8ea612de648..15c4b9656994 100644
--- a/pkgs/by-name/cy/cytoscape/package.nix
+++ b/pkgs/by-name/cy/cytoscape/package.nix
@@ -6,14 +6,15 @@
   gdk-pixbuf,
   glib,
   gtk3,
+  jdk17,
   lib,
   libglvnd,
   libx11,
   libxtst,
   libxxf86vm,
   makeWrapper,
+  nix-update-script,
   ocl-icd,
-  openjdk17,
   pango,
   replaceVars,
   stdenv,
@@ -44,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/cytoscape/cytoscape/releases/download/${finalAttrs.version}/cytoscape-unix-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-g5ViPcLhbyGQB1SIJZRwsniKO7+I3ieiYK00O44eo5s=";
+    hash = "sha256-g5ViPcLhbyGQB1SIJZRwsniKO7+I3ieiYK00O44eo5s=";
   };
 
   patches = [
@@ -58,25 +59,33 @@ stdenv.mkDerivation (finalAttrs: {
     ./runstate-to-homedir.patch
   ];
 
+  strictDeps = true;
+
   nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ openjdk17 ] ++ runtimeLibs;
+  buildInputs = [ jdk17 ] ++ runtimeLibs;
 
   installPhase = ''
-    mkdir -pv $out/{share,bin}
-    cp -Rv * $out/share/
+    runHook preInstall
+
+    mkdir -p $out/{share,bin}
+    cp -R * $out/share/
 
     ln -s $out/share/cytoscape.sh $out/bin/cytoscape
 
     wrapProgram $out/share/cytoscape.sh \
-      --set JAVA_HOME "${openjdk17}" \
-      --set JAVA  "${openjdk17}/bin/java" \
+      --set JAVA_HOME "${jdk17}" \
+      --set JAVA  "${jdk17}/bin/java" \
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}"
 
     chmod +x $out/bin/cytoscape
+
+    runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
-    homepage = "http://www.cytoscape.org";
+    homepage = "https://cytoscape.org";
     description = "General platform for complex network analysis and visualization";
     mainProgram = "cytoscape";
     license = lib.licenses.lgpl21;
