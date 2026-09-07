From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schroeder@limbus-medtec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corretto: introduce source.json files per version
Date: Mon, 07 Sep 2026 06:55:47 +0000
Message-ID: <560786.patch.a4525c1a3d64@nixpkgs.nixlore.dev>
In-Reply-To: <560786@nixpkgs.nixlore.dev>
References: <560786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560786/commits/a4525c1a3d64198ddb99893380a0c69b105ee413
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit aligns the various corretto builds further with their
corresponding openjdk builds by also using "source.json" files for each
corretto version. The individual "corretto-XX.nix" files have been
removed and and mk-corretto.nix has been adapted to be able to compile
from data extracted from the "source.json" files (similar to
openjdk/generic.nix).
---
 pkgs/development/compilers/corretto/11.nix    |  37 --
 .../compilers/corretto/11/gradle8.patch       | 337 +++++++++++++++++
 .../compilers/corretto/11/source.json         |   6 +
 pkgs/development/compilers/corretto/17.nix    |  45 ---
 .../compilers/corretto/17/gradle8.patch       | 290 +++++++++++++++
 .../compilers/corretto/17/source.json         |   6 +
 pkgs/development/compilers/corretto/21.nix    |  37 --
 .../compilers/corretto/21/gradle8.patch       | 340 ++++++++++++++++++
 .../compilers/corretto/21/source.json         |   6 +
 pkgs/development/compilers/corretto/25.nix    |  41 ---
 ...l_of_wformat_during_test_compilation.patch |  13 +
 .../compilers/corretto/25/source.json         |   6 +
 .../corretto/corretto11-gradle8.patch         | 337 -----------------
 .../corretto/corretto17-gradle8.patch         | 290 ---------------
 .../corretto/corretto21-gradle8.patch         | 340 ------------------
 .../compilers/corretto/mk-corretto.nix        |  75 +++-
 ...l_of_wformat_during_test_compilation.patch |  13 -
 pkgs/top-level/java-packages.nix              |  14 +-
 18 files changed, 1075 insertions(+), 1158 deletions(-)
 delete mode 100644 pkgs/development/compilers/corretto/11.nix
 create mode 100644 pkgs/development/compilers/corretto/11/gradle8.patch
 create mode 100644 pkgs/development/compilers/corretto/11/source.json
 delete mode 100644 pkgs/development/compilers/corretto/17.nix
 create mode 100644 pkgs/development/compilers/corretto/17/gradle8.patch
 create mode 100644 pkgs/development/compilers/corretto/17/source.json
 delete mode 100644 pkgs/development/compilers/corretto/21.nix
 create mode 100644 pkgs/development/compilers/corretto/21/gradle8.patch
 create mode 100644 pkgs/development/compilers/corretto/21/source.json
 delete mode 100644 pkgs/development/compilers/corretto/25.nix
 create mode 100644 pkgs/development/compilers/corretto/25/remove_removal_of_wformat_during_test_compilation.patch
 create mode 100644 pkgs/development/compilers/corretto/25/source.json
 delete mode 100644 pkgs/development/compilers/corretto/corretto11-gradle8.patch
 delete mode 100644 pkgs/development/compilers/corretto/corretto17-gradle8.patch
 delete mode 100644 pkgs/development/compilers/corretto/corretto21-gradle8.patch
 delete mode 100644 pkgs/development/compilers/corretto/remove_removal_of_wformat_during_test_compilation.patch

