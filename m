From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dependency-track: 4.14.4 -> 5.1.1
Date: Wed, 17 Jun 2026 13:30:51 +0000
Message-ID: <532670.patch.7d91f4468ae1@nixpkgs.nixlore.dev>
In-Reply-To: <532670@nixpkgs.nixlore.dev>
References: <532670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532670/commits/7d91f4468ae1d8336c23473510210b1f2c92839f
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dependency-track/package.nix | 103 +++++++++++--------
 1 file changed, 60 insertions(+), 43 deletions(-)

diff --git a/pkgs/by-name/de/dependency-track/package.nix b/pkgs/by-name/de/dependency-track/package.nix
index 82ed9197bad8..eba1fde4fb71 100644
--- a/pkgs/by-name/de/dependency-track/package.nix
+++ b/pkgs/by-name/de/dependency-track/package.nix
@@ -2,17 +2,18 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  jre_headless,
+  jdk25_headless,
   protobuf_30,
   xmlstarlet,
-  cyclonedx-cli,
   makeWrapper,
   maven,
   nix-update-script,
   nixosTests,
 }:
 let
-  version = "4.14.4";
+  version = "5.1.1";
+
+  jdk = jdk25_headless;
 
   frontend = buildNpmPackage {
     pname = "dependency-track-frontend";
@@ -21,8 +22,8 @@ let
     src = fetchFromGitHub {
       owner = "DependencyTrack";
       repo = "frontend";
-      tag = version;
-      hash = "sha256-Zt6KBqR3CstS/RqqJAVJaGkgpzf835UcblrE/8gzUWE=";
+      rev = version;
+      hash = "sha256-9VdwtuzTY0d1l9FaC049J9WNHhI9A+i1XvMV/cypPs4=";
     };
 
     installPhase = ''
@@ -30,7 +31,7 @@ let
       cp -R ./dist $out/
     '';
 
-    npmDepsHash = "sha256-NQY3bg3cwyIt/ing8RBOFNd3+02hzVwYcj0RXi350xk=";
+    npmDepsHash = "sha256-mTfvjQiLYYKkDlbBgYLCsVT36OUunNB/eCb4vIZqOXs=";
     forceGitDeps = true;
     makeCacheWritable = true;
 
@@ -46,14 +47,13 @@ maven.buildMavenPackage rec {
   src = fetchFromGitHub {
     owner = "DependencyTrack";
     repo = "dependency-track";
-    tag = version;
-    hash = "sha256-tHtM5xqD7EG3CyZtaL6qsHEAa+5AstcIYRes+hIFyKk=";
+    rev = version;
+    hash = "sha256-becSex3TIH2frdKa84LNJTRbUHNJzZ93+C2EmRjYa28=";
   };
 
   postPatch = ''
-    # update to version 5.1.3 to fix NullPointer and specify protoc path
+    # specify protoc path
     xmlstarlet ed --inplace -N x=http://maven.apache.org/POM/4.0.0 \
-    --update '//x:plugin[x:artifactId="protobuf-maven-plugin"]/x:version' -v "5.1.3" \
     --delete '//x:plugin[x:artifactId="protobuf-maven-plugin"]/x:configuration/x:protoc' \
     --subnode '//x:plugin[x:artifactId="protobuf-maven-plugin"]/x:configuration' -t elem -n protoc -v "" \
     --var protoc '$prev' \
@@ -61,12 +61,10 @@ maven.buildMavenPackage rec {
     --subnode '$protoc' -t elem -n name -v "protoc" \
     pom.xml
 
-    # remove frontend related tasks
+    # remove bom related tasks, this requieres maven online mode
     xmlstarlet ed --inplace -N x=http://maven.apache.org/POM/4.0.0 \
-    --delete '//x:execution[x:id="frontend-download"]' \
-    --delete '//x:execution[x:id="frontend-extract"]' \
-    --delete '//x:execution[x:id="frontend-resource-deploy"]' \
-    pom.xml
+    --delete '//x:execution[x:id="deploy-bom"]' \
+    apiserver/pom.xml
 
     # add junixsocket to enable unixsocket connection to postgres
     xmlstarlet ed --inplace -N x=http://maven.apache.org/POM/4.0.0 \
@@ -76,44 +74,52 @@ maven.buildMavenPackage rec {
     --subnode '$dependency' -t elem -n artifactId -v "junixsocket-core" \
     --subnode '$dependency' -t elem -n version -v "2.10.0" \
     --subnode '$dependency' -t elem -n type -v "pom" \
-    pom.xml
+    apiserver/pom.xml
+
+    # part of https://github.com/DependencyTrack/dependency-track/pull/6848
+    # cel-extensions overlays part of cel and compiler jars, this cases server to crash on startup
+    xmlstarlet ed --inplace -N x=http://maven.apache.org/POM/4.0.0 \
+    --delete '//x:dependency[x:artifactId="extensions"]' \
+    apiserver/pom.xml
+
+    xmlstarlet ed --inplace -N x=http://maven.apache.org/POM/4.0.0 \
+    --subnode '/x:project/x:dependencies' -t elem -n dependency -v "" \
+    --var dependency '$prev' \
+    --subnode '$dependency' -t elem -n groupId -v "com.kohlschutter.junixsocket" \
+    --subnode '$dependency' -t elem -n artifactId -v "junixsocket-core" \
+    --subnode '$dependency' -t elem -n version -v "2.10.0" \
+    --subnode '$dependency' -t elem -n type -v "pom" \
+    support/v4-migrator/pom.xml
+  '';
+
+  preBuild = ''
+    export SOURCE_DATE_EPOCH=$(date +%s -d "Jan 1 1980 00:00:02 UTC")
   '';
 
-  mvnJdk = jre_headless;
-  mvnHash = "sha256-903EuablhywF/2N8k8ISHOnSyZrSJ1LKC9Lx4USO0z8=";
+  mvnJdk = jdk;
+  mvnHash = "sha256-fDtLucpNNKsIsjtU70mh7tS5gLsAQvEtPGZjeHz1LX0=";
   manualMvnArtifacts = [
-    "com.coderplus.maven.plugins:copy-rename-maven-plugin:1.0.1"
-    # added to saticfy protobuf compiler plugin dependency resolving
-    "jakarta.el:jakarta.el-api:5.0.1"
-    "com.fasterxml.jackson.module:jackson-module-jakarta-xmlbind-annotations:2.19.1"
-    "com.fasterxml.jackson.dataformat:jackson-dataformat-xml:2.22.2"
-    "com.fasterxml.jackson.dataformat:jackson-dataformat-yaml:2.18.4"
-    "com.fasterxml.jackson.datatype:jackson-datatype-jsr310:2.22.1"
-    "io.micrometer:micrometer-core:1.16.0"
-    "io.micrometer:micrometer-observation:1.16.0"
+    "org.apache.maven.plugins:maven-antrun-plugin:3.1.0"
+    "org.apache.maven.plugins:maven-assembly-plugin:3.7.1"
+    "org.apache.maven.plugins:maven-surefire-report-plugin:3.5.5"
+    "org.apache.maven.plugins:maven-release-plugin:3.3.1"
+    "com.google.errorprone:error_prone_core:2.50.0"
+    "com.uber.nullaway:nullaway:0.14.1"
   ];
   buildOffline = true;
 
   mvnDepsParameters = lib.escapeShellArgs [
     "-Dmaven.test.skip=true"
-    "-P enhance"
-    "-P embedded-jetty"
   ];
 
   mvnParameters = lib.escapeShellArgs [
     "-Dmaven.test.skip=true"
-    "-P enhance"
-    "-P embedded-jetty"
-    "-Dservices.bom.merge.skip=false"
-    "-Dlogback.configuration.file=${src}/src/main/docker/logback.xml"
-    "-Dcyclonedx-cli.path=${lib.getExe cyclonedx-cli}"
+    # requieres futher nvm artifacts for linting and formating
+    "-Dspotless.check.skip=true"
+    # BOM generation requieres maven online mode
+    "-Dservices.bom.merge.skip=true"
   ];
 
-  afterDepsSetup = ''
-    mvn cyclonedx:makeBom -Dmaven.repo.local=$mvnDeps/.m2 \
-      org.codehaus.mojo:exec-maven-plugin:exec@merge-services-bom
-  '';
-
   doCheck = false;
 
   nativeBuildInputs = [
@@ -125,15 +131,26 @@ maven.buildMavenPackage rec {
   installPhase = ''
     runHook preInstall
 
-    install -Dm644 target/dependency-track-*.jar $out/share/dependency-track/dependency-track.jar
-    makeWrapper ${jre_headless}/bin/java $out/bin/dependency-track \
+    # v4 to v5 migrator
+    install -Dm644 support/v4-migrator/target/v4-migrator.jar $out/share/dependency-track/v4-migrator.jar
+    makeWrapper ${jdk}/bin/java $out/bin/dependency-track-v4-migrator \
+      --add-flags "--enable-native-access=ALL-UNNAMED" \
+      --add-flags "-jar $out/share/dependency-track/v4-migrator.jar"
+
+
+    mkdir -p $out/lib
+    cp -vr apiserver/target/lib $out/
+
+    install -Dm644 apiserver/target/dependency-track-apiserver.jar $out/share/dependency-track/dependency-track.jar
+    makeWrapper ${jdk}/bin/java $out/bin/dependency-track \
+      --add-flags "--enable-native-access=ALL-UNNAMED" \
       --add-flags "-jar $out/share/dependency-track/dependency-track.jar"
 
     runHook postInstall
   '';
 
   passthru = {
-    inherit frontend;
+    inherit frontend jdk;
     tests = {
       inherit (nixosTests) dependency-track;
     };
@@ -154,6 +171,6 @@ maven.buildMavenPackage rec {
       xanderio
     ];
     mainProgram = "dependency-track";
-    inherit (jre_headless.meta) platforms;
+    inherit (jdk.meta) platforms;
   };
 }
