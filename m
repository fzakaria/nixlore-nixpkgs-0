From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuxguitar: 2.0.1 -> 2.1.1
Date: Mon, 26 Oct 2026 09:13:56 +0000
Message-ID: <579150.patch.78e29d6f9a41@nixpkgs.nixlore.dev>
In-Reply-To: <579150@nixpkgs.nixlore.dev>
References: <579150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579150/commits/78e29d6f9a41931f08b9c307e8b32ffab16a4cd7
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuxguitar/package.nix | 25 +++++++++----------------
 1 file changed, 9 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
index 71fbdb85b6c9..bc2bb395a65e 100644
--- a/pkgs/by-name/tu/tuxguitar/package.nix
+++ b/pkgs/by-name/tu/tuxguitar/package.nix
@@ -18,7 +18,6 @@
   which,
   wrapGAppsHook3,
   nixosTests,
-  fetchpatch,
 }:
 
 let
@@ -32,7 +31,7 @@ let
     "-f"
     buildScript
     "-P"
-    "native-modules"
+    (if stdenv.hostPlatform.isDarwin then "native-modules,platform-macos-cocoa" else "native-modules")
     "-Dmaven.test.skip=true"
   ];
   ldLibVar = if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
@@ -60,9 +59,9 @@ let
   ];
   # FIXME: Makes hash stable across platforms and convert to a single hash.
   mvnHashByPlatform = {
-    "x86_64-linux" = "sha256-8yEHlNOIEzJIbH+XI3jB2y+mO9AOnmYq6CwAUdGssQ0=";
-    "aarch64-linux" = "sha256-8yEHlNOIEzJIbH+XI3jB2y+mO9AOnmYq6CwAUdGssQ0=";
-    "aarch64-darwin" = "sha256-dPCcoPurBGPuSiVYDl+VKffW07nFHBDvdNKLtKrOUTM=";
+    "x86_64-linux" = "sha256-8uvkatwAjvMkP5yjHtCgqJ0O+vnzjXTDCDHJeVowhwQ=";
+    "aarch64-linux" = "sha256-8uvkatwAjvMkP5yjHtCgqJ0O+vnzjXTDCDHJeVowhwQ=";
+    "aarch64-darwin" = "sha256-GInIr2XG2852aDk1EaGdrgj7qDlioKVLdj8HrP2xgPc=";
   };
   wrapperArgs = [
     "\${gappsWrapperArgs[@]}"
@@ -79,7 +78,7 @@ let
     ":"
     (lib.concatStringsSep ":" classpath)
   ];
-  version = "2.0.1";
+  version = "2.1.1";
 in
 maven.buildMavenPackage {
   pname = "tuxguitar";
@@ -89,17 +88,11 @@ maven.buildMavenPackage {
     owner = "helge17";
     repo = "tuxguitar";
     tag = version;
-    hash = "sha256-USdYj8ebosXkiZpDqyN5J+g1kjyWm225iQlx/szXmLA=";
+    hash = "sha256-Rwj81MNb4S7CqSfNE9BG2/MotDFQpoYl5WBuoYJCkbE=";
   };
 
   patches = [
     ./fix-include.patch
-    # Helps a little bit with https://github.com/helge17/tuxguitar/issues/961
-    (fetchpatch {
-      name = "create-new-file";
-      url = "https://github.com/helge17/tuxguitar/commit/3dc828a9b92e932952c2b33d8ee41db734f2fcc0.patch";
-      hash = "sha256-umZlCSCTWqj3tgR+qFcPucEDv5vpaC6zHbDJg/W5KUI=";
-    })
   ];
 
   buildOffline = true;
@@ -124,7 +117,7 @@ maven.buildMavenPackage {
         -DgroupId=org.eclipse.swt \
         -DartifactId=${swtArtifactId} \
         -Dpackaging=jar \
-        -Dversion=4.36 \
+        -Dversion=4.37 \
         -Dmaven.repo.local=$out/.m2
     '';
     postInstall = ''
@@ -139,7 +132,7 @@ maven.buildMavenPackage {
       -DgroupId=org.eclipse.swt \
       -DartifactId=${swtArtifactId} \
       -Dpackaging=jar \
-      -Dversion=4.36 \
+      -Dversion=4.37 \
       -Dmaven.repo.local=$mvnDeps/.m2
   '';
 
@@ -205,7 +198,7 @@ maven.buildMavenPackage {
     # See https://github.com/helge17/tuxguitar/issues/961
     mkdir -p $out/share/templates/.source
     ln -s $out/lib/tuxguitar/share/templates/ $out/share/templates/.source/tuxguitar
-    cp /build/source/desktop/build-scripts/common-resources/common-linux/share/templates/tuxguitar.desktop $out/share/templates/
+    cp ../common-resources/common-linux/share/templates/TuxGuitar.desktop $out/share/templates/
   ''
   + ''
 