diff --git a/pkgs/development/compilers/corretto/11.nix b/pkgs/development/compilers/corretto/11.nix
deleted file mode 100644
index 91e0e81e38d1..000000000000
--- a/pkgs/development/compilers/corretto/11.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  fetchFromGitHub,
-  gradle_8,
-  jdk11,
-  lib,
-  stdenv,
-  rsync,
-  runCommand,
-  testers,
-}:
-
-let
-  corretto = import ./mk-corretto.nix rec {
-    inherit
-      lib
-      stdenv
-      rsync
-      runCommand
-      testers
-      ;
-    jdk = jdk11;
-    gradle = gradle_8;
-    version = "11.0.30.7.1";
-    src = fetchFromGitHub {
-      owner = "corretto";
-      repo = "corretto-11";
-      rev = version;
-      hash = "sha256-SUdJlTYE+RRAZa8DhFW0EYW1kHmuNDG+hk+/3MXtx1w=";
-    };
-  };
-in
-corretto.overrideAttrs (oldAttrs: {
-  patches = (oldAttrs.patches or [ ]) ++ [
-    ./corretto11-gradle8.patch
-  ];
-
-})
diff --git a/pkgs/development/compilers/corretto/11/gradle8.patch b/pkgs/development/compilers/corretto/11/gradle8.patch
new file mode 100644
index 000000000000..2a5ead90a045
--- /dev/null
+++ b/pkgs/development/compilers/corretto/11/gradle8.patch
@@ -0,0 +1,337 @@
+diff --git a/build.gradle b/build.gradle
+index a589bb568..6e0164562 100644
+--- a/build.gradle
++++ b/build.gradle
+@@ -240,7 +240,7 @@ project(':prebuild') {
+     def generateToolMain = "build.tools.generatecacerts.GenerateCacerts"
+ 
+     task copyToolSrc(type: Copy) {
+-        description 'Copy utility tool source to the project root'
++        description = 'Copy utility tool source to the project root'
+         from fileTree("$rootDir/make/jdk/src/classes") {
+             include 'build/tools/generatecacerts/*'
+         }
+@@ -250,7 +250,7 @@ project(':prebuild') {
+     task buildTool(type: JavaCompile) {
+         dependsOn copyToolSrc
+         source = fileTree(dir: preBuildSrc, include: '**/*.java')
+-        destinationDir = file(classPath)
++        destinationDirectory = file(classPath)
+         classpath = files(classPath)
+     }
+ 
+@@ -260,7 +260,7 @@ project(':prebuild') {
+ 
+         description = 'Generate Cacerts from JDK source'
+         classpath = files(classPath)
+-        main = generateToolMain
++        mainClass = generateToolMain
+         args = [jdkCaDir, project.caCerts]
+     }
+ 
+@@ -291,9 +291,9 @@ project(':openjdksrc') {
+      * Compresses a snapshot of the source code used to perform the build.
+      */
+     task sourceDistributionTarball(type: Tar) {
+-        description 'Assemble source files required for building and distributing Corretto.'
+-        compression Compression.GZIP
+-        archiveName sourceTar
++        description = 'Assemble source files required for building and distributing Corretto.'
++        compression = Compression.GZIP
++        archiveFileName = sourceTar
+         from fileTree(rootDir) {
+             include 'LICENSE',
+                     'ADDITIONAL_LICENSE_INFO',
+diff --git a/installers/linux/al2/spec/build.gradle b/installers/linux/al2/spec/build.gradle
+index 598d658de..b99e94d83 100644
+--- a/installers/linux/al2/spec/build.gradle
++++ b/installers/linux/al2/spec/build.gradle
+@@ -62,8 +62,8 @@ task inflateRpmSpec {
+ 
+ task copySourceTar(type: Tar) {
+     dependsOn project.configurations.compile, inflateRpmSpec
+-    compression Compression.GZIP
+-    archiveName project.configurations.compile.singleFile.name
++    compression = Compression.GZIP
++    archiveFileName = project.configurations.compile.singleFile.name
+     from("$buildDir") {
+         include "java-${project.version.major}-amazon-corretto.spec"
+         into 'rpm'
+@@ -121,8 +121,8 @@ task inflateRpmSpecModular {
+ 
+ task copySourceTarModular(type: Tar) {
+     dependsOn project.configurations.compile, inflateRpmSpecModular
+-    compression Compression.GZIP
+-    archiveName project.configurations.compile.singleFile.name
++    compression = Compression.GZIP
++    archiveFileName = project.configurations.compile.singleFile.name
+     from("$buildDir") {
+         include "java-${project.version.major}-amazon-corretto-modular.spec"
+         into 'rpm'
+diff --git a/installers/linux/alpine/tar/build.gradle b/installers/linux/alpine/tar/build.gradle
+index 4867205e5..0c850d15f 100644
+--- a/installers/linux/alpine/tar/build.gradle
++++ b/installers/linux/alpine/tar/build.gradle
+@@ -143,9 +143,9 @@ task createTestImage(type: Exec) {
+ 
+ task packageTestImage(type: Tar) {
+     dependsOn createTestImage
+-    description 'Package test results'
+-    archiveName "amazon-corretto-testimage-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
+-    compression Compression.GZIP
++    description = 'Package test results'
++    archiveFileName = "amazon-corretto-testimage-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
++    compression = Compression.GZIP
+     from(testResultingImage) {
+         include '**'
+     }
+@@ -155,9 +155,9 @@ task packageTestImage(type: Tar) {
+ 
+ task packageDebugSymbols(type: Tar) {
+     dependsOn packageTestImage
+-    description 'Package debug symbols'
+-    archiveName "amazon-corretto-debugsymbols-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
+-    compression Compression.GZIP
++    description = 'Package debug symbols'
++    archiveFileName = "amazon-corretto-debugsymbols-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
++    compression = Compression.GZIP
+     from(jdkResultingImage) {
+         include 'bin/*.diz'
+         include 'lib/*.diz'
+@@ -167,12 +167,12 @@ task packageDebugSymbols(type: Tar) {
+ }
+ 
+ task packageBuildResults(type: Tar) {
+-    description 'Compresses the JDK image and puts the results in build/distributions.'
++    description = 'Compresses the JDK image and puts the results in build/distributions.'
+     dependsOn packageDebugSymbols
+     dependsOn bundleThirdPartyBinaries
+     dependsOn importAmazonCacerts
+-    archiveName "amazon-corretto-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
+-    compression Compression.GZIP
++    archiveFileName = "amazon-corretto-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
++    compression = Compression.GZIP
+     from(buildRoot) {
+         include 'ADDITIONAL_LICENSE_INFO'
+         include 'ASSEMBLY_EXCEPTION'
+@@ -196,7 +196,7 @@ task packageBuildResults(type: Tar) {
+     // See https://github.com/corretto/corretto-11/issues/129
+     from(jdkResultingImage) {
+         include 'legal/**'
+-        fileMode 0444
++        fileMode = 0444
+     }
+     into "amazon-corretto-${project.version.full}-alpine-linux-${arch_alias}"
+ }
+diff --git a/installers/linux/universal/deb/build.gradle b/installers/linux/universal/deb/build.gradle
+index 565cd7c2b..f2cc09982 100644
+--- a/installers/linux/universal/deb/build.gradle
++++ b/installers/linux/universal/deb/build.gradle
+@@ -20,7 +20,7 @@
+  */
+ 
+ plugins {
+-    id 'nebula.ospackage' version 'latest.release'
++    id 'com.netflix.nebula.ospackage' version 'latest.release'
+ }
+ 
+ dependencies {
+@@ -57,22 +57,22 @@ def jinfoName = ".${jdkInstallationDirName}.jinfo"
+ ospackage {
+     // Valid version must start with a digit and only contain [A-Za-z0-9.+:~-]
+     // See http://manpages.ubuntu.com/manpages/artful/en/man5/deb-version.5.html
+-    version project.version.upstream
+-    release project.version.revision
+-
+-    url "${packageInfo.url}"
+-    vendor "${packageInfo.vendor}"
+-    packager "${packageInfo.packager}"
+-    license "${packageInfo.license}"
+-    buildHost "${packageInfo.buildHost}"
+-    maintainer "${packageInfo.maintainer}"
+-    packageGroup 'java'
+-    priority 'optional'
+-    user 'root'
+-    permissionGroup 'root'
+-    epoch 1
+-    arch arch_deb
+-    multiArch SAME
++    version = project.version.upstream
++    release = project.version.revision
++
++    url = "${packageInfo.url}"
++    vendor = "${packageInfo.vendor}"
++    packager = "${packageInfo.packager}"
++    license = "${packageInfo.license}"
++    buildHost = "${packageInfo.buildHost}"
++    maintainer = "${packageInfo.maintainer}"
++    packageGroup = 'java'
++    priority = 'optional'
++    user = 'root'
++    permissionGroup = 'root'
++    epoch = 1
++    arch = arch_deb
++    multiArch = SAME
+ }
+ 
+ /**
+@@ -129,13 +129,13 @@ task inflateJinfoTemplate(type: Copy) {
+  * distributions folder.
+  */
+ task generateJdkDeb(type: Deb) {
+-    description 'Create the DEB package for Corretto JDK'
++    description = 'Create the DEB package for Corretto JDK'
+     dependsOn inflateDebScriptTemplate
+     dependsOn inflateJinfoTemplate
+ 
+-    packageName jdkPackageName
+-    packageDescription "Amazon Corretto\'s packaging of the OpenJDK ${project.version.major} code."
+-    summary "Amazon Corretto ${project.version.major} development environment"
++    packageName = jdkPackageName
++    packageDescription = "Amazon Corretto\'s packaging of the OpenJDK ${project.version.major} code."
++    summary = "Amazon Corretto ${project.version.major} development environment"
+ 
+     postInstall file("$buildRoot/scripts/postin_jdk.sh")
+     preUninstall file("$buildRoot/scripts/preun_jdk.sh")
+diff --git a/installers/linux/universal/rpm/build.gradle b/installers/linux/universal/rpm/build.gradle
+index c309c8ddb..346bcc21e 100644
+--- a/installers/linux/universal/rpm/build.gradle
++++ b/installers/linux/universal/rpm/build.gradle
+@@ -20,7 +20,7 @@
+  */
+ 
+ plugins {
+-    id 'nebula.ospackage' version 'latest.release'
++    id 'com.netflix.nebula.ospackage' version 'latest.release'
+ }
+ 
+ dependencies {
+@@ -51,20 +51,20 @@ def jdkBinaryDir = "${buildRoot}/${project.correttoJdkArchiveName}"
+ def jdkPackageName = "java-${project.version.major}-amazon-corretto-devel"
+ 
+ ospackage {
+-    version project.version.upstream
+-    release project.version.revision
+-
+-    url "${packageInfo.url}"
+-    vendor "${packageInfo.vendor}"
+-    packager "${packageInfo.packager}"
+-    license "${packageInfo.license}"
+-    buildHost "${packageInfo.buildHost}"
+-    user 'root'
+-    permissionGroup 'root'
+-    epoch 1
+-    arch arch_redline
+-    os LINUX
+-    type BINARY
++    version = project.version.upstream
++    release = project.version.revision
++
++    url = "${packageInfo.url}"
++    vendor = "${packageInfo.vendor}"
++    packager = "${packageInfo.packager}"
++    license = "${packageInfo.license}"
++    buildHost = "${packageInfo.buildHost}"
++    user = 'root'
++    permissionGroup = 'root'
++    epoch = 1
++    arch = arch_redline
++    os = LINUX
++    type = BINARY
+ }
+ 
+ /**
+@@ -101,14 +101,14 @@ task inflateRpmScriptTemplate(type: Copy) {
+  * distributions folder.
+  */
+ task generateJdkRpm(type: Rpm) {
+-    description 'Create the RPM package for Corretto JDK'
++    description = 'Create the RPM package for Corretto JDK'
+     dependsOn inflateRpmScriptTemplate
+-    packageName jdkPackageName
+-    packageDescription packageInfo.description
+-    summary "Amazon Corretto ${project.version.major} development environment"
+-    packageGroup 'Development/Tools'
++    packageName = jdkPackageName
++    packageDescription = packageInfo.description
++    summary = "Amazon Corretto ${project.version.major} development environment"
++    packageGroup = 'Development/Tools'
+     // Remove after https://github.com/nebula-plugins/gradle-ospackage-plugin/issues/401 is merged and released
+-    sourcePackage "${jdkPackageName}-${project.version.major}.${project.version.minor}.${project.version.security}.${project.version.build}-${project.version.revision}.src.rpm"
++    sourcePackage = "${jdkPackageName}-${project.version.major}.${project.version.minor}.${project.version.security}.${project.version.build}-${project.version.revision}.src.rpm"
+ 
+     prefix(jdkHome)
+     postInstall file("$buildRoot/scripts/postin_java.sh")
+diff --git a/installers/linux/universal/tar/build.gradle b/installers/linux/universal/tar/build.gradle
+index 72236d92c..e825a7594 100644
+--- a/installers/linux/universal/tar/build.gradle
++++ b/installers/linux/universal/tar/build.gradle
+@@ -85,7 +85,7 @@ task copySource(type: Exec) {
+             "${project.rootDir}/", buildRoot
+ }
+ 
+-/** 
++/**
+  * Scan the patches folder for any .patch that needs
+  * to be applied before start building.
+  */
+@@ -106,7 +106,7 @@ task configureBuild(type: Exec) {
+     workingDir "$buildRoot"
+ 
+     def isArmv7 = project.hasProperty("armv7") ? Boolean.valueOf("${project.getProperty('armv7')}") : false
+-    def zlibFlag = isArmv7 ? "--with-zlib=bundled" : "--with-zlib=system" 
++    def zlibFlag = isArmv7 ? "--with-zlib=bundled" : "--with-zlib=system"
+ 
+     // Platform specific flags
+     def command = ['bash', 'configure',
+@@ -156,9 +156,9 @@ task createTestImage(type: Exec) {
+ 
+ task packageTestImage(type: Tar) {
+     dependsOn createTestImage
+-    description 'Package test results'
+-    archiveName "${project.correttoTestImageArchiveName}.tar.gz"
+-    compression Compression.GZIP
++    description = 'Package test results'
++    archiveFileName = "${project.correttoTestImageArchiveName}.tar.gz"
++    compression = Compression.GZIP
+     from(testResultingImage) {
+         include '**'
+     }
+@@ -166,10 +166,10 @@ task packageTestImage(type: Tar) {
+ }
+ 
+ task packageDebugSymbols(type: Tar) {
+-    description 'Package debug results'
++    description = 'Package debug results'
+     dependsOn packageTestImage
+-    archiveName "${project.correttoDebugSymbolsArchiveName}.tar.gz"
+-    compression Compression.GZIP
++    archiveFileName = "${project.correttoDebugSymbolsArchiveName}.tar.gz"
++    compression = Compression.GZIP
+     from(jdkResultingImage) {
+         include 'bin/*.diz'
+         include 'lib/*.diz'
+@@ -179,11 +179,11 @@ task packageDebugSymbols(type: Tar) {
+ }
+ 
+ task packageBuildResults(type: Tar) {
+-    description 'Compresses the JDK image and puts the results in build/distributions.'
++    description = 'Compresses the JDK image and puts the results in build/distributions.'
+     dependsOn packageDebugSymbols
+     dependsOn bundleThirdPartyBinaries
+-    archiveName "${project.correttoJdkArchiveName}.tar.gz"
+-    compression Compression.GZIP
++    archiveFileName = "${project.correttoJdkArchiveName}.tar.gz"
++    compression = Compression.GZIP
+     from(buildRoot) {
+         include 'ADDITIONAL_LICENSE_INFO'
+         include 'ASSEMBLY_EXCEPTION'
+@@ -209,7 +209,7 @@ task packageBuildResults(type: Tar) {
+     // See https://github.com/corretto/corretto-11/issues/129
+     from("${jdkResultingImage}/legal") {
+         include '**'
+-        fileMode 0444
++        fileMode = 0444
+         into "${project.correttoJdkArchiveName}/legal"
+     }
+ }
diff --git a/pkgs/development/compilers/corretto/11/source.json b/pkgs/development/compilers/corretto/11/source.json
new file mode 100644
index 000000000000..03f459b7dbc1
--- /dev/null
+++ b/pkgs/development/compilers/corretto/11/source.json
@@ -0,0 +1,6 @@
+{
+  "hash": "sha256-SUdJlTYE+RRAZa8DhFW0EYW1kHmuNDG+hk+/3MXtx1w=",
+  "owner": "corretto",
+  "repo": "corretto-11",
+  "rev": "refs/tags/11.0.30.7.1"
+}
diff --git a/pkgs/development/compilers/corretto/17.nix b/pkgs/development/compilers/corretto/17.nix
deleted file mode 100644
index 36b26337bbab..000000000000
--- a/pkgs/development/compilers/corretto/17.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  fetchFromGitHub,
-  fetchurl,
-  gradle_8,
-  jdk17,
-  lib,
-  stdenv,
-  rsync,
-  runCommand,
-  testers,
-}:
-
-let
-  corretto = import ./mk-corretto.nix rec {
-    inherit
-      lib
-      stdenv
-      rsync
-      runCommand
-      testers
-      ;
-    jdk = jdk17;
-    gradle = gradle_8;
-    version = "17.0.17.10.1";
-    src = fetchFromGitHub {
-      owner = "corretto";
-      repo = "corretto-17";
-      rev = version;
-      hash = "sha256-Z8+g5jXjcWNTYU9Xvze7scu348okMauGMhSZwX1sS9w=";
-    };
-  };
-in
-corretto.overrideAttrs (
-  final: prev: {
-    # Corretto17 has incorporated this patch already so it fails to apply.
-    # We thus skip it here.
-    # See https://github.com/corretto/corretto-17/pull/158
-    patches =
-      lib.remove (fetchurl {
-        url = "https://git.alpinelinux.org/aports/plain/community/openjdk17/FixNullPtrCast.patch?id=41e78a067953e0b13d062d632bae6c4f8028d91c";
-        sha256 = "sha256-LzmSew51+DyqqGyyMw2fbXeBluCiCYsS1nCjt9hX6zo=";
-      }) (prev.patches or [ ])
-      ++ [ ./corretto17-gradle8.patch ];
-  }
-)
diff --git a/pkgs/development/compilers/corretto/17/gradle8.patch b/pkgs/development/compilers/corretto/17/gradle8.patch
new file mode 100644
index 000000000000..fbce320b53a1
--- /dev/null
+++ b/pkgs/development/compilers/corretto/17/gradle8.patch
@@ -0,0 +1,290 @@
+diff --git a/build.gradle b/build.gradle
+index f678379aa..62df526d4 100644
+--- a/build.gradle
++++ b/build.gradle
+@@ -231,7 +231,7 @@ project(':prebuild') {
+     def generateToolMain = "build.tools.generatecacerts.GenerateCacerts"
+ 
+     task copyToolSrc(type: Copy) {
+-        description 'Copy utility tool source to the project root'
++        description = 'Copy utility tool source to the project root'
+         from fileTree("$rootDir/make/jdk/src/classes") {
+             include 'build/tools/generatecacerts/*'
+         }
+@@ -241,7 +241,7 @@ project(':prebuild') {
+     task buildTool(type: JavaCompile) {
+         dependsOn copyToolSrc
+         source = fileTree(dir: preBuildSrc, include: '**/*.java')
+-        destinationDir = file(classPath)
++        destinationDirectory = file(classPath)
+         classpath = files(classPath)
+     }
+ 
+@@ -282,9 +282,9 @@ project(':openjdksrc') {
+      * Compresses a snapshot of the source code used to perform the build.
+      */
+     task sourceDistributionTarball(type: Tar) {
+-        description 'Assemble source files required for building and distributing Corretto.'
+-        compression Compression.GZIP
+-        archiveName sourceTar
++        description = 'Assemble source files required for building and distributing Corretto.'
++        compression = Compression.GZIP
++        archiveFileName = sourceTar
+         from fileTree(rootDir) {
+             include 'LICENSE',
+                     'ADDITIONAL_LICENSE_INFO',
+diff --git a/installers/linux/al2/spec/build.gradle b/installers/linux/al2/spec/build.gradle
+index a5a1b9a7c..201283213 100644
+--- a/installers/linux/al2/spec/build.gradle
++++ b/installers/linux/al2/spec/build.gradle
+@@ -62,8 +62,8 @@ task inflateRpmSpec {
+ 
+ task copySourceTar(type: Tar) {
+     dependsOn project.configurations.compile, inflateRpmSpec
+-    compression Compression.GZIP
+-    archiveName project.configurations.compile.singleFile.name
++    compression = Compression.GZIP
++    archiveFileName = project.configurations.compile.singleFile.name
+     from("$buildDir") {
+         include "java-${project.version.major}-amazon-corretto.spec"
+         into 'rpm'
+diff --git a/installers/linux/alpine/tar/build.gradle b/installers/linux/alpine/tar/build.gradle
+index d0f95bd42..60bc9d40a 100644
+--- a/installers/linux/alpine/tar/build.gradle
++++ b/installers/linux/alpine/tar/build.gradle
+@@ -132,9 +132,9 @@ task bundleThirdPartyBinaries {
+ 
+ task packageTestImage(type: Tar) {
+     dependsOn createTestImage
+-    description 'Package test results'
+-    archiveName "amazon-corretto-testimage-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
+-    compression Compression.GZIP
++    description = 'Package test results'
++    archiveFileName = "amazon-corretto-testimage-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
++    compression = Compression.GZIP
+     from(testResultingImage) {
+         include '**'
+     }
+@@ -143,9 +143,9 @@ task packageTestImage(type: Tar) {
+ 
+ task packageDebugSymbols(type: Tar) {
+     dependsOn packageTestImage
+-    description 'Package debug symbols'
+-    archiveName "amazon-corretto-debugsymbols-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
+-    compression Compression.GZIP
++    description = 'Package debug symbols'
++    archiveFileName = "amazon-corretto-debugsymbols-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
++    compression = Compression.GZIP
+     from(jdkResultingImage) {
+         include 'bin/*.diz'
+         include 'lib/*.diz'
+@@ -155,12 +155,12 @@ task packageDebugSymbols(type: Tar) {
+ }
+ 
+ task packageBuildResults(type: Tar) {
+-    description 'Compresses the JDK image and puts the results in build/distributions.'
++    description = 'Compresses the JDK image and puts the results in build/distributions.'
+     dependsOn packageDebugSymbols
+     dependsOn executeBuild
+     dependsOn bundleThirdPartyBinaries
+-    archiveName "amazon-corretto-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
+-    compression Compression.GZIP
++    archiveFileName = "amazon-corretto-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
++    compression = Compression.GZIP
+     from(buildRoot) {
+         include 'ADDITIONAL_LICENSE_INFO'
+         include 'ASSEMBLY_EXCEPTION'
+diff --git a/installers/linux/universal/deb/build.gradle b/installers/linux/universal/deb/build.gradle
+index 118ad0b74..54f7e0c50 100644
+--- a/installers/linux/universal/deb/build.gradle
++++ b/installers/linux/universal/deb/build.gradle
+@@ -20,7 +20,7 @@
+  */
+ 
+ plugins {
+-    id 'nebula.ospackage' version 'latest.release'
++    id 'com.netflix.nebula.ospackage' version 'latest.release'
+ }
+ 
+ dependencies {
+@@ -54,22 +54,22 @@ def jinfoName = ".${jdkInstallationDirName}.jinfo"
+ ospackage {
+     // Valid version must start with a digit and only contain [A-Za-z0-9.+:~-]
+     // See http://manpages.ubuntu.com/manpages/artful/en/man5/deb-version.5.html
+-    version project.version.upstream
+-    release project.version.revision
+-
+-    url "${packageInfo.url}"
+-    vendor "${packageInfo.vendor}"
+-    packager "${packageInfo.packager}"
+-    license "${packageInfo.license}"
+-    buildHost "${packageInfo.buildHost}"
+-    maintainer "${packageInfo.maintainer}"
+-    packageGroup 'java'
+-    priority 'optional'
+-    user 'root'
+-    permissionGroup 'root'
+-    epoch 1
+-    arch arch_deb
+-    multiArch SAME
++    version = project.version.upstream
++    release = project.version.revision
++
++    url = "${packageInfo.url}"
++    vendor = "${packageInfo.vendor}"
++    packager = "${packageInfo.packager}"
++    license = "${packageInfo.license}"
++    buildHost = "${packageInfo.buildHost}"
++    maintainer = "${packageInfo.maintainer}"
++    packageGroup = 'java'
++    priority = 'optional'
++    user = 'root'
++    permissionGroup = 'root'
++    epoch = 1
++    arch = arch_deb
++    multiArch = SAME
+ }
+ 
+ /**
+@@ -124,13 +124,13 @@ task inflateJinfoTemplate(type: Copy) {
+  * distributions folder.
+  */
+ task generateJdkDeb(type: Deb) {
+-    description 'Create the DEB package for Corretto JDK'
++    description = 'Create the DEB package for Corretto JDK'
+     dependsOn inflateDebScriptTemplate
+     dependsOn inflateJinfoTemplate
+ 
+-    packageName jdkPackageName
+-    packageDescription "Amazon Corretto\'s packaging of the OpenJDK ${project.version.major} code."
+-    summary "Amazon Corretto ${project.version.major} development environment"
++    packageName = jdkPackageName
++    packageDescription = "Amazon Corretto\'s packaging of the OpenJDK ${project.version.major} code."
++    summary = "Amazon Corretto ${project.version.major} development environment"
+ 
+     postInstall file("$buildRoot/scripts/postin_jdk.sh")
+     preUninstall file("$buildRoot/scripts/preun_jdk.sh")
+diff --git a/installers/linux/universal/rpm/build.gradle b/installers/linux/universal/rpm/build.gradle
+index 2883b16ac..ed914b679 100644
+--- a/installers/linux/universal/rpm/build.gradle
++++ b/installers/linux/universal/rpm/build.gradle
+@@ -20,7 +20,7 @@
+  */
+ 
+ plugins {
+-    id 'nebula.ospackage' version 'latest.release'
++    id 'com.netflix.nebula.ospackage' version 'latest.release'
+ }
+ 
+ dependencies {
+@@ -48,20 +48,20 @@ def jdkBinaryDir = "${buildRoot}/${project.correttoJdkArchiveName}"
+ def jdkPackageName = "java-${project.version.major}-amazon-corretto-devel"
+ 
+ ospackage {
+-    version project.version.upstream
+-    release project.version.revision
+-
+-    url "${packageInfo.url}"
+-    vendor "${packageInfo.vendor}"
+-    packager "${packageInfo.packager}"
+-    license "${packageInfo.license}"
+-    buildHost "${packageInfo.buildHost}"
+-    user 'root'
+-    permissionGroup 'root'
+-    epoch 1
+-    arch arch_redline
+-    os LINUX
+-    type BINARY
++    version = project.version.upstream
++    release = project.version.revision
++
++    url = "${packageInfo.url}"
++    vendor = "${packageInfo.vendor}"
++    packager = "${packageInfo.packager}"
++    license = "${packageInfo.license}"
++    buildHost = "${packageInfo.buildHost}"
++    user = 'root'
++    permissionGroup = 'root'
++    epoch = 1
++    arch = arch_redline
++    os = LINUX
++    type = BINARY
+ }
+ 
+ /**
+@@ -97,14 +97,14 @@ task inflateRpmScriptTemplate(type: Copy) {
+  * distributions folder.
+  */
+ task generateJdkRpm(type: Rpm) {
+-    description 'Create the RPM package for Corretto JDK'
++    description = 'Create the RPM package for Corretto JDK'
+     dependsOn inflateRpmScriptTemplate
+-    packageName jdkPackageName
+-    packageDescription packageInfo.description
+-    summary "Amazon Corretto ${project.version.major} development environment"
+-    packageGroup 'Development/Tools'
++    packageName = jdkPackageName
++    packageDescription = packageInfo.description
++    summary = "Amazon Corretto ${project.version.major} development environment"
++    packageGroup = 'Development/Tools'
+     // Remove after https://github.com/nebula-plugins/gradle-ospackage-plugin/issues/401 is merged and released
+-    sourcePackage "${jdkPackageName}-${project.version.major}.${project.version.minor}.${project.version.security}.${project.version.build}-${project.version.revision}.src.rpm"
++    sourcePackage = "${jdkPackageName}-${project.version.major}.${project.version.minor}.${project.version.security}.${project.version.build}-${project.version.revision}.src.rpm"
+ 
+     prefix(jdkHome)
+     postInstall file("$buildRoot/scripts/postin_java.sh")
+diff --git a/installers/linux/universal/tar/build.gradle b/installers/linux/universal/tar/build.gradle
+index 17491d830..9ec3280e6 100644
+--- a/installers/linux/universal/tar/build.gradle
++++ b/installers/linux/universal/tar/build.gradle
+@@ -122,9 +122,9 @@ task bundleThirdPartyBinaries {
+ 
+ task packageTestImage(type: Tar) {
+     dependsOn createTestImage
+-    description 'Package test results'
+-    archiveName "${project.correttoTestImageArchiveName}.tar.gz"
+-    compression Compression.GZIP
++    description = 'Package test results'
++    archiveFileName = "${project.correttoTestImageArchiveName}.tar.gz"
++    compression = Compression.GZIP
+     from(testResultingImage) {
+         include '**'
+     }
+@@ -132,10 +132,10 @@ task packageTestImage(type: Tar) {
+ }
+ 
+ task packageDebugSymbols(type: Tar) {
+-    description 'Package debug results'
++    description = 'Package debug results'
+     dependsOn packageTestImage
+-    archiveName "${project.correttoDebugSymbolsArchiveName}.tar.gz"
+-    compression Compression.GZIP
++    archiveFileName = "${project.correttoDebugSymbolsArchiveName}.tar.gz"
++    compression = Compression.GZIP
+     from(jdkResultingImage) {
+         include 'bin/*.diz'
+         include 'lib/*.diz'
+@@ -145,11 +145,11 @@ task packageDebugSymbols(type: Tar) {
+ }
+ 
+ task packageBuildResults(type: Tar) {
+-    description 'Compresses the JDK image and puts the results in build/distributions.'
++    description = 'Compresses the JDK image and puts the results in build/distributions.'
+     dependsOn packageDebugSymbols
+     dependsOn bundleThirdPartyBinaries
+-    archiveName "${project.correttoJdkArchiveName}.tar.gz"
+-    compression Compression.GZIP
++    archiveFileName = "${project.correttoJdkArchiveName}.tar.gz"
++    compression = Compression.GZIP
+     from(buildRoot) {
+         include 'ADDITIONAL_LICENSE_INFO'
+         include 'ASSEMBLY_EXCEPTION'
+@@ -175,7 +175,7 @@ task packageBuildResults(type: Tar) {
+     // See https://github.com/corretto/corretto-11/issues/129
+     from("${jdkResultingImage}/legal") {
+         include '**'
+-        fileMode 0444
++        fileMode = 0444
+         into "${project.correttoJdkArchiveName}/legal"
+     }
+ }
diff --git a/pkgs/development/compilers/corretto/17/source.json b/pkgs/development/compilers/corretto/17/source.json
new file mode 100644
index 000000000000..eda1230db67e
--- /dev/null
+++ b/pkgs/development/compilers/corretto/17/source.json
@@ -0,0 +1,6 @@
+{
+  "hash": "sha256-Z8+g5jXjcWNTYU9Xvze7scu348okMauGMhSZwX1sS9w=",
+  "owner": "corretto",
+  "repo": "corretto-17",
+  "rev": "refs/tags/17.0.17.10"
+}
diff --git a/pkgs/development/compilers/corretto/21.nix b/pkgs/development/compilers/corretto/21.nix
deleted file mode 100644
index 4dc8447de7b5..000000000000
--- a/pkgs/development/compilers/corretto/21.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  fetchFromGitHub,
-  gradle_8,
-  jdk21,
-  lib,
-  stdenv,
-  rsync,
-  runCommand,
-  testers,
-}:
-
-let
-  corretto = import ./mk-corretto.nix rec {
-    inherit
-      lib
-      stdenv
-      rsync
-      runCommand
-      testers
-      ;
-    jdk = jdk21;
-    gradle = gradle_8;
-    version = "21.0.9.11.1";
-    src = fetchFromGitHub {
-      owner = "corretto";
-      repo = "corretto-21";
-      rev = version;
-      hash = "sha256-d62rXVgVlOM3M18c8GioFtMi/GhmCEMLQwy/EWAJW7I=";
-    };
-  };
-in
-corretto.overrideAttrs (oldAttrs: {
-  patches = (oldAttrs.patches or [ ]) ++ [
-    ./corretto21-gradle8.patch
-  ];
-
-})
diff --git a/pkgs/development/compilers/corretto/21/gradle8.patch b/pkgs/development/compilers/corretto/21/gradle8.patch
new file mode 100644
index 000000000000..c5a5c02e1d05
--- /dev/null
+++ b/pkgs/development/compilers/corretto/21/gradle8.patch
@@ -0,0 +1,340 @@
+diff --git a/build.gradle b/build.gradle
+index 61d5c8f8b48..2102e8921bd 100644
+--- a/build.gradle
++++ b/build.gradle
+@@ -257,7 +257,7 @@ project(':prebuild') {
+     def generateToolMain = "build.tools.generatecacerts.GenerateCacerts"
+ 
+     task copyToolSrc(type: Copy) {
+-        description 'Copy utility tool source to the project root'
++        description = 'Copy utility tool source to the project root'
+         from fileTree("$rootDir/make/jdk/src/classes") {
+             include 'build/tools/generatecacerts/*'
+         }
+@@ -267,7 +267,7 @@ project(':prebuild') {
+     task buildTool(type: JavaCompile) {
+         dependsOn copyToolSrc
+         source = fileTree(dir: preBuildSrc, include: '**/*.java')
+-        destinationDir = file(classPath)
++        destinationDirectory = file(classPath)
+         classpath = files(classPath)
+     }
+ 
+@@ -280,7 +280,7 @@ project(':prebuild') {
+ 
+         // See commit for [JDK-8275252](https://github.com/corretto/corretto-jdk/commit/bd2b41dd7062c50f3aaebec2137d5fdd9546c120)
+         jvmArgs = ['-Dkeystore.pkcs12.certProtectionAlgorithm=NONE', '-Dkeystore.pkcs12.macAlgorithm=NONE']
+-        main = generateToolMain
++        mainClass = generateToolMain
+         args = [jdkCaDir, project.caCerts]
+     }
+ 
+@@ -311,9 +311,9 @@ project(':openjdksrc') {
+      * Compresses a snapshot of the source code used to perform the build.
+      */
+     task sourceDistributionTarball(type: Tar) {
+-        description 'Assemble source files required for building and distributing Corretto.'
+-        compression Compression.GZIP
+-        archiveName sourceTar
++        description = 'Assemble source files required for building and distributing Corretto.'
++        compression = Compression.GZIP
++        archiveFileName = sourceTar
+         def sourceTarRootFiles = ['LICENSE',
+                     'ADDITIONAL_LICENSE_INFO',
+                     'README',
+diff --git a/installers/linux/al2/spec/build.gradle b/installers/linux/al2/spec/build.gradle
+index 1df0004cbac..1b5dd56d7fd 100644
+--- a/installers/linux/al2/spec/build.gradle
++++ b/installers/linux/al2/spec/build.gradle
+@@ -63,8 +63,8 @@ task inflateRpmSpec {
+ 
+ task copySourceTar(type: Tar) {
+     dependsOn project.configurations.compile, inflateRpmSpec
+-    compression Compression.GZIP
+-    archiveName project.configurations.compile.singleFile.name
++    compression = Compression.GZIP
++    archiveFileName = project.configurations.compile.singleFile.name
+     from("$buildDir") {
+         include "java-${project.version.major}-amazon-corretto.spec"
+         into 'rpm'
+diff --git a/installers/linux/alpine/tar/build.gradle b/installers/linux/alpine/tar/build.gradle
+index 5b88041eebb..5b0c05f81d0 100644
+--- a/installers/linux/alpine/tar/build.gradle
++++ b/installers/linux/alpine/tar/build.gradle
+@@ -131,9 +131,9 @@ task bundleThirdPartyBinaries {
+ 
+ task packageTestImage(type: Tar) {
+     dependsOn createTestImage
+-    description 'Package test results'
+-    archiveName "amazon-corretto-testimage-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
+-    compression Compression.GZIP
++    description = 'Package test results'
++    archiveFileName = "amazon-corretto-testimage-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
++    compression = Compression.GZIP
+     from(testResultingImage) {
+         include '**'
+     }
+@@ -142,9 +142,9 @@ task packageTestImage(type: Tar) {
+ 
+ task packageDebugSymbols(type: Tar) {
+     dependsOn packageTestImage
+-    description 'Package debug symbols'
+-    archiveName "amazon-corretto-debugsymbols-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
+-    compression Compression.GZIP
++    description = 'Package debug symbols'
++    archiveFileName = "amazon-corretto-debugsymbols-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
++    compression = Compression.GZIP
+     from(jdkResultingImage) {
+         include 'bin/*.diz'
+         include 'lib/*.diz'
+@@ -154,12 +154,12 @@ task packageDebugSymbols(type: Tar) {
+ }
+ 
+ task packageBuildResults(type: Tar) {
+-    description 'Compresses the JDK image and puts the results in build/distributions.'
++    description = 'Compresses the JDK image and puts the results in build/distributions.'
+     dependsOn packageDebugSymbols
+     dependsOn executeBuild
+     dependsOn bundleThirdPartyBinaries
+-    archiveName "amazon-corretto-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
+-    compression Compression.GZIP
++    archiveFileName = "amazon-corretto-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
++    compression = Compression.GZIP
+     from(buildRoot) {
+         include project.rootFiles
+     }
+@@ -178,7 +178,7 @@ task packageBuildResults(type: Tar) {
+     // See https://github.com/corretto/corretto-11/issues/129
+     from(jdkResultingImage) {
+         include 'legal/**'
+-        fileMode 0444
++        fileMode = 0444
+     }
+     into "amazon-corretto-${project.version.full}-alpine-linux-${arch_alias}"
+ }
+diff --git a/installers/linux/universal/deb/build.gradle b/installers/linux/universal/deb/build.gradle
+index 4daf46e8b14..3376e3c58d1 100644
+--- a/installers/linux/universal/deb/build.gradle
++++ b/installers/linux/universal/deb/build.gradle
+@@ -20,7 +20,7 @@
+  */
+ 
+ plugins {
+-    id 'nebula.ospackage' version 'latest.release'
++    id 'com.netflix.nebula.ospackage' version 'latest.release'
+ }
+ 
+ dependencies {
+@@ -57,22 +57,22 @@ def jinfoName = ".${jdkInstallationDirName}.jinfo"
+ ospackage {
+     // Valid version must start with a digit and only contain [A-Za-z0-9.+:~-]
+     // See http://manpages.ubuntu.com/manpages/artful/en/man5/deb-version.5.html
+-    version project.version.upstream
+-    release project.version.revision
+-
+-    url "${packageInfo.url}"
+-    vendor "${packageInfo.vendor}"
+-    packager "${packageInfo.packager}"
+-    license "${packageInfo.license}"
+-    buildHost "${packageInfo.buildHost}"
+-    maintainer "${packageInfo.maintainer}"
+-    packageGroup 'java'
+-    priority 'optional'
+-    user 'root'
+-    permissionGroup 'root'
+-    epoch 1
+-    arch arch_deb
+-    multiArch SAME
++    version = project.version.upstream
++    release = project.version.revision
++
++    url = "${packageInfo.url}"
++    vendor = "${packageInfo.vendor}"
++    packager = "${packageInfo.packager}"
++    license = "${packageInfo.license}"
++    buildHost = "${packageInfo.buildHost}"
++    maintainer = "${packageInfo.maintainer}"
++    packageGroup = 'java'
++    priority = 'optional'
++    user = 'root'
++    permissionGroup = 'root'
++    epoch = 1
++    arch = arch_deb
++    multiArch = SAME
+ }
+ 
+ /**
+@@ -127,13 +127,13 @@ task inflateJinfoTemplate(type: Copy) {
+  * distributions folder.
+  */
+ task generateJdkDeb(type: Deb) {
+-    description 'Create the DEB package for Corretto JDK'
++    description = 'Create the DEB package for Corretto JDK'
+     dependsOn inflateDebScriptTemplate
+     dependsOn inflateJinfoTemplate
+ 
+-    packageName jdkPackageName
+-    packageDescription "Amazon Corretto\'s packaging of the OpenJDK ${project.version.major} code."
+-    summary "Amazon Corretto ${project.version.major} development environment"
++    packageName = jdkPackageName
++    packageDescription = "Amazon Corretto\'s packaging of the OpenJDK ${project.version.major} code."
++    summary = "Amazon Corretto ${project.version.major} development environment"
+ 
+     postInstall file("$buildRoot/scripts/postin_jdk.sh")
+     preUninstall file("$buildRoot/scripts/preun_jdk.sh")
+@@ -191,13 +191,13 @@ task generateJdkDeb(type: Deb) {
+     // See https://github.com/corretto/corretto-11/issues/129
+     from("${jdkBinaryDir}/legal") {
+         into "${jdkHome}/legal"
+-        fileMode 0444
++        fileMode = 0444
+     }
+ 
+     if (!project.excludeReadmeJavaSE) {
+         from("${jdkBinaryDir}/README.JAVASE") {
+             into jdkHome
+-            fileMode 0444
++            fileMode = 0444
+         }
+     }
+ 
+diff --git a/installers/linux/universal/rpm/build.gradle b/installers/linux/universal/rpm/build.gradle
+index 50f55bb52c0..fbbe8f44bca 100644
+--- a/installers/linux/universal/rpm/build.gradle
++++ b/installers/linux/universal/rpm/build.gradle
+@@ -20,7 +20,7 @@
+  */
+ 
+ plugins {
+-    id 'nebula.ospackage' version 'latest.release'
++    id 'com.netflix.nebula.ospackage' version 'latest.release'
+ }
+ 
+ dependencies {
+@@ -51,20 +51,20 @@ def jdkBinaryDir = "${buildRoot}/${project.correttoJdkArchiveName}"
+ def jdkPackageName = "java-${project.version.major}-amazon-corretto-devel"
+ 
+ ospackage {
+-    version project.version.upstream
+-    release project.version.revision
+-
+-    url "${packageInfo.url}"
+-    vendor "${packageInfo.vendor}"
+-    packager "${packageInfo.packager}"
+-    license "${packageInfo.license}"
+-    buildHost "${packageInfo.buildHost}"
+-    user 'root'
+-    permissionGroup 'root'
+-    epoch 1
+-    arch arch_redline
+-    os LINUX
+-    type BINARY
++    version = project.version.upstream
++    release = project.version.revision
++
++    url = "${packageInfo.url}"
++    vendor = "${packageInfo.vendor}"
++    packager = "${packageInfo.packager}"
++    license = "${packageInfo.license}"
++    buildHost = "${packageInfo.buildHost}"
++    user = 'root'
++    permissionGroup = 'root'
++    epoch = 1
++    arch = arch_redline
++    os = LINUX
++    type = BINARY
+ }
+ 
+ /**
+@@ -100,14 +100,14 @@ task inflateRpmScriptTemplate(type: Copy) {
+  * distributions folder.
+  */
+ task generateJdkRpm(type: Rpm) {
+-    description 'Create the RPM package for Corretto JDK'
++    description = 'Create the RPM package for Corretto JDK'
+     dependsOn inflateRpmScriptTemplate
+-    packageName jdkPackageName
+-    packageDescription packageInfo.description
+-    summary "Amazon Corretto ${project.version.major} development environment"
+-    packageGroup 'Development/Tools'
++    packageName = jdkPackageName
++    packageDescription = packageInfo.description
++    summary = "Amazon Corretto ${project.version.major} development environment"
++    packageGroup = 'Development/Tools'
+     // Remove after https://github.com/nebula-plugins/gradle-ospackage-plugin/issues/401 is merged and released
+-    sourcePackage "${jdkPackageName}-${project.version.major}.${project.version.minor}.${project.version.security}.${project.version.build}-${project.version.revision}.src.rpm"
++    sourcePackage = "${jdkPackageName}-${project.version.major}.${project.version.minor}.${project.version.security}.${project.version.build}-${project.version.revision}.src.rpm"
+ 
+     prefix(jdkHome)
+     postInstall file("$buildRoot/scripts/postin_java.sh")
+@@ -146,13 +146,13 @@ task generateJdkRpm(type: Rpm) {
+     // See https://github.com/corretto/corretto-11/issues/129
+     from("${jdkBinaryDir}/legal") {
+         into "${jdkHome}/legal"
+-        fileMode 0444
++        fileMode = 0444
+     }
+ 
+     if (!project.excludeReadmeJavaSE) {
+         from("${jdkBinaryDir}/README.JAVASE") {
+             into jdkHome
+-            fileMode 0444
++            fileMode = 0444
+         }
+     }   
+ }
+diff --git a/installers/linux/universal/tar/build.gradle b/installers/linux/universal/tar/build.gradle
+index be5be844e38..0480a6a34c9 100644
+--- a/installers/linux/universal/tar/build.gradle
++++ b/installers/linux/universal/tar/build.gradle
+@@ -121,9 +121,9 @@ task bundleThirdPartyBinaries {
+ 
+ task packageTestImage(type: Tar) {
+     dependsOn createTestImage
+-    description 'Package test results'
+-    archiveName "${project.correttoTestImageArchiveName}.tar.gz"
+-    compression Compression.GZIP
++    description = 'Package test results'
++    archiveFileName = "${project.correttoTestImageArchiveName}.tar.gz"
++    compression = Compression.GZIP
+     from(testResultingImage) {
+         include '**'
+     }
+@@ -131,10 +131,10 @@ task packageTestImage(type: Tar) {
+ }
+ 
+ task packageDebugSymbols(type: Tar) {
+-    description 'Package debug results'
++    description = 'Package debug results'
+     dependsOn packageTestImage
+-    archiveName "${project.correttoDebugSymbolsArchiveName}.tar.gz"
+-    compression Compression.GZIP
++    archiveFileName = "${project.correttoDebugSymbolsArchiveName}.tar.gz"
++    compression = Compression.GZIP
+     from(jdkResultingImage) {
+         include 'bin/*.diz'
+         include 'lib/*.diz'
+@@ -144,11 +144,11 @@ task packageDebugSymbols(type: Tar) {
+ }
+ 
+ task packageBuildResults(type: Tar) {
+-    description 'Compresses the JDK image and puts the results in build/distributions.'
++    description = 'Compresses the JDK image and puts the results in build/distributions.'
+     dependsOn packageDebugSymbols
+     dependsOn bundleThirdPartyBinaries
+-    archiveName "${project.correttoJdkArchiveName}.tar.gz"
+-    compression Compression.GZIP
++    archiveFileName = "${project.correttoJdkArchiveName}.tar.gz"
++    compression = Compression.GZIP
+     from(buildRoot) {
+         include project.rootFiles
+         into project.correttoJdkArchiveName
+@@ -169,7 +169,7 @@ task packageBuildResults(type: Tar) {
+     // See https://github.com/corretto/corretto-11/issues/129
+     from("${jdkResultingImage}/legal") {
+         include '**'
+-        fileMode 0444
++        fileMode = 0444
+         into "${project.correttoJdkArchiveName}/legal"
+     }
+ }
diff --git a/pkgs/development/compilers/corretto/21/source.json b/pkgs/development/compilers/corretto/21/source.json
new file mode 100644
index 000000000000..dfce78457344
--- /dev/null
+++ b/pkgs/development/compilers/corretto/21/source.json
@@ -0,0 +1,6 @@
+{
+  "hash": "sha256-d62rXVgVlOM3M18c8GioFtMi/GhmCEMLQwy/EWAJW7I=",
+  "owner": "corretto",
+  "repo": "corretto-21",
+  "rev": "refs/tags/21.0.9.11.1"
+}
diff --git a/pkgs/development/compilers/corretto/25.nix b/pkgs/development/compilers/corretto/25.nix
deleted file mode 100644
index 1b9b5bdf5761..000000000000
--- a/pkgs/development/compilers/corretto/25.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  fetchFromGitHub,
-  gradle_9,
-  jdk25,
-  lib,
-  stdenv,
-  rsync,
-  pandoc,
-  runCommand,
-  testers,
-}:
-
-let
-  corretto = import ./mk-corretto.nix rec {
-    inherit
-      lib
-      stdenv
-      rsync
-      runCommand
-      testers
-      ;
-    jdk = jdk25;
-    gradle = gradle_9;
-    version = "25.0.1.9.1";
-    src = fetchFromGitHub {
-      owner = "corretto";
-      repo = "corretto-25";
-      rev = version;
-      hash = "sha256-eAjepqxp5LVQgP/HcxwwdjbXxy5jUOJC4HYntcHNX0o=";
-    };
-    extraNativeBuildInputs = [ pandoc ];
-  };
-in
-corretto.overrideAttrs (
-  final: prev: {
-    patches = (prev.patches or [ ]) ++ [
-      # See patches in openjdk/generic.nix.
-      ./remove_removal_of_wformat_during_test_compilation.patch
-    ];
-  }
-)
diff --git a/pkgs/development/compilers/corretto/25/remove_removal_of_wformat_during_test_compilation.patch b/pkgs/development/compilers/corretto/25/remove_removal_of_wformat_during_test_compilation.patch
new file mode 100644
index 000000000000..077fb2330e96
--- /dev/null
+++ b/pkgs/development/compilers/corretto/25/remove_removal_of_wformat_during_test_compilation.patch
@@ -0,0 +1,13 @@
+diff --git a/make/common/TestFilesCompilation.gmk b/make/common/TestFilesCompilation.gmk
+index fd1c54eaf..c1e240a19 100644
+--- a/make/common/TestFilesCompilation.gmk
++++ b/make/common/TestFilesCompilation.gmk
+@@ -112,7 +112,7 @@ define SetupTestFilesCompilationBody
+         CXXFLAGS := $$(TEST_CFLAGS) $$($1_CFLAGS) $$($1_CFLAGS_$$(name)), \
+         LD_SET_ORIGIN := $$($1_LD_SET_ORIGIN), \
+         LDFLAGS := $$($1_LDFLAGS) $$($1_LDFLAGS_$$(name)), \
+-        DISABLED_WARNINGS_gcc := format undef unused-but-set-variable \
++        DISABLED_WARNINGS_gcc := undef unused-but-set-variable \
+             unused-const-variable unused-function unused-value \
+             unused-variable, \
+         DISABLED_WARNINGS_clang := format-nonliteral \
diff --git a/pkgs/development/compilers/corretto/25/source.json b/pkgs/development/compilers/corretto/25/source.json
new file mode 100644
index 000000000000..eab0599d1ba6
--- /dev/null
+++ b/pkgs/development/compilers/corretto/25/source.json
@@ -0,0 +1,6 @@
+{
+  "hash": "sha256-eAjepqxp5LVQgP/HcxwwdjbXxy5jUOJC4HYntcHNX0o=",
+  "owner": "corretto",
+  "repo": "corretto-25",
+  "rev": "refs/tags/25.0.1.9.1"
+}
diff --git a/pkgs/development/compilers/corretto/corretto11-gradle8.patch b/pkgs/development/compilers/corretto/corretto11-gradle8.patch
deleted file mode 100644
index 2a5ead90a045..000000000000
--- a/pkgs/development/compilers/corretto/corretto11-gradle8.patch
+++ /dev/null
@@ -1,337 +0,0 @@
-diff --git a/build.gradle b/build.gradle
-index a589bb568..6e0164562 100644
---- a/build.gradle
-+++ b/build.gradle
-@@ -240,7 +240,7 @@ project(':prebuild') {
-     def generateToolMain = "build.tools.generatecacerts.GenerateCacerts"
- 
-     task copyToolSrc(type: Copy) {
--        description 'Copy utility tool source to the project root'
-+        description = 'Copy utility tool source to the project root'
-         from fileTree("$rootDir/make/jdk/src/classes") {
-             include 'build/tools/generatecacerts/*'
-         }
-@@ -250,7 +250,7 @@ project(':prebuild') {
-     task buildTool(type: JavaCompile) {
-         dependsOn copyToolSrc
-         source = fileTree(dir: preBuildSrc, include: '**/*.java')
--        destinationDir = file(classPath)
-+        destinationDirectory = file(classPath)
-         classpath = files(classPath)
-     }
- 
-@@ -260,7 +260,7 @@ project(':prebuild') {
- 
-         description = 'Generate Cacerts from JDK source'
-         classpath = files(classPath)
--        main = generateToolMain
-+        mainClass = generateToolMain
-         args = [jdkCaDir, project.caCerts]
-     }
- 
-@@ -291,9 +291,9 @@ project(':openjdksrc') {
-      * Compresses a snapshot of the source code used to perform the build.
-      */
-     task sourceDistributionTarball(type: Tar) {
--        description 'Assemble source files required for building and distributing Corretto.'
--        compression Compression.GZIP
--        archiveName sourceTar
-+        description = 'Assemble source files required for building and distributing Corretto.'
-+        compression = Compression.GZIP
-+        archiveFileName = sourceTar
-         from fileTree(rootDir) {
-             include 'LICENSE',
-                     'ADDITIONAL_LICENSE_INFO',
-diff --git a/installers/linux/al2/spec/build.gradle b/installers/linux/al2/spec/build.gradle
-index 598d658de..b99e94d83 100644
---- a/installers/linux/al2/spec/build.gradle
-+++ b/installers/linux/al2/spec/build.gradle
-@@ -62,8 +62,8 @@ task inflateRpmSpec {
- 
- task copySourceTar(type: Tar) {
-     dependsOn project.configurations.compile, inflateRpmSpec
--    compression Compression.GZIP
--    archiveName project.configurations.compile.singleFile.name
-+    compression = Compression.GZIP
-+    archiveFileName = project.configurations.compile.singleFile.name
-     from("$buildDir") {
-         include "java-${project.version.major}-amazon-corretto.spec"
-         into 'rpm'
-@@ -121,8 +121,8 @@ task inflateRpmSpecModular {
- 
- task copySourceTarModular(type: Tar) {
-     dependsOn project.configurations.compile, inflateRpmSpecModular
--    compression Compression.GZIP
--    archiveName project.configurations.compile.singleFile.name
-+    compression = Compression.GZIP
-+    archiveFileName = project.configurations.compile.singleFile.name
-     from("$buildDir") {
-         include "java-${project.version.major}-amazon-corretto-modular.spec"
-         into 'rpm'
-diff --git a/installers/linux/alpine/tar/build.gradle b/installers/linux/alpine/tar/build.gradle
-index 4867205e5..0c850d15f 100644
---- a/installers/linux/alpine/tar/build.gradle
-+++ b/installers/linux/alpine/tar/build.gradle
-@@ -143,9 +143,9 @@ task createTestImage(type: Exec) {
- 
- task packageTestImage(type: Tar) {
-     dependsOn createTestImage
--    description 'Package test results'
--    archiveName "amazon-corretto-testimage-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
--    compression Compression.GZIP
-+    description = 'Package test results'
-+    archiveFileName = "amazon-corretto-testimage-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
-+    compression = Compression.GZIP
-     from(testResultingImage) {
-         include '**'
-     }
-@@ -155,9 +155,9 @@ task packageTestImage(type: Tar) {
- 
- task packageDebugSymbols(type: Tar) {
-     dependsOn packageTestImage
--    description 'Package debug symbols'
--    archiveName "amazon-corretto-debugsymbols-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
--    compression Compression.GZIP
-+    description = 'Package debug symbols'
-+    archiveFileName = "amazon-corretto-debugsymbols-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
-+    compression = Compression.GZIP
-     from(jdkResultingImage) {
-         include 'bin/*.diz'
-         include 'lib/*.diz'
-@@ -167,12 +167,12 @@ task packageDebugSymbols(type: Tar) {
- }
- 
- task packageBuildResults(type: Tar) {
--    description 'Compresses the JDK image and puts the results in build/distributions.'
-+    description = 'Compresses the JDK image and puts the results in build/distributions.'
-     dependsOn packageDebugSymbols
-     dependsOn bundleThirdPartyBinaries
-     dependsOn importAmazonCacerts
--    archiveName "amazon-corretto-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
--    compression Compression.GZIP
-+    archiveFileName = "amazon-corretto-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
-+    compression = Compression.GZIP
-     from(buildRoot) {
-         include 'ADDITIONAL_LICENSE_INFO'
-         include 'ASSEMBLY_EXCEPTION'
-@@ -196,7 +196,7 @@ task packageBuildResults(type: Tar) {
-     // See https://github.com/corretto/corretto-11/issues/129
-     from(jdkResultingImage) {
-         include 'legal/**'
--        fileMode 0444
-+        fileMode = 0444
-     }
-     into "amazon-corretto-${project.version.full}-alpine-linux-${arch_alias}"
- }
-diff --git a/installers/linux/universal/deb/build.gradle b/installers/linux/universal/deb/build.gradle
-index 565cd7c2b..f2cc09982 100644
---- a/installers/linux/universal/deb/build.gradle
-+++ b/installers/linux/universal/deb/build.gradle
-@@ -20,7 +20,7 @@
-  */
- 
- plugins {
--    id 'nebula.ospackage' version 'latest.release'
-+    id 'com.netflix.nebula.ospackage' version 'latest.release'
- }
- 
- dependencies {
-@@ -57,22 +57,22 @@ def jinfoName = ".${jdkInstallationDirName}.jinfo"
- ospackage {
-     // Valid version must start with a digit and only contain [A-Za-z0-9.+:~-]
-     // See http://manpages.ubuntu.com/manpages/artful/en/man5/deb-version.5.html
--    version project.version.upstream
--    release project.version.revision
--
--    url "${packageInfo.url}"
--    vendor "${packageInfo.vendor}"
--    packager "${packageInfo.packager}"
--    license "${packageInfo.license}"
--    buildHost "${packageInfo.buildHost}"
--    maintainer "${packageInfo.maintainer}"
--    packageGroup 'java'
--    priority 'optional'
--    user 'root'
--    permissionGroup 'root'
--    epoch 1
--    arch arch_deb
--    multiArch SAME
-+    version = project.version.upstream
-+    release = project.version.revision
-+
-+    url = "${packageInfo.url}"
-+    vendor = "${packageInfo.vendor}"
-+    packager = "${packageInfo.packager}"
-+    license = "${packageInfo.license}"
-+    buildHost = "${packageInfo.buildHost}"
-+    maintainer = "${packageInfo.maintainer}"
-+    packageGroup = 'java'
-+    priority = 'optional'
-+    user = 'root'
-+    permissionGroup = 'root'
-+    epoch = 1
-+    arch = arch_deb
-+    multiArch = SAME
- }
- 
- /**
-@@ -129,13 +129,13 @@ task inflateJinfoTemplate(type: Copy) {
-  * distributions folder.
-  */
- task generateJdkDeb(type: Deb) {
--    description 'Create the DEB package for Corretto JDK'
-+    description = 'Create the DEB package for Corretto JDK'
-     dependsOn inflateDebScriptTemplate
-     dependsOn inflateJinfoTemplate
- 
--    packageName jdkPackageName
--    packageDescription "Amazon Corretto\'s packaging of the OpenJDK ${project.version.major} code."
--    summary "Amazon Corretto ${project.version.major} development environment"
-+    packageName = jdkPackageName
-+    packageDescription = "Amazon Corretto\'s packaging of the OpenJDK ${project.version.major} code."
-+    summary = "Amazon Corretto ${project.version.major} development environment"
- 
-     postInstall file("$buildRoot/scripts/postin_jdk.sh")
-     preUninstall file("$buildRoot/scripts/preun_jdk.sh")
-diff --git a/installers/linux/universal/rpm/build.gradle b/installers/linux/universal/rpm/build.gradle
-index c309c8ddb..346bcc21e 100644
---- a/installers/linux/universal/rpm/build.gradle
-+++ b/installers/linux/universal/rpm/build.gradle
-@@ -20,7 +20,7 @@
-  */
- 
- plugins {
--    id 'nebula.ospackage' version 'latest.release'
-+    id 'com.netflix.nebula.ospackage' version 'latest.release'
- }
- 
- dependencies {
-@@ -51,20 +51,20 @@ def jdkBinaryDir = "${buildRoot}/${project.correttoJdkArchiveName}"
- def jdkPackageName = "java-${project.version.major}-amazon-corretto-devel"
- 
- ospackage {
--    version project.version.upstream
--    release project.version.revision
--
--    url "${packageInfo.url}"
--    vendor "${packageInfo.vendor}"
--    packager "${packageInfo.packager}"
--    license "${packageInfo.license}"
--    buildHost "${packageInfo.buildHost}"
--    user 'root'
--    permissionGroup 'root'
--    epoch 1
--    arch arch_redline
--    os LINUX
--    type BINARY
-+    version = project.version.upstream
-+    release = project.version.revision
-+
-+    url = "${packageInfo.url}"
-+    vendor = "${packageInfo.vendor}"
-+    packager = "${packageInfo.packager}"
-+    license = "${packageInfo.license}"
-+    buildHost = "${packageInfo.buildHost}"
-+    user = 'root'
-+    permissionGroup = 'root'
-+    epoch = 1
-+    arch = arch_redline
-+    os = LINUX
-+    type = BINARY
- }
- 
- /**
-@@ -101,14 +101,14 @@ task inflateRpmScriptTemplate(type: Copy) {
-  * distributions folder.
-  */
- task generateJdkRpm(type: Rpm) {
--    description 'Create the RPM package for Corretto JDK'
-+    description = 'Create the RPM package for Corretto JDK'
-     dependsOn inflateRpmScriptTemplate
--    packageName jdkPackageName
--    packageDescription packageInfo.description
--    summary "Amazon Corretto ${project.version.major} development environment"
--    packageGroup 'Development/Tools'
-+    packageName = jdkPackageName
-+    packageDescription = packageInfo.description
-+    summary = "Amazon Corretto ${project.version.major} development environment"
-+    packageGroup = 'Development/Tools'
-     // Remove after https://github.com/nebula-plugins/gradle-ospackage-plugin/issues/401 is merged and released
--    sourcePackage "${jdkPackageName}-${project.version.major}.${project.version.minor}.${project.version.security}.${project.version.build}-${project.version.revision}.src.rpm"
-+    sourcePackage = "${jdkPackageName}-${project.version.major}.${project.version.minor}.${project.version.security}.${project.version.build}-${project.version.revision}.src.rpm"
- 
-     prefix(jdkHome)
-     postInstall file("$buildRoot/scripts/postin_java.sh")
-diff --git a/installers/linux/universal/tar/build.gradle b/installers/linux/universal/tar/build.gradle
-index 72236d92c..e825a7594 100644
---- a/installers/linux/universal/tar/build.gradle
-+++ b/installers/linux/universal/tar/build.gradle
-@@ -85,7 +85,7 @@ task copySource(type: Exec) {
-             "${project.rootDir}/", buildRoot
- }
- 
--/** 
-+/**
-  * Scan the patches folder for any .patch that needs
-  * to be applied before start building.
-  */
-@@ -106,7 +106,7 @@ task configureBuild(type: Exec) {
-     workingDir "$buildRoot"
- 
-     def isArmv7 = project.hasProperty("armv7") ? Boolean.valueOf("${project.getProperty('armv7')}") : false
--    def zlibFlag = isArmv7 ? "--with-zlib=bundled" : "--with-zlib=system" 
-+    def zlibFlag = isArmv7 ? "--with-zlib=bundled" : "--with-zlib=system"
- 
-     // Platform specific flags
-     def command = ['bash', 'configure',
-@@ -156,9 +156,9 @@ task createTestImage(type: Exec) {
- 
- task packageTestImage(type: Tar) {
-     dependsOn createTestImage
--    description 'Package test results'
--    archiveName "${project.correttoTestImageArchiveName}.tar.gz"
--    compression Compression.GZIP
-+    description = 'Package test results'
-+    archiveFileName = "${project.correttoTestImageArchiveName}.tar.gz"
-+    compression = Compression.GZIP
-     from(testResultingImage) {
-         include '**'
-     }
-@@ -166,10 +166,10 @@ task packageTestImage(type: Tar) {
- }
- 
- task packageDebugSymbols(type: Tar) {
--    description 'Package debug results'
-+    description = 'Package debug results'
-     dependsOn packageTestImage
--    archiveName "${project.correttoDebugSymbolsArchiveName}.tar.gz"
--    compression Compression.GZIP
-+    archiveFileName = "${project.correttoDebugSymbolsArchiveName}.tar.gz"
-+    compression = Compression.GZIP
-     from(jdkResultingImage) {
-         include 'bin/*.diz'
-         include 'lib/*.diz'
-@@ -179,11 +179,11 @@ task packageDebugSymbols(type: Tar) {
- }
- 
- task packageBuildResults(type: Tar) {
--    description 'Compresses the JDK image and puts the results in build/distributions.'
-+    description = 'Compresses the JDK image and puts the results in build/distributions.'
-     dependsOn packageDebugSymbols
-     dependsOn bundleThirdPartyBinaries
--    archiveName "${project.correttoJdkArchiveName}.tar.gz"
--    compression Compression.GZIP
-+    archiveFileName = "${project.correttoJdkArchiveName}.tar.gz"
-+    compression = Compression.GZIP
-     from(buildRoot) {
-         include 'ADDITIONAL_LICENSE_INFO'
-         include 'ASSEMBLY_EXCEPTION'
-@@ -209,7 +209,7 @@ task packageBuildResults(type: Tar) {
-     // See https://github.com/corretto/corretto-11/issues/129
-     from("${jdkResultingImage}/legal") {
-         include '**'
--        fileMode 0444
-+        fileMode = 0444
-         into "${project.correttoJdkArchiveName}/legal"
-     }
- }
diff --git a/pkgs/development/compilers/corretto/corretto17-gradle8.patch b/pkgs/development/compilers/corretto/corretto17-gradle8.patch
deleted file mode 100644
index fbce320b53a1..000000000000
--- a/pkgs/development/compilers/corretto/corretto17-gradle8.patch
+++ /dev/null
@@ -1,290 +0,0 @@
-diff --git a/build.gradle b/build.gradle
-index f678379aa..62df526d4 100644
---- a/build.gradle
-+++ b/build.gradle
-@@ -231,7 +231,7 @@ project(':prebuild') {
-     def generateToolMain = "build.tools.generatecacerts.GenerateCacerts"
- 
-     task copyToolSrc(type: Copy) {
--        description 'Copy utility tool source to the project root'
-+        description = 'Copy utility tool source to the project root'
-         from fileTree("$rootDir/make/jdk/src/classes") {
-             include 'build/tools/generatecacerts/*'
-         }
-@@ -241,7 +241,7 @@ project(':prebuild') {
-     task buildTool(type: JavaCompile) {
-         dependsOn copyToolSrc
-         source = fileTree(dir: preBuildSrc, include: '**/*.java')
--        destinationDir = file(classPath)
-+        destinationDirectory = file(classPath)
-         classpath = files(classPath)
-     }
- 
-@@ -282,9 +282,9 @@ project(':openjdksrc') {
-      * Compresses a snapshot of the source code used to perform the build.
-      */
-     task sourceDistributionTarball(type: Tar) {
--        description 'Assemble source files required for building and distributing Corretto.'
--        compression Compression.GZIP
--        archiveName sourceTar
-+        description = 'Assemble source files required for building and distributing Corretto.'
-+        compression = Compression.GZIP
-+        archiveFileName = sourceTar
-         from fileTree(rootDir) {
-             include 'LICENSE',
-                     'ADDITIONAL_LICENSE_INFO',
-diff --git a/installers/linux/al2/spec/build.gradle b/installers/linux/al2/spec/build.gradle
-index a5a1b9a7c..201283213 100644
---- a/installers/linux/al2/spec/build.gradle
-+++ b/installers/linux/al2/spec/build.gradle
-@@ -62,8 +62,8 @@ task inflateRpmSpec {
- 
- task copySourceTar(type: Tar) {
-     dependsOn project.configurations.compile, inflateRpmSpec
--    compression Compression.GZIP
--    archiveName project.configurations.compile.singleFile.name
-+    compression = Compression.GZIP
-+    archiveFileName = project.configurations.compile.singleFile.name
-     from("$buildDir") {
-         include "java-${project.version.major}-amazon-corretto.spec"
-         into 'rpm'
-diff --git a/installers/linux/alpine/tar/build.gradle b/installers/linux/alpine/tar/build.gradle
-index d0f95bd42..60bc9d40a 100644
---- a/installers/linux/alpine/tar/build.gradle
-+++ b/installers/linux/alpine/tar/build.gradle
-@@ -132,9 +132,9 @@ task bundleThirdPartyBinaries {
- 
- task packageTestImage(type: Tar) {
-     dependsOn createTestImage
--    description 'Package test results'
--    archiveName "amazon-corretto-testimage-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
--    compression Compression.GZIP
-+    description = 'Package test results'
-+    archiveFileName = "amazon-corretto-testimage-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
-+    compression = Compression.GZIP
-     from(testResultingImage) {
-         include '**'
-     }
-@@ -143,9 +143,9 @@ task packageTestImage(type: Tar) {
- 
- task packageDebugSymbols(type: Tar) {
-     dependsOn packageTestImage
--    description 'Package debug symbols'
--    archiveName "amazon-corretto-debugsymbols-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
--    compression Compression.GZIP
-+    description = 'Package debug symbols'
-+    archiveFileName = "amazon-corretto-debugsymbols-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
-+    compression = Compression.GZIP
-     from(jdkResultingImage) {
-         include 'bin/*.diz'
-         include 'lib/*.diz'
-@@ -155,12 +155,12 @@ task packageDebugSymbols(type: Tar) {
- }
- 
- task packageBuildResults(type: Tar) {
--    description 'Compresses the JDK image and puts the results in build/distributions.'
-+    description = 'Compresses the JDK image and puts the results in build/distributions.'
-     dependsOn packageDebugSymbols
-     dependsOn executeBuild
-     dependsOn bundleThirdPartyBinaries
--    archiveName "amazon-corretto-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
--    compression Compression.GZIP
-+    archiveFileName = "amazon-corretto-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
-+    compression = Compression.GZIP
-     from(buildRoot) {
-         include 'ADDITIONAL_LICENSE_INFO'
-         include 'ASSEMBLY_EXCEPTION'
-diff --git a/installers/linux/universal/deb/build.gradle b/installers/linux/universal/deb/build.gradle
-index 118ad0b74..54f7e0c50 100644
---- a/installers/linux/universal/deb/build.gradle
-+++ b/installers/linux/universal/deb/build.gradle
-@@ -20,7 +20,7 @@
-  */
- 
- plugins {
--    id 'nebula.ospackage' version 'latest.release'
-+    id 'com.netflix.nebula.ospackage' version 'latest.release'
- }
- 
- dependencies {
-@@ -54,22 +54,22 @@ def jinfoName = ".${jdkInstallationDirName}.jinfo"
- ospackage {
-     // Valid version must start with a digit and only contain [A-Za-z0-9.+:~-]
-     // See http://manpages.ubuntu.com/manpages/artful/en/man5/deb-version.5.html
--    version project.version.upstream
--    release project.version.revision
--
--    url "${packageInfo.url}"
--    vendor "${packageInfo.vendor}"
--    packager "${packageInfo.packager}"
--    license "${packageInfo.license}"
--    buildHost "${packageInfo.buildHost}"
--    maintainer "${packageInfo.maintainer}"
--    packageGroup 'java'
--    priority 'optional'
--    user 'root'
--    permissionGroup 'root'
--    epoch 1
--    arch arch_deb
--    multiArch SAME
-+    version = project.version.upstream
-+    release = project.version.revision
-+
-+    url = "${packageInfo.url}"
-+    vendor = "${packageInfo.vendor}"
-+    packager = "${packageInfo.packager}"
-+    license = "${packageInfo.license}"
-+    buildHost = "${packageInfo.buildHost}"
-+    maintainer = "${packageInfo.maintainer}"
-+    packageGroup = 'java'
-+    priority = 'optional'
-+    user = 'root'
-+    permissionGroup = 'root'
-+    epoch = 1
-+    arch = arch_deb
-+    multiArch = SAME
- }
- 
- /**
-@@ -124,13 +124,13 @@ task inflateJinfoTemplate(type: Copy) {
-  * distributions folder.
-  */
- task generateJdkDeb(type: Deb) {
--    description 'Create the DEB package for Corretto JDK'
-+    description = 'Create the DEB package for Corretto JDK'
-     dependsOn inflateDebScriptTemplate
-     dependsOn inflateJinfoTemplate
- 
--    packageName jdkPackageName
--    packageDescription "Amazon Corretto\'s packaging of the OpenJDK ${project.version.major} code."
--    summary "Amazon Corretto ${project.version.major} development environment"
-+    packageName = jdkPackageName
-+    packageDescription = "Amazon Corretto\'s packaging of the OpenJDK ${project.version.major} code."
-+    summary = "Amazon Corretto ${project.version.major} development environment"
- 
-     postInstall file("$buildRoot/scripts/postin_jdk.sh")
-     preUninstall file("$buildRoot/scripts/preun_jdk.sh")
-diff --git a/installers/linux/universal/rpm/build.gradle b/installers/linux/universal/rpm/build.gradle
-index 2883b16ac..ed914b679 100644
---- a/installers/linux/universal/rpm/build.gradle
-+++ b/installers/linux/universal/rpm/build.gradle
-@@ -20,7 +20,7 @@
-  */
- 
- plugins {
--    id 'nebula.ospackage' version 'latest.release'
-+    id 'com.netflix.nebula.ospackage' version 'latest.release'
- }
- 
- dependencies {
-@@ -48,20 +48,20 @@ def jdkBinaryDir = "${buildRoot}/${project.correttoJdkArchiveName}"
- def jdkPackageName = "java-${project.version.major}-amazon-corretto-devel"
- 
- ospackage {
--    version project.version.upstream
--    release project.version.revision
--
--    url "${packageInfo.url}"
--    vendor "${packageInfo.vendor}"
--    packager "${packageInfo.packager}"
--    license "${packageInfo.license}"
--    buildHost "${packageInfo.buildHost}"
--    user 'root'
--    permissionGroup 'root'
--    epoch 1
--    arch arch_redline
--    os LINUX
--    type BINARY
-+    version = project.version.upstream
-+    release = project.version.revision
-+
-+    url = "${packageInfo.url}"
-+    vendor = "${packageInfo.vendor}"
-+    packager = "${packageInfo.packager}"
-+    license = "${packageInfo.license}"
-+    buildHost = "${packageInfo.buildHost}"
-+    user = 'root'
-+    permissionGroup = 'root'
-+    epoch = 1
-+    arch = arch_redline
-+    os = LINUX
-+    type = BINARY
- }
- 
- /**
-@@ -97,14 +97,14 @@ task inflateRpmScriptTemplate(type: Copy) {
-  * distributions folder.
-  */
- task generateJdkRpm(type: Rpm) {
--    description 'Create the RPM package for Corretto JDK'
-+    description = 'Create the RPM package for Corretto JDK'
-     dependsOn inflateRpmScriptTemplate
--    packageName jdkPackageName
--    packageDescription packageInfo.description
--    summary "Amazon Corretto ${project.version.major} development environment"
--    packageGroup 'Development/Tools'
-+    packageName = jdkPackageName
-+    packageDescription = packageInfo.description
-+    summary = "Amazon Corretto ${project.version.major} development environment"
-+    packageGroup = 'Development/Tools'
-     // Remove after https://github.com/nebula-plugins/gradle-ospackage-plugin/issues/401 is merged and released
--    sourcePackage "${jdkPackageName}-${project.version.major}.${project.version.minor}.${project.version.security}.${project.version.build}-${project.version.revision}.src.rpm"
-+    sourcePackage = "${jdkPackageName}-${project.version.major}.${project.version.minor}.${project.version.security}.${project.version.build}-${project.version.revision}.src.rpm"
- 
-     prefix(jdkHome)
-     postInstall file("$buildRoot/scripts/postin_java.sh")
-diff --git a/installers/linux/universal/tar/build.gradle b/installers/linux/universal/tar/build.gradle
-index 17491d830..9ec3280e6 100644
---- a/installers/linux/universal/tar/build.gradle
-+++ b/installers/linux/universal/tar/build.gradle
-@@ -122,9 +122,9 @@ task bundleThirdPartyBinaries {
- 
- task packageTestImage(type: Tar) {
-     dependsOn createTestImage
--    description 'Package test results'
--    archiveName "${project.correttoTestImageArchiveName}.tar.gz"
--    compression Compression.GZIP
-+    description = 'Package test results'
-+    archiveFileName = "${project.correttoTestImageArchiveName}.tar.gz"
-+    compression = Compression.GZIP
-     from(testResultingImage) {
-         include '**'
-     }
-@@ -132,10 +132,10 @@ task packageTestImage(type: Tar) {
- }
- 
- task packageDebugSymbols(type: Tar) {
--    description 'Package debug results'
-+    description = 'Package debug results'
-     dependsOn packageTestImage
--    archiveName "${project.correttoDebugSymbolsArchiveName}.tar.gz"
--    compression Compression.GZIP
-+    archiveFileName = "${project.correttoDebugSymbolsArchiveName}.tar.gz"
-+    compression = Compression.GZIP
-     from(jdkResultingImage) {
-         include 'bin/*.diz'
-         include 'lib/*.diz'
-@@ -145,11 +145,11 @@ task packageDebugSymbols(type: Tar) {
- }
- 
- task packageBuildResults(type: Tar) {
--    description 'Compresses the JDK image and puts the results in build/distributions.'
-+    description = 'Compresses the JDK image and puts the results in build/distributions.'
-     dependsOn packageDebugSymbols
-     dependsOn bundleThirdPartyBinaries
--    archiveName "${project.correttoJdkArchiveName}.tar.gz"
--    compression Compression.GZIP
-+    archiveFileName = "${project.correttoJdkArchiveName}.tar.gz"
-+    compression = Compression.GZIP
-     from(buildRoot) {
-         include 'ADDITIONAL_LICENSE_INFO'
-         include 'ASSEMBLY_EXCEPTION'
-@@ -175,7 +175,7 @@ task packageBuildResults(type: Tar) {
-     // See https://github.com/corretto/corretto-11/issues/129
-     from("${jdkResultingImage}/legal") {
-         include '**'
--        fileMode 0444
-+        fileMode = 0444
-         into "${project.correttoJdkArchiveName}/legal"
-     }
- }
diff --git a/pkgs/development/compilers/corretto/corretto21-gradle8.patch b/pkgs/development/compilers/corretto/corretto21-gradle8.patch
deleted file mode 100644
index c5a5c02e1d05..000000000000
--- a/pkgs/development/compilers/corretto/corretto21-gradle8.patch
+++ /dev/null
@@ -1,340 +0,0 @@
-diff --git a/build.gradle b/build.gradle
-index 61d5c8f8b48..2102e8921bd 100644
---- a/build.gradle
-+++ b/build.gradle
-@@ -257,7 +257,7 @@ project(':prebuild') {
-     def generateToolMain = "build.tools.generatecacerts.GenerateCacerts"
- 
-     task copyToolSrc(type: Copy) {
--        description 'Copy utility tool source to the project root'
-+        description = 'Copy utility tool source to the project root'
-         from fileTree("$rootDir/make/jdk/src/classes") {
-             include 'build/tools/generatecacerts/*'
-         }
-@@ -267,7 +267,7 @@ project(':prebuild') {
-     task buildTool(type: JavaCompile) {
-         dependsOn copyToolSrc
-         source = fileTree(dir: preBuildSrc, include: '**/*.java')
--        destinationDir = file(classPath)
-+        destinationDirectory = file(classPath)
-         classpath = files(classPath)
-     }
- 
-@@ -280,7 +280,7 @@ project(':prebuild') {
- 
-         // See commit for [JDK-8275252](https://github.com/corretto/corretto-jdk/commit/bd2b41dd7062c50f3aaebec2137d5fdd9546c120)
-         jvmArgs = ['-Dkeystore.pkcs12.certProtectionAlgorithm=NONE', '-Dkeystore.pkcs12.macAlgorithm=NONE']
--        main = generateToolMain
-+        mainClass = generateToolMain
-         args = [jdkCaDir, project.caCerts]
-     }
- 
-@@ -311,9 +311,9 @@ project(':openjdksrc') {
-      * Compresses a snapshot of the source code used to perform the build.
-      */
-     task sourceDistributionTarball(type: Tar) {
--        description 'Assemble source files required for building and distributing Corretto.'
--        compression Compression.GZIP
--        archiveName sourceTar
-+        description = 'Assemble source files required for building and distributing Corretto.'
-+        compression = Compression.GZIP
-+        archiveFileName = sourceTar
-         def sourceTarRootFiles = ['LICENSE',
-                     'ADDITIONAL_LICENSE_INFO',
-                     'README',
-diff --git a/installers/linux/al2/spec/build.gradle b/installers/linux/al2/spec/build.gradle
-index 1df0004cbac..1b5dd56d7fd 100644
---- a/installers/linux/al2/spec/build.gradle
-+++ b/installers/linux/al2/spec/build.gradle
-@@ -63,8 +63,8 @@ task inflateRpmSpec {
- 
- task copySourceTar(type: Tar) {
-     dependsOn project.configurations.compile, inflateRpmSpec
--    compression Compression.GZIP
--    archiveName project.configurations.compile.singleFile.name
-+    compression = Compression.GZIP
-+    archiveFileName = project.configurations.compile.singleFile.name
-     from("$buildDir") {
-         include "java-${project.version.major}-amazon-corretto.spec"
-         into 'rpm'
-diff --git a/installers/linux/alpine/tar/build.gradle b/installers/linux/alpine/tar/build.gradle
-index 5b88041eebb..5b0c05f81d0 100644
---- a/installers/linux/alpine/tar/build.gradle
-+++ b/installers/linux/alpine/tar/build.gradle
-@@ -131,9 +131,9 @@ task bundleThirdPartyBinaries {
- 
- task packageTestImage(type: Tar) {
-     dependsOn createTestImage
--    description 'Package test results'
--    archiveName "amazon-corretto-testimage-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
--    compression Compression.GZIP
-+    description = 'Package test results'
-+    archiveFileName = "amazon-corretto-testimage-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
-+    compression = Compression.GZIP
-     from(testResultingImage) {
-         include '**'
-     }
-@@ -142,9 +142,9 @@ task packageTestImage(type: Tar) {
- 
- task packageDebugSymbols(type: Tar) {
-     dependsOn packageTestImage
--    description 'Package debug symbols'
--    archiveName "amazon-corretto-debugsymbols-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
--    compression Compression.GZIP
-+    description = 'Package debug symbols'
-+    archiveFileName = "amazon-corretto-debugsymbols-${project.version.full}-alpine-linux-${arch_alias}.tar.gz"
-+    compression = Compression.GZIP
-     from(jdkResultingImage) {
-         include 'bin/*.diz'
-         include 'lib/*.diz'
-@@ -154,12 +154,12 @@ task packageDebugSymbols(type: Tar) {
- }
- 
- task packageBuildResults(type: Tar) {
--    description 'Compresses the JDK image and puts the results in build/distributions.'
-+    description = 'Compresses the JDK image and puts the results in build/distributions.'
-     dependsOn packageDebugSymbols
-     dependsOn executeBuild
-     dependsOn bundleThirdPartyBinaries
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
-diff --git a/installers/linux/universal/deb/build.gradle b/installers/linux/universal/deb/build.gradle
-index 4daf46e8b14..3376e3c58d1 100644
---- a/installers/linux/universal/deb/build.gradle
-+++ b/installers/linux/universal/deb/build.gradle
-@@ -20,7 +20,7 @@
-  */
- 
- plugins {
--    id 'nebula.ospackage' version 'latest.release'
-+    id 'com.netflix.nebula.ospackage' version 'latest.release'
- }
- 
- dependencies {
-@@ -57,22 +57,22 @@ def jinfoName = ".${jdkInstallationDirName}.jinfo"
- ospackage {
-     // Valid version must start with a digit and only contain [A-Za-z0-9.+:~-]
-     // See http://manpages.ubuntu.com/manpages/artful/en/man5/deb-version.5.html
--    version project.version.upstream
--    release project.version.revision
--
--    url "${packageInfo.url}"
--    vendor "${packageInfo.vendor}"
--    packager "${packageInfo.packager}"
--    license "${packageInfo.license}"
--    buildHost "${packageInfo.buildHost}"
--    maintainer "${packageInfo.maintainer}"
--    packageGroup 'java'
--    priority 'optional'
--    user 'root'
--    permissionGroup 'root'
--    epoch 1
--    arch arch_deb
--    multiArch SAME
-+    version = project.version.upstream
-+    release = project.version.revision
-+
-+    url = "${packageInfo.url}"
-+    vendor = "${packageInfo.vendor}"
-+    packager = "${packageInfo.packager}"
-+    license = "${packageInfo.license}"
-+    buildHost = "${packageInfo.buildHost}"
-+    maintainer = "${packageInfo.maintainer}"
-+    packageGroup = 'java'
-+    priority = 'optional'
-+    user = 'root'
-+    permissionGroup = 'root'
-+    epoch = 1
-+    arch = arch_deb
-+    multiArch = SAME
- }
- 
- /**
-@@ -127,13 +127,13 @@ task inflateJinfoTemplate(type: Copy) {
-  * distributions folder.
-  */
- task generateJdkDeb(type: Deb) {
--    description 'Create the DEB package for Corretto JDK'
-+    description = 'Create the DEB package for Corretto JDK'
-     dependsOn inflateDebScriptTemplate
-     dependsOn inflateJinfoTemplate
- 
--    packageName jdkPackageName
--    packageDescription "Amazon Corretto\'s packaging of the OpenJDK ${project.version.major} code."
--    summary "Amazon Corretto ${project.version.major} development environment"
-+    packageName = jdkPackageName
-+    packageDescription = "Amazon Corretto\'s packaging of the OpenJDK ${project.version.major} code."
-+    summary = "Amazon Corretto ${project.version.major} development environment"
- 
-     postInstall file("$buildRoot/scripts/postin_jdk.sh")
-     preUninstall file("$buildRoot/scripts/preun_jdk.sh")
-@@ -191,13 +191,13 @@ task generateJdkDeb(type: Deb) {
-     // See https://github.com/corretto/corretto-11/issues/129
-     from("${jdkBinaryDir}/legal") {
-         into "${jdkHome}/legal"
--        fileMode 0444
-+        fileMode = 0444
-     }
- 
-     if (!project.excludeReadmeJavaSE) {
-         from("${jdkBinaryDir}/README.JAVASE") {
-             into jdkHome
--            fileMode 0444
-+            fileMode = 0444
-         }
-     }
- 
-diff --git a/installers/linux/universal/rpm/build.gradle b/installers/linux/universal/rpm/build.gradle
-index 50f55bb52c0..fbbe8f44bca 100644
---- a/installers/linux/universal/rpm/build.gradle
-+++ b/installers/linux/universal/rpm/build.gradle
-@@ -20,7 +20,7 @@
-  */
- 
- plugins {
--    id 'nebula.ospackage' version 'latest.release'
-+    id 'com.netflix.nebula.ospackage' version 'latest.release'
- }
- 
- dependencies {
-@@ -51,20 +51,20 @@ def jdkBinaryDir = "${buildRoot}/${project.correttoJdkArchiveName}"
- def jdkPackageName = "java-${project.version.major}-amazon-corretto-devel"
- 
- ospackage {
--    version project.version.upstream
--    release project.version.revision
--
--    url "${packageInfo.url}"
--    vendor "${packageInfo.vendor}"
--    packager "${packageInfo.packager}"
--    license "${packageInfo.license}"
--    buildHost "${packageInfo.buildHost}"
--    user 'root'
--    permissionGroup 'root'
--    epoch 1
--    arch arch_redline
--    os LINUX
--    type BINARY
-+    version = project.version.upstream
-+    release = project.version.revision
-+
-+    url = "${packageInfo.url}"
-+    vendor = "${packageInfo.vendor}"
-+    packager = "${packageInfo.packager}"
-+    license = "${packageInfo.license}"
-+    buildHost = "${packageInfo.buildHost}"
-+    user = 'root'
-+    permissionGroup = 'root'
-+    epoch = 1
-+    arch = arch_redline
-+    os = LINUX
-+    type = BINARY
- }
- 
- /**
-@@ -100,14 +100,14 @@ task inflateRpmScriptTemplate(type: Copy) {
-  * distributions folder.
-  */
- task generateJdkRpm(type: Rpm) {
--    description 'Create the RPM package for Corretto JDK'
-+    description = 'Create the RPM package for Corretto JDK'
-     dependsOn inflateRpmScriptTemplate
--    packageName jdkPackageName
--    packageDescription packageInfo.description
--    summary "Amazon Corretto ${project.version.major} development environment"
--    packageGroup 'Development/Tools'
-+    packageName = jdkPackageName
-+    packageDescription = packageInfo.description
-+    summary = "Amazon Corretto ${project.version.major} development environment"
-+    packageGroup = 'Development/Tools'
-     // Remove after https://github.com/nebula-plugins/gradle-ospackage-plugin/issues/401 is merged and released
--    sourcePackage "${jdkPackageName}-${project.version.major}.${project.version.minor}.${project.version.security}.${project.version.build}-${project.version.revision}.src.rpm"
-+    sourcePackage = "${jdkPackageName}-${project.version.major}.${project.version.minor}.${project.version.security}.${project.version.build}-${project.version.revision}.src.rpm"
- 
-     prefix(jdkHome)
-     postInstall file("$buildRoot/scripts/postin_java.sh")
-@@ -146,13 +146,13 @@ task generateJdkRpm(type: Rpm) {
-     // See https://github.com/corretto/corretto-11/issues/129
-     from("${jdkBinaryDir}/legal") {
-         into "${jdkHome}/legal"
--        fileMode 0444
-+        fileMode = 0444
-     }
- 
-     if (!project.excludeReadmeJavaSE) {
-         from("${jdkBinaryDir}/README.JAVASE") {
-             into jdkHome
--            fileMode 0444
-+            fileMode = 0444
-         }
-     }   
- }
-diff --git a/installers/linux/universal/tar/build.gradle b/installers/linux/universal/tar/build.gradle
-index be5be844e38..0480a6a34c9 100644
---- a/installers/linux/universal/tar/build.gradle
-+++ b/installers/linux/universal/tar/build.gradle
-@@ -121,9 +121,9 @@ task bundleThirdPartyBinaries {
- 
- task packageTestImage(type: Tar) {
-     dependsOn createTestImage
--    description 'Package test results'
--    archiveName "${project.correttoTestImageArchiveName}.tar.gz"
--    compression Compression.GZIP
-+    description = 'Package test results'
-+    archiveFileName = "${project.correttoTestImageArchiveName}.tar.gz"
-+    compression = Compression.GZIP
-     from(testResultingImage) {
-         include '**'
-     }
-@@ -131,10 +131,10 @@ task packageTestImage(type: Tar) {
- }
- 
- task packageDebugSymbols(type: Tar) {
--    description 'Package debug results'
-+    description = 'Package debug results'
-     dependsOn packageTestImage
--    archiveName "${project.correttoDebugSymbolsArchiveName}.tar.gz"
--    compression Compression.GZIP
-+    archiveFileName = "${project.correttoDebugSymbolsArchiveName}.tar.gz"
-+    compression = Compression.GZIP
-     from(jdkResultingImage) {
-         include 'bin/*.diz'
-         include 'lib/*.diz'
-@@ -144,11 +144,11 @@ task packageDebugSymbols(type: Tar) {
- }
- 
- task packageBuildResults(type: Tar) {
--    description 'Compresses the JDK image and puts the results in build/distributions.'
-+    description = 'Compresses the JDK image and puts the results in build/distributions.'
-     dependsOn packageDebugSymbols
-     dependsOn bundleThirdPartyBinaries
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
diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
index 327f586fe381..27205e5c3155 100644
--- a/pkgs/development/compilers/corretto/mk-corretto.nix
+++ b/pkgs/development/compilers/corretto/mk-corretto.nix
@@ -1,12 +1,15 @@
 {
-  jdk,
-  version,
-  src,
+  majorVersion, # jdk wording is "featureVersion"
+  jdk11,
+  jdk17,
+  jdk21,
+  jdk25,
   lib,
+  fetchurl,
   stdenv,
   gradle,
+  nixpkgs-openjdk-updater,
   extraConfig ? [ ],
-  extraNativeBuildInputs ? [ ],
   rsync,
   runCommand,
   testers,
@@ -23,24 +26,68 @@
 # See https://github.com/corretto/corretto-17/blob/release-17.0.8.8.1/build.gradle#L40
 # "major.minor.security.build.revision"
 let
-  majorVersion = builtins.head (lib.strings.splitString "." version); # same as "featureVersion" for OpenJDK
+  sourceFile = ./. + "/${majorVersion}/source.json";
+  source = nixpkgs-openjdk-updater.openjdkSource {
+    inherit sourceFile;
+    featureVersionPrefix = majorVersion;
+  };
+  version = lib.removePrefix "refs/tags/" source.src.rev; # "17.0.8.8.1"
+  jdk =
+    {
+      "11" = jdk11;
+      "17" = jdk17;
+      "21" = jdk21;
+      "25" = jdk25;
+    }
+    .${majorVersion};
+  is11 = majorVersion == "11";
+  is17 = majorVersion == "17";
+  is21 = majorVersion == "21";
+  is25 = majorVersion == "25";
   pname = "corretto${majorVersion}";
 in
 jdk.overrideAttrs (
   finalAttrs: oldAttrs: {
-    inherit pname version src;
+    inherit pname version;
+    inherit (source) src;
 
-    nativeBuildInputs =
-      oldAttrs.nativeBuildInputs
-      ++ [
-        jdk
-        gradle
-        rsync
-      ]
-      ++ extraNativeBuildInputs;
+    nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [
+      jdk
+      gradle
+      rsync
+    ];
 
     dontConfigure = true;
 
+    patches =
+      if is11 then
+        (oldAttrs.patches or [ ])
+        ++ [
+          ./11/gradle8.patch
+        ]
+      else if is17 then
+        # Corretto17 has incorporated this patch already so it fails to apply.
+        # We thus skip it here.
+        # See https://github.com/corretto/corretto-17/pull/158
+        lib.remove (fetchurl {
+          url = "https://git.alpinelinux.org/aports/plain/community/openjdk17/FixNullPtrCast.patch?id=41e78a067953e0b13d062d632bae6c4f8028d91c";
+          sha256 = "sha256-LzmSew51+DyqqGyyMw2fbXeBluCiCYsS1nCjt9hX6zo=";
+        }) (oldAttrs.patches or [ ])
+        ++ [ ./17/gradle8.patch ]
+      else if is21 then
+        (oldAttrs.patches or [ ])
+        ++ [
+          ./21/gradle8.patch
+        ]
+      else if is25 then
+        (oldAttrs.patches or [ ])
+        ++ [
+          # See patches in openjdk/generic.nix.
+          ./25/remove_removal_of_wformat_during_test_compilation.patch
+        ]
+      else
+        (oldAttrs.patches or [ ]);
+
     postPatch =
       let
         extra_config = builtins.concatStringsSep " " extraConfig;
diff --git a/pkgs/development/compilers/corretto/remove_removal_of_wformat_during_test_compilation.patch b/pkgs/development/compilers/corretto/remove_removal_of_wformat_during_test_compilation.patch
deleted file mode 100644
index 077fb2330e96..000000000000
--- a/pkgs/development/compilers/corretto/remove_removal_of_wformat_during_test_compilation.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/make/common/TestFilesCompilation.gmk b/make/common/TestFilesCompilation.gmk
-index fd1c54eaf..c1e240a19 100644
---- a/make/common/TestFilesCompilation.gmk
-+++ b/make/common/TestFilesCompilation.gmk
-@@ -112,7 +112,7 @@ define SetupTestFilesCompilationBody
-         CXXFLAGS := $$(TEST_CFLAGS) $$($1_CFLAGS) $$($1_CFLAGS_$$(name)), \
-         LD_SET_ORIGIN := $$($1_LD_SET_ORIGIN), \
-         LDFLAGS := $$($1_LDFLAGS) $$($1_LDFLAGS_$$(name)), \
--        DISABLED_WARNINGS_gcc := format undef unused-but-set-variable \
-+        DISABLED_WARNINGS_gcc := undef unused-but-set-variable \
-             unused-const-variable unused-function unused-value \
-             unused-variable, \
-         DISABLED_WARNINGS_clang := format-nonliteral \
diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
index 34cfd827366e..338c9c7e57c7 100644
--- a/pkgs/top-level/java-packages.nix
+++ b/pkgs/top-level/java-packages.nix
@@ -49,12 +49,18 @@ in
           };
         in
         mkLinuxDarwin openjdkLinux openjdkDarwin;
+
+      mkCorretto =
+        majorVersion:
+        callPackage ../development/compilers/corretto/mk-corretto.nix {
+          inherit majorVersion;
+        };
     in
     rec {
-      corretto11 = callPackage ../development/compilers/corretto/11.nix { };
-      corretto17 = callPackage ../development/compilers/corretto/17.nix { };
-      corretto21 = callPackage ../development/compilers/corretto/21.nix { };
-      corretto25 = callPackage ../development/compilers/corretto/25.nix { };
+      corretto11 = mkCorretto "11";
+      corretto17 = mkCorretto "17";
+      corretto21 = mkCorretto "21";
+      corretto25 = mkCorretto "25";
 
       openjdk8 = mkOpenjdk "8";
       openjdk11 = mkOpenjdk "11";
