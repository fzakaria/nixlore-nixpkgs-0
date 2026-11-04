From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openjdk: run jre-generate-cacerts from buildPackages
Date: Wed, 04 Nov 2026 20:16:59 +0000
Message-ID: <583311.patch.e7bc44907149@nixpkgs.nixlore.dev>
In-Reply-To: <583311@nixpkgs.nixlore.dev>
References: <583311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583311/commits/e7bc44907149928af9f9e59e34512811a7e58066
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can also run JDK 8 with the same script we use for JDK11+
---
 .../development/compilers/openjdk/generic.nix | 25 ++++---------------
 1 file changed, 5 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index fc7978e79e00..408e61650e2f 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -47,7 +47,6 @@
 
   liberation_ttf,
   cacert,
-  jre-generate-cacerts,
 
   nixpkgs-openjdk-updater,
 
@@ -257,10 +256,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (!atLeast11) [
     lndir
   ]
-  ++ lib.optionals (!atLeast11 && !stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    # Certificates generated using keytool in `installPhase`
-    buildPackages.jdk8
-  ]
   ++ lib.optionals atLeast21 [
     ensureNewerSourcesForZipFilesHook
   ]
@@ -402,14 +397,15 @@ stdenv.mkDerivation (finalAttrs: {
       configureFlags+=("--with-jobs=''${NIX_BUILD_CORES}")
     ''
     # Build lib/security/cacerts from cacert instead of the bundled CA list.
-    # It goes into the java.base jmod, so jlink images also get it.
-    # Like upstream, write a PKCS12 store without a password: the JDK opens
+    # JDK 8's keytool writes its default JKS format for this list.
+    # For JDK 11+ it goes into the java.base jmod, so jlink images also get it.
+    # Like upstream it is a PKCS12 store without a password: the JDK opens
     # cacerts without one, and cannot read password-protected certificates.
-    + lib.optionalString atLeast11 ''
+    + ''
       mkdir "$NIX_BUILD_TOP/cacerts-gen"
       pushd "$NIX_BUILD_TOP/cacerts-gen"
       JAVA_TOOL_OPTIONS="-Dkeystore.pkcs12.certProtectionAlgorithm=NONE -Dkeystore.pkcs12.macAlgorithm=NONE" \
-        ${jre-generate-cacerts} ${jdk-bootstrap'.home}/bin/keytool ${cacert}/etc/ssl/certs/ca-bundle.crt
+        ${buildPackages.jre-generate-cacerts} ${lib.getExe' jdk-bootstrap' "keytool"} ${cacert}/etc/ssl/certs/ca-bundle.crt
       popd
       configureFlags+=("--with-cacerts-file=$NIX_BUILD_TOP/cacerts-gen/cacerts")
     '';
@@ -565,17 +561,6 @@ stdenv.mkDerivation (finalAttrs: {
         fi
       done
     ''
-    # Generate certificates.
-    + ''
-      cd $jre/lib/openjdk/jre/lib/security
-      rm cacerts
-      ${jre-generate-cacerts} ${
-        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
-          "$jre/lib/openjdk/jre/bin/keytool"
-        else
-          "keytool"
-      } ${cacert}/etc/ssl/certs/ca-bundle.crt
-    ''
   );
 
   preFixup =
