From: "Moritz Andrich" <moritz.rumpf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] quarkus: 3.40.1.1 -> 4.0.1 by building from source
Date: Sat, 28 Nov 2026 09:08:48 +0000
Message-ID: <594512.patch.e58f3bbe5dfe@nixpkgs.nixlore.dev>
In-Reply-To: <594512@nixpkgs.nixlore.dev>
References: <594512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594512/commits/e58f3bbe5dfe1d55b215d4ff299bf41964ea39e9
X-GitHub-Login: MoritzR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building from source because the GitHub release don't provide
ready-built jar files since 4.0.0 anymore
---
 pkgs/by-name/qu/quarkus/package.nix | 81 +++++++++++++++++++++++++----
 1 file changed, 72 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/qu/quarkus/package.nix b/pkgs/by-name/qu/quarkus/package.nix
index 0ba808ef8856..c527e6e4a25a 100644
--- a/pkgs/by-name/qu/quarkus/package.nix
+++ b/pkgs/by-name/qu/quarkus/package.nix
@@ -1,21 +1,85 @@
 {
   lib,
-  stdenv,
-  fetchurl,
+  stdenvNoCC,
+  fetchFromGitHub,
+  git,
   makeWrapper,
   jdk,
+  maven,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "quarkus-cli";
-  version = "3.40.1.1";
+  version = "4.0.1";
 
-  src = fetchurl {
-    url = "https://github.com/quarkusio/quarkus/releases/download/${finalAttrs.version}/quarkus-cli-${finalAttrs.version}.tar.gz";
-    hash = "sha256-g1XFXOEWzaBi5v9WqAEP7u98BMcPCr16zdLoaEjccYQ=";
+  src = fetchFromGitHub {
+    owner = "quarkusio";
+    repo = "quarkus";
+    tag = finalAttrs.version;
+    hash = "sha256-Or27DwZcWznenh6e0YI2w9tPKNBNLie9fEZe+IvJ5mQ=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    git
+    jdk
+    makeWrapper
+    maven
+  ];
+
+  env = {
+    JAVA_HOME = jdk;
+    MAVEN_OPTS = "-Xmx4g";
+  };
+
+  # Quarkus resolves deployment dependencies during the reactor build.
+  passthru.mavenDependencies = finalAttrs.finalPackage.overrideAttrs {
+    pname = "quarkus-cli-maven-dependencies";
+    preBuild = "";
+    mavenFlags = "";
+    installPhase = ''
+      runHook preInstall
+
+      mv "$TMPDIR/maven-repository" "$out"
+      # Remove locally installed reactor artifacts using Maven's repository tracking files.
+      find "$out" -name _remote.repositories -print0 |
+        while IFS= read -r -d "" trackingFile; do
+          while IFS= read -r artifact; do
+            rm -f "''${trackingFile%/*}/$artifact"
+          done < <(sed -n 's/^\([^#].*\)>=$/\1/p' "$trackingFile")
+          sed -i -e '/^#/d' -e '/>=$/d' "$trackingFile"
+        done
+      find "$out" -type f \( -name '*.lastUpdated' -o -name resolver-status.properties \
+        -o -name maven-metadata-local.xml \) -delete
+      find "$out" -name _remote.repositories -empty -delete
+      find "$out" -type d -empty -delete
+
+      runHook postInstall
+    '';
+    dontFixup = true;
+    outputHashMode = "recursive";
+    outputHash = "sha256-wp2G/byiCS6/qx4gtLs62d8bHbxCvBXsMSDteqxLVH0=";
+  };
+
+  preBuild = ''
+    cp -R ${finalAttrs.finalPackage.mavenDependencies} "$TMPDIR/maven-repository"
+    chmod -R u+w "$TMPDIR/maven-repository"
+  '';
+
+  mavenFlags = "--offline";
+
+  buildPhase = ''
+    runHook preBuild
+
+    export HOME="$TMPDIR/home"
+    mkdir -p "$HOME"
+    # The RESTEasy Byte Buddy plugin loads build support outside Maven's dependency graph.
+    mvn --batch-mode --no-transfer-progress $mavenFlags \
+      -Dmaven.repo.local="$TMPDIR/maven-repository" \
+      -Dquickly -Dno-build-cache \
+      -pl devtools/cli,:resteasy-reactive-build-support -am install
+
+    runHook postBuild
+  '';
 
   installPhase = ''
     runHook preInstall
@@ -43,6 +107,5 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ lib.maintainers.vinetos ];
     platforms = lib.platforms.all;
     mainProgram = "quarkus";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
   };
 })
