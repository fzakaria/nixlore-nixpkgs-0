From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gradle: use in tree build of google-client-java-api
Date: Mon, 23 Nov 2026 10:03:20 +0000
Message-ID: <592051.patch.9b9286ef4408@nixpkgs.nixlore.dev>
In-Reply-To: <592051@nixpkgs.nixlore.dev>
References: <592051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592051/commits/9b9286ef440884f2d3d398c04f079c0cdb8171b7
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenCode (GLM-5.3-Flash)
---
 .../tools/build-managers/gradle/default.nix   | 33 +++++++------------
 1 file changed, 12 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 877a37566dda..6f0006bc5f8e 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -151,8 +151,7 @@ let
       writeText,
       autoPatchelfHook,
       buildPackages,
-      cacert,
-      zip,
+      google-api-java-client,
 
       # The JDK/JRE used for running Gradle.
       java ? defaultJava,
@@ -178,7 +177,6 @@ let
       nativeBuildInputs = [
         makeWrapper
         unzip
-        zip
       ]
       ++ lib.optionals stdenv.hostPlatform.isLinux [
         autoPatchelfHook
@@ -212,25 +210,18 @@ let
           cp -av lib/ $gradleLibexec
           [ -f $gradleLibexec/lib/gradle-launcher-*.jar ] || { echo "No Gradle launcher jar found!" >&2 && exit 1; }
 
-          # google-api-client (GCS repositories and build cache) trusts only its bundled google.p12.
-          # Replace it with a store made from cacert. Nothing reads google.jks.
+          # google-api-client (GCS repositories and build cache) trusts only
+          # the trust store bundled in its jar. Replace the distribution's jar
+          # with a build of the client library whose store is generated from
+          # cacert, see pkgs/by-name/go/google-api-java-client.
           for jar in $gradleLibexec/lib/plugins/google-api-client-*.jar; do
-            unzip -l "$jar" com/google/api/client/googleapis/google.p12 >/dev/null
-            work="$(mktemp -d)"
-            pushd "$work"
-            export JAVA_TOOL_OPTIONS="-Dkeystore.pkcs12.certProtectionAlgorithm=NONE -Dkeystore.pkcs12.macAlgorithm=NONE"
-            ${buildPackages.jre-generate-cacerts} ${buildPackages.jdk}/bin/keytool ${cacert}/etc/ssl/certs/ca-bundle.crt
-            mkdir -p com/google/api/client/googleapis
-            ${buildPackages.jdk}/bin/keytool -importkeystore -noprompt \
-              -srckeystore cacerts -srcstorepass changeit \
-              -destkeystore com/google/api/client/googleapis/google.p12 \
-              -deststoretype PKCS12 -deststorepass notasecret
-            unset JAVA_TOOL_OPTIONS
-            touch -d @315619200 com/google/api/client/googleapis/google.p12
-            zip -q -d "$jar" com/google/api/client/googleapis/google.jks
-            zip -q -X "$jar" com/google/api/client/googleapis/google.p12
-            popd
-            rm -r "$work"
+            ourJar="google-api-client-${google-api-java-client.version}.jar"
+            if [ "$(basename "$jar")" != "$ourJar" ]; then
+              echo "Gradle bundles $(basename "$jar"), expected $ourJar." >&2
+              echo "Update pkgs/by-name/go/google-api-java-client to the version Gradle bundles." >&2
+              exit 1
+            fi
+            cp -v ${google-api-java-client}/share/java/"$ourJar" "$jar"
           done
 
           # Set up toolchain paths in the gradle.properties.
