From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schroeder@limbus-medtec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] corretto21: 21.0.9.11.1 -> 21.0.13.1.2.
Date: Wed, 18 Nov 2026 15:10:11 +0000
Message-ID: <589952.patch.92a44f4b8306@nixpkgs.nixlore.dev>
In-Reply-To: <589952@nixpkgs.nixlore.dev>
References: <589952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589952/commits/92a44f4b8306af352021f1ad0ace1867fecff523
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/corretto/21/gradle8.patch       | 102 +++++-------------
 .../compilers/corretto/21/source.json         |   4 +-
 2 files changed, 30 insertions(+), 76 deletions(-)

diff --git a/pkgs/development/compilers/corretto/21/gradle8.patch b/pkgs/development/compilers/corretto/21/gradle8.patch
index c5a5c02e1d05..1aa4307ff050 100644
--- a/pkgs/development/compilers/corretto/21/gradle8.patch
+++ b/pkgs/development/compilers/corretto/21/gradle8.patch
@@ -1,8 +1,8 @@
 diff --git a/build.gradle b/build.gradle
-index 61d5c8f8b48..2102e8921bd 100644
+index 026c29d..c0b0575 100644
 --- a/build.gradle
 +++ b/build.gradle
-@@ -257,7 +257,7 @@ project(':prebuild') {
+@@ -273,7 +273,7 @@ project(':prebuild') {
      def generateToolMain = "build.tools.generatecacerts.GenerateCacerts"
  
      task copyToolSrc(type: Copy) {
@@ -11,7 +11,7 @@ index 61d5c8f8b48..2102e8921bd 100644
          from fileTree("$rootDir/make/jdk/src/classes") {
              include 'build/tools/generatecacerts/*'
          }
-@@ -267,7 +267,7 @@ project(':prebuild') {
+@@ -283,7 +283,7 @@ project(':prebuild') {
      task buildTool(type: JavaCompile) {
          dependsOn copyToolSrc
          source = fileTree(dir: preBuildSrc, include: '**/*.java')
@@ -20,7 +20,7 @@ index 61d5c8f8b48..2102e8921bd 100644
          classpath = files(classPath)
      }
  
-@@ -280,7 +280,7 @@ project(':prebuild') {
+@@ -296,7 +296,7 @@ project(':prebuild') {
  
          // See commit for [JDK-8275252](https://github.com/corretto/corretto-jdk/commit/bd2b41dd7062c50f3aaebec2137d5fdd9546c120)
          jvmArgs = ['-Dkeystore.pkcs12.certProtectionAlgorithm=NONE', '-Dkeystore.pkcs12.macAlgorithm=NONE']
@@ -29,7 +29,7 @@ index 61d5c8f8b48..2102e8921bd 100644
          args = [jdkCaDir, project.caCerts]
      }
  
-@@ -311,9 +311,9 @@ project(':openjdksrc') {
+@@ -327,9 +327,9 @@ project(':openjdksrc') {
       * Compresses a snapshot of the source code used to perform the build.
       */
      task sourceDistributionTarball(type: Tar) {
@@ -43,10 +43,10 @@ index 61d5c8f8b48..2102e8921bd 100644
                      'ADDITIONAL_LICENSE_INFO',
                      'README',
 diff --git a/installers/linux/al2/spec/build.gradle b/installers/linux/al2/spec/build.gradle
-index 1df0004cbac..1b5dd56d7fd 100644
+index b60e271..9ab38d2 100644
 --- a/installers/linux/al2/spec/build.gradle
 +++ b/installers/linux/al2/spec/build.gradle
-@@ -63,8 +63,8 @@ task inflateRpmSpec {
+@@ -66,8 +66,8 @@ task inflateRpmSpec {
  
  task copySourceTar(type: Tar) {
      dependsOn project.configurations.compile, inflateRpmSpec
@@ -58,7 +58,7 @@ index 1df0004cbac..1b5dd56d7fd 100644
          include "java-${project.version.major}-amazon-corretto.spec"
          into 'rpm'
 diff --git a/installers/linux/alpine/tar/build.gradle b/installers/linux/alpine/tar/build.gradle
-index 5b88041eebb..5b0c05f81d0 100644
+index ce43b2a..06ba5e8 100644
 --- a/installers/linux/alpine/tar/build.gradle
 +++ b/installers/linux/alpine/tar/build.gradle
 @@ -131,9 +131,9 @@ task bundleThirdPartyBinaries {
@@ -87,33 +87,17 @@ index 5b88041eebb..5b0c05f81d0 100644
      from(jdkResultingImage) {
          include 'bin/*.diz'
          include 'lib/*.diz'
-@@ -154,12 +154,12 @@ task packageDebugSymbols(type: Tar) {
+@@ -154,7 +154,7 @@ task packageDebugSymbols(type: Tar) {
  }
  
- task packageBuildResults(type: Tar) {
+ task packageBuildResults {
 -    description 'Compresses the JDK image and puts the results in build/distributions.'
 +    description = 'Compresses the JDK image and puts the results in build/distributions.'
      dependsOn packageDebugSymbols
      dependsOn executeBuild
      dependsOn bundleThirdPartyBinaries
--    archiveName "amazon-corretto-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
--    compression Compression.GZIP
-+    archiveFileName = "amazon-corretto-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
-+    compression = Compression.GZIP
-     from(buildRoot) {
-         include project.rootFiles
-     }
-@@ -178,7 +178,7 @@ task packageBuildResults(type: Tar) {
-     // See https://github.com/corretto/corretto-11/issues/129
-     from(jdkResultingImage) {
-         include 'legal/**'
--        fileMode 0444
-+        fileMode = 0444
-     }
-     into "amazon-corretto-${project.version.full}-alpine-linux-${arch_alias}"
- }
 diff --git a/installers/linux/universal/deb/build.gradle b/installers/linux/universal/deb/build.gradle
-index 4daf46e8b14..3376e3c58d1 100644
+index 33cc27d..52d6c51 100644
 --- a/installers/linux/universal/deb/build.gradle
 +++ b/installers/linux/universal/deb/build.gradle
 @@ -20,7 +20,7 @@
@@ -125,13 +109,10 @@ index 4daf46e8b14..3376e3c58d1 100644
  }
  
  dependencies {
-@@ -57,22 +57,22 @@ def jinfoName = ".${jdkInstallationDirName}.jinfo"
- ospackage {
-     // Valid version must start with a digit and only contain [A-Za-z0-9.+:~-]
-     // See http://manpages.ubuntu.com/manpages/artful/en/man5/deb-version.5.html
--    version project.version.upstream
--    release project.version.revision
--
+@@ -60,19 +60,19 @@ ospackage {
+     version = project.version.full
+     release = project.version.revision
+ 
 -    url "${packageInfo.url}"
 -    vendor "${packageInfo.vendor}"
 -    packager "${packageInfo.packager}"
@@ -145,9 +126,6 @@ index 4daf46e8b14..3376e3c58d1 100644
 -    epoch 1
 -    arch arch_deb
 -    multiArch SAME
-+    version = project.version.upstream
-+    release = project.version.revision
-+
 +    url = "${packageInfo.url}"
 +    vendor = "${packageInfo.vendor}"
 +    packager = "${packageInfo.packager}"
@@ -164,7 +142,7 @@ index 4daf46e8b14..3376e3c58d1 100644
  }
  
  /**
-@@ -127,13 +127,13 @@ task inflateJinfoTemplate(type: Copy) {
+@@ -131,13 +131,13 @@ task inflateJinfoTemplate(type: Copy) {
   * distributions folder.
   */
  task generateJdkDeb(type: Deb) {
@@ -182,7 +160,7 @@ index 4daf46e8b14..3376e3c58d1 100644
  
      postInstall file("$buildRoot/scripts/postin_jdk.sh")
      preUninstall file("$buildRoot/scripts/preun_jdk.sh")
-@@ -191,13 +191,13 @@ task generateJdkDeb(type: Deb) {
+@@ -195,13 +195,13 @@ task generateJdkDeb(type: Deb) {
      // See https://github.com/corretto/corretto-11/issues/129
      from("${jdkBinaryDir}/legal") {
          into "${jdkHome}/legal"
@@ -199,7 +177,7 @@ index 4daf46e8b14..3376e3c58d1 100644
      }
  
 diff --git a/installers/linux/universal/rpm/build.gradle b/installers/linux/universal/rpm/build.gradle
-index 50f55bb52c0..fbbe8f44bca 100644
+index 6ebab53..95660cb 100644
 --- a/installers/linux/universal/rpm/build.gradle
 +++ b/installers/linux/universal/rpm/build.gradle
 @@ -20,7 +20,7 @@
@@ -211,13 +189,10 @@ index 50f55bb52c0..fbbe8f44bca 100644
  }
  
  dependencies {
-@@ -51,20 +51,20 @@ def jdkBinaryDir = "${buildRoot}/${project.correttoJdkArchiveName}"
- def jdkPackageName = "java-${project.version.major}-amazon-corretto-devel"
+@@ -54,17 +54,17 @@ ospackage {
+     version = project.version.full
+     release = project.version.revision
  
- ospackage {
--    version project.version.upstream
--    release project.version.revision
--
 -    url "${packageInfo.url}"
 -    vendor "${packageInfo.vendor}"
 -    packager "${packageInfo.packager}"
@@ -229,9 +204,6 @@ index 50f55bb52c0..fbbe8f44bca 100644
 -    arch arch_redline
 -    os LINUX
 -    type BINARY
-+    version = project.version.upstream
-+    release = project.version.revision
-+
 +    url = "${packageInfo.url}"
 +    vendor = "${packageInfo.vendor}"
 +    packager = "${packageInfo.packager}"
@@ -246,7 +218,7 @@ index 50f55bb52c0..fbbe8f44bca 100644
  }
  
  /**
-@@ -100,14 +100,14 @@ task inflateRpmScriptTemplate(type: Copy) {
+@@ -104,12 +104,12 @@ task inflateRpmScriptTemplate(type: Copy) {
   * distributions folder.
   */
  task generateJdkRpm(type: Rpm) {
@@ -262,12 +234,9 @@ index 50f55bb52c0..fbbe8f44bca 100644
 +    summary = "Amazon Corretto ${project.version.major} development environment"
 +    packageGroup = 'Development/Tools'
      // Remove after https://github.com/nebula-plugins/gradle-ospackage-plugin/issues/401 is merged and released
--    sourcePackage "${jdkPackageName}-${project.version.major}.${project.version.minor}.${project.version.security}.${project.version.build}-${project.version.revision}.src.rpm"
-+    sourcePackage = "${jdkPackageName}-${project.version.major}.${project.version.minor}.${project.version.security}.${project.version.build}-${project.version.revision}.src.rpm"
+     sourcePackage = "${jdkPackageName}-${project.version.full}-${project.version.revision}.src.rpm"
  
-     prefix(jdkHome)
-     postInstall file("$buildRoot/scripts/postin_java.sh")
-@@ -146,13 +146,13 @@ task generateJdkRpm(type: Rpm) {
+@@ -150,13 +150,13 @@ task generateJdkRpm(type: Rpm) {
      // See https://github.com/corretto/corretto-11/issues/129
      from("${jdkBinaryDir}/legal") {
          into "${jdkHome}/legal"
@@ -284,7 +253,7 @@ index 50f55bb52c0..fbbe8f44bca 100644
      }   
  }
 diff --git a/installers/linux/universal/tar/build.gradle b/installers/linux/universal/tar/build.gradle
-index be5be844e38..0480a6a34c9 100644
+index b084496..5e7da9f 100644
 --- a/installers/linux/universal/tar/build.gradle
 +++ b/installers/linux/universal/tar/build.gradle
 @@ -121,9 +121,9 @@ task bundleThirdPartyBinaries {
@@ -314,27 +283,12 @@ index be5be844e38..0480a6a34c9 100644
      from(jdkResultingImage) {
          include 'bin/*.diz'
          include 'lib/*.diz'
-@@ -144,11 +144,11 @@ task packageDebugSymbols(type: Tar) {
+@@ -144,7 +144,7 @@ task packageDebugSymbols(type: Tar) {
  }
  
- task packageBuildResults(type: Tar) {
+ task packageBuildResults {
 -    description 'Compresses the JDK image and puts the results in build/distributions.'
 +    description = 'Compresses the JDK image and puts the results in build/distributions.'
      dependsOn packageDebugSymbols
      dependsOn bundleThirdPartyBinaries
--    archiveName "${project.correttoJdkArchiveName}.tar.gz"
--    compression Compression.GZIP
-+    archiveFileName = "${project.correttoJdkArchiveName}.tar.gz"
-+    compression = Compression.GZIP
-     from(buildRoot) {
-         include project.rootFiles
-         into project.correttoJdkArchiveName
-@@ -169,7 +169,7 @@ task packageBuildResults(type: Tar) {
-     // See https://github.com/corretto/corretto-11/issues/129
-     from("${jdkResultingImage}/legal") {
-         include '**'
--        fileMode 0444
-+        fileMode = 0444
-         into "${project.correttoJdkArchiveName}/legal"
-     }
- }
+ 
diff --git a/pkgs/development/compilers/corretto/21/source.json b/pkgs/development/compilers/corretto/21/source.json
index dfce78457344..8fe80a9a36df 100644
--- a/pkgs/development/compilers/corretto/21/source.json
+++ b/pkgs/development/compilers/corretto/21/source.json
@@ -1,6 +1,6 @@
 {
-  "hash": "sha256-d62rXVgVlOM3M18c8GioFtMi/GhmCEMLQwy/EWAJW7I=",
+  "hash": "sha256-IRlYrdYbl9IyWjDtlGENH2uyU94sUBxlDZedDACJCyI=",
   "owner": "corretto",
   "repo": "corretto-21",
-  "rev": "refs/tags/21.0.9.11.1"
+  "rev": "refs/tags/21.0.13.1.2"
 }
