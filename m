From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] vatprism: 0.3.5 -> 0.3.6
Date: Wed, 10 Dec 2025 00:54:59 +0000
Message-ID: <469452.patch.a6b383fec2e6@nixpkgs.nixlore.dev>
In-Reply-To: <469452@nixpkgs.nixlore.dev>
References: <469452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469452/commits/a6b383fec2e676082e8b8f2282329387b9eeeed3
X-GitHub-Login: lafoush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/marvk/vatprism/compare/refs/tags/v0.3.5...refs/tags/v0.3.6
https://github.com/marvk/vatprism/raw/refs/tags/v0.3.6/CHANGELOG.md
https://github.com/marvk/vatprism/releases/tag/v0.3.6
(cherry picked from commit aa39bb3bf8813ed97314564dba10c8feb23481b9)
---
 pkgs/by-name/va/vatprism/package.nix | 31 +++++++++++++++++++++-------
 1 file changed, 24 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/va/vatprism/package.nix b/pkgs/by-name/va/vatprism/package.nix
index ab750965c4c2..1f4c5b07b545 100644
--- a/pkgs/by-name/va/vatprism/package.nix
+++ b/pkgs/by-name/va/vatprism/package.nix
@@ -31,17 +31,27 @@ let
     libXtst
     fontconfig
   ];
+  jdkWithFX = jdk.override { enableJavaFX = true; };
 in
 maven.buildMavenPackage rec {
   pname = "vatprism";
-  version = "0.3.5";
+  version = "0.3.6";
   src = fetchFromGitHub {
     owner = "marvk";
     repo = "vatprism";
     tag = "v${version}";
-    hash = "sha256-ofEwHUCm79roHe2bawmKFw2QHhIonnlkFG5nhE6uN+g=";
+    hash = "sha256-A9HvO+tUrb/h9YZAKfTlgr+qxX7ucN/VJt4lRL94Ygg=";
   };
 
+  postPatch =
+    # mvvmFX 1.9.0-SNAPSHOT is no longer available in the repository
+    ''
+      substituteInPlace pom.xml \
+        --replace-fail \
+          '<mvvmfx.version>1.9.0-SNAPSHOT</mvvmfx.version>' \
+          '<mvvmfx.version>1.8.0</mvvmfx.version>'
+    '';
+
   nativeBuildInputs = [
     makeWrapper
     copyDesktopItems
@@ -59,11 +69,11 @@ maven.buildMavenPackage rec {
     })
   ];
 
-  mvnHash =
+  mvnHash = # OpenJFX artifacts are platform dependent
     if (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) then
-      "sha256-x0nFt2C7dZqMdllI1+Io9SPBY2J/dVgBTVb9T24vFFI="
+      "sha256-gerjxTj8UQEVthMO3unWPEG7SPseMt5JPPureC/wUsw="
     else
-      "sha256-9uyNCUqnMgpiwm2kz544pWNB/SkRpASm2Dln0e4yZos=";
+      "sha256-QH14GJ8JUYuu5XWnSKPYsamFeP0o+5Sobl+a0FUOIzs=";
 
   installPhase = ''
     runHook preInstall
@@ -78,14 +88,21 @@ maven.buildMavenPackage rec {
 
     # create a wrapper that will automatically set the classpath
     # this should be the paths from the dependency derivation
-    makeWrapper ${jdk}/bin/java $out/bin/vatprism \
+    makeWrapper ${lib.getExe jdkWithFX} $out/bin/vatprism \
+        --add-flags --add-exports=javafx.controls/com.sun.javafx.scene.control=ALL-UNNAMED \
+        --add-flags --add-exports=javafx.graphics/com.sun.javafx.css=ALL-UNNAMED \
+        --add-flags --add-exports=javafx.graphics/com.sun.javafx.scene.traversal=ALL-UNNAMED \
+        --add-flags --add-exports=javafx.graphics/com.sun.javafx.scene=ALL-UNNAMED \
+        --add-flags --add-exports=javafx.graphics/com.sun.javafx.tk=ALL-UNNAMED \
+        --add-flags --add-opens=javafx.controls/javafx.scene.control.skin=ALL-UNNAMED \
         --add-flags "-jar $out/vatsim-map-${version}-fat.jar" \
-        --set JAVA_HOME ${jdk.home} \
+        --set JAVA_HOME ${jdkWithFX.home} \
         --suffix LD_LIBRARY_PATH : ${libPath}
     runHook postInstall
   '';
 
   meta = {
+    changelog = "https://github.com/marvk/vatprism/raw/${src.rev}/CHANGELOG.md";
     description = "VATSIM map and data explorer";
     longDescription = ''
       VATprism is a VATSIM Map and VATSIM Data Explorer, VATSIM being the
