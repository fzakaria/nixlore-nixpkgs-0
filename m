From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corretto{11,17,21,25}: update for CVE-2026-114938
Date: Wed, 18 Nov 2026 09:55:07 +0000
Message-ID: <589861.patch.3798e9593e9a@nixpkgs.nixlore.dev>
In-Reply-To: <589861@nixpkgs.nixlore.dev>
References: <589861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589861/commits/3798e9593e9a36fcf43436bd122ab01c588f3ab1
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

11.0.30.7.1 -> 11.0.33.1.1
17.0.17.10 -> 17.0.21.1.2
21.0.9.11.1 -> 21.0.13.1.2
25.0.1.9.1 -> 25.0.5.1.2

Refresh the Gradle patches for 17 and 21 and add bsdtar for packaging 21 and 25.

https://aws.amazon.com/about-aws/whats-new/2026/11/amazon-corretto-nov-2026-updates/

Signed-off-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
Assisted-by: OpenAI Codex ([GPT-6.2 Sol](https://models.dev/models/openai/gpt-6.2-sol/))
Co-authored-by: Rolf Schröder <58295931+rollf@users.noreply.github.com>
---
 .../compilers/corretto/11/gradle8.patch       |  49 +++------
 .../compilers/corretto/11/source.json         |   4 +-
 .../compilers/corretto/17/gradle8.patch       |  47 +++-----
 .../compilers/corretto/17/source.json         |   4 +-
 .../compilers/corretto/21/gradle8.patch       | 102 +++++-------------
 .../compilers/corretto/21/source.json         |   4 +-
 .../compilers/corretto/25/source.json         |   4 +-
 .../compilers/corretto/mk-corretto.nix        |  12 +++
 8 files changed, 81 insertions(+), 145 deletions(-)

diff --git a/pkgs/development/compilers/corretto/11/gradle8.patch b/pkgs/development/compilers/corretto/11/gradle8.patch
index 2a5ead90a045..72c70b6f0676 100644
--- a/pkgs/development/compilers/corretto/11/gradle8.patch
+++ b/pkgs/development/compilers/corretto/11/gradle8.patch
@@ -1,5 +1,5 @@
 diff --git a/build.gradle b/build.gradle
-index a589bb568..6e0164562 100644
+index e5d6981..6425c6b 100644
 --- a/build.gradle
 +++ b/build.gradle
 @@ -240,7 +240,7 @@ project(':prebuild') {
@@ -43,10 +43,10 @@ index a589bb568..6e0164562 100644
              include 'LICENSE',
                      'ADDITIONAL_LICENSE_INFO',
 diff --git a/installers/linux/al2/spec/build.gradle b/installers/linux/al2/spec/build.gradle
-index 598d658de..b99e94d83 100644
+index 62c240d..e477bcd 100644
 --- a/installers/linux/al2/spec/build.gradle
 +++ b/installers/linux/al2/spec/build.gradle
-@@ -62,8 +62,8 @@ task inflateRpmSpec {
+@@ -65,8 +65,8 @@ task inflateRpmSpec {
  
  task copySourceTar(type: Tar) {
      dependsOn project.configurations.compile, inflateRpmSpec
@@ -57,7 +57,7 @@ index 598d658de..b99e94d83 100644
      from("$buildDir") {
          include "java-${project.version.major}-amazon-corretto.spec"
          into 'rpm'
-@@ -121,8 +121,8 @@ task inflateRpmSpecModular {
+@@ -126,8 +126,8 @@ task inflateRpmSpecModular {
  
  task copySourceTarModular(type: Tar) {
      dependsOn project.configurations.compile, inflateRpmSpecModular
@@ -69,7 +69,7 @@ index 598d658de..b99e94d83 100644
          include "java-${project.version.major}-amazon-corretto-modular.spec"
          into 'rpm'
 diff --git a/installers/linux/alpine/tar/build.gradle b/installers/linux/alpine/tar/build.gradle
-index 4867205e5..0c850d15f 100644
+index a843e59..1774b62 100644
 --- a/installers/linux/alpine/tar/build.gradle
 +++ b/installers/linux/alpine/tar/build.gradle
 @@ -143,9 +143,9 @@ task createTestImage(type: Exec) {
@@ -124,7 +124,7 @@ index 4867205e5..0c850d15f 100644
      into "amazon-corretto-${project.version.full}-alpine-linux-${arch_alias}"
  }
 diff --git a/installers/linux/universal/deb/build.gradle b/installers/linux/universal/deb/build.gradle
-index 565cd7c2b..f2cc09982 100644
+index e212ddd..1cbd004 100644
 --- a/installers/linux/universal/deb/build.gradle
 +++ b/installers/linux/universal/deb/build.gradle
 @@ -20,7 +20,7 @@
@@ -136,13 +136,10 @@ index 565cd7c2b..f2cc09982 100644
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
@@ -156,9 +153,6 @@ index 565cd7c2b..f2cc09982 100644
 -    epoch 1
 -    arch arch_deb
 -    multiArch SAME
-+    version = project.version.upstream
-+    release = project.version.revision
-+
 +    url = "${packageInfo.url}"
 +    vendor = "${packageInfo.vendor}"
 +    packager = "${packageInfo.packager}"
@@ -194,7 +188,7 @@ index 565cd7c2b..f2cc09982 100644
      postInstall file("$buildRoot/scripts/postin_jdk.sh")
      preUninstall file("$buildRoot/scripts/preun_jdk.sh")
 diff --git a/installers/linux/universal/rpm/build.gradle b/installers/linux/universal/rpm/build.gradle
-index c309c8ddb..346bcc21e 100644
+index 5c9b671..a09a97e 100644
 --- a/installers/linux/universal/rpm/build.gradle
 +++ b/installers/linux/universal/rpm/build.gradle
 @@ -20,7 +20,7 @@
@@ -206,13 +200,10 @@ index c309c8ddb..346bcc21e 100644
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
@@ -224,9 +215,6 @@ index c309c8ddb..346bcc21e 100644
 -    arch arch_redline
 -    os LINUX
 -    type BINARY
-+    version = project.version.upstream
-+    release = project.version.revision
-+
 +    url = "${packageInfo.url}"
 +    vendor = "${packageInfo.vendor}"
 +    packager = "${packageInfo.packager}"
@@ -241,7 +229,7 @@ index c309c8ddb..346bcc21e 100644
  }
  
  /**
-@@ -101,14 +101,14 @@ task inflateRpmScriptTemplate(type: Copy) {
+@@ -101,12 +101,12 @@ task inflateRpmScriptTemplate(type: Copy) {
   * distributions folder.
   */
  task generateJdkRpm(type: Rpm) {
@@ -257,13 +245,10 @@ index c309c8ddb..346bcc21e 100644
 +    summary = "Amazon Corretto ${project.version.major} development environment"
 +    packageGroup = 'Development/Tools'
      // Remove after https://github.com/nebula-plugins/gradle-ospackage-plugin/issues/401 is merged and released
--    sourcePackage "${jdkPackageName}-${project.version.major}.${project.version.minor}.${project.version.security}.${project.version.build}-${project.version.revision}.src.rpm"
-+    sourcePackage = "${jdkPackageName}-${project.version.major}.${project.version.minor}.${project.version.security}.${project.version.build}-${project.version.revision}.src.rpm"
+     sourcePackage = "${jdkPackageName}-${project.version.full}-${project.version.revision}.src.rpm"
  
-     prefix(jdkHome)
-     postInstall file("$buildRoot/scripts/postin_java.sh")
 diff --git a/installers/linux/universal/tar/build.gradle b/installers/linux/universal/tar/build.gradle
-index 72236d92c..e825a7594 100644
+index 4e2031a..7a732f8 100644
 --- a/installers/linux/universal/tar/build.gradle
 +++ b/installers/linux/universal/tar/build.gradle
 @@ -85,7 +85,7 @@ task copySource(type: Exec) {
diff --git a/pkgs/development/compilers/corretto/11/source.json b/pkgs/development/compilers/corretto/11/source.json
index 03f459b7dbc1..50b15f7ef6d0 100644
--- a/pkgs/development/compilers/corretto/11/source.json
+++ b/pkgs/development/compilers/corretto/11/source.json
@@ -1,6 +1,6 @@
 {
-  "hash": "sha256-SUdJlTYE+RRAZa8DhFW0EYW1kHmuNDG+hk+/3MXtx1w=",
+  "hash": "sha256-eBMoIRjYEEH2BgLljbalaeRIZOdvtj2vmZQWJ26uBZk=",
   "owner": "corretto",
   "repo": "corretto-11",
-  "rev": "refs/tags/11.0.30.7.1"
+  "rev": "refs/tags/11.0.33.1.1"
 }
diff --git a/pkgs/development/compilers/corretto/17/gradle8.patch b/pkgs/development/compilers/corretto/17/gradle8.patch
index fbce320b53a1..082294e7337e 100644
--- a/pkgs/development/compilers/corretto/17/gradle8.patch
+++ b/pkgs/development/compilers/corretto/17/gradle8.patch
@@ -1,5 +1,5 @@
 diff --git a/build.gradle b/build.gradle
-index f678379aa..62df526d4 100644
+index f706cc8..05c8e15 100644
 --- a/build.gradle
 +++ b/build.gradle
 @@ -231,7 +231,7 @@ project(':prebuild') {
@@ -34,10 +34,10 @@ index f678379aa..62df526d4 100644
              include 'LICENSE',
                      'ADDITIONAL_LICENSE_INFO',
 diff --git a/installers/linux/al2/spec/build.gradle b/installers/linux/al2/spec/build.gradle
-index a5a1b9a7c..201283213 100644
+index 0fb03d0..744732a 100644
 --- a/installers/linux/al2/spec/build.gradle
 +++ b/installers/linux/al2/spec/build.gradle
-@@ -62,8 +62,8 @@ task inflateRpmSpec {
+@@ -65,8 +65,8 @@ task inflateRpmSpec {
  
  task copySourceTar(type: Tar) {
      dependsOn project.configurations.compile, inflateRpmSpec
@@ -49,7 +49,7 @@ index a5a1b9a7c..201283213 100644
          include "java-${project.version.major}-amazon-corretto.spec"
          into 'rpm'
 diff --git a/installers/linux/alpine/tar/build.gradle b/installers/linux/alpine/tar/build.gradle
-index d0f95bd42..60bc9d40a 100644
+index fd83b1b..f6f15ab 100644
 --- a/installers/linux/alpine/tar/build.gradle
 +++ b/installers/linux/alpine/tar/build.gradle
 @@ -132,9 +132,9 @@ task bundleThirdPartyBinaries {
@@ -95,7 +95,7 @@ index d0f95bd42..60bc9d40a 100644
          include 'ADDITIONAL_LICENSE_INFO'
          include 'ASSEMBLY_EXCEPTION'
 diff --git a/installers/linux/universal/deb/build.gradle b/installers/linux/universal/deb/build.gradle
-index 118ad0b74..54f7e0c50 100644
+index f748b11..73f9bb7 100644
 --- a/installers/linux/universal/deb/build.gradle
 +++ b/installers/linux/universal/deb/build.gradle
 @@ -20,7 +20,7 @@
@@ -107,13 +107,10 @@ index 118ad0b74..54f7e0c50 100644
  }
  
  dependencies {
-@@ -54,22 +54,22 @@ def jinfoName = ".${jdkInstallationDirName}.jinfo"
- ospackage {
-     // Valid version must start with a digit and only contain [A-Za-z0-9.+:~-]
-     // See http://manpages.ubuntu.com/manpages/artful/en/man5/deb-version.5.html
--    version project.version.upstream
--    release project.version.revision
--
+@@ -57,19 +57,19 @@ ospackage {
+     version = project.version.full
+     release = project.version.revision
+ 
 -    url "${packageInfo.url}"
 -    vendor "${packageInfo.vendor}"
 -    packager "${packageInfo.packager}"
@@ -127,9 +124,6 @@ index 118ad0b74..54f7e0c50 100644
 -    epoch 1
 -    arch arch_deb
 -    multiArch SAME
-+    version = project.version.upstream
-+    release = project.version.revision
-+
 +    url = "${packageInfo.url}"
 +    vendor = "${packageInfo.vendor}"
 +    packager = "${packageInfo.packager}"
@@ -165,7 +159,7 @@ index 118ad0b74..54f7e0c50 100644
      postInstall file("$buildRoot/scripts/postin_jdk.sh")
      preUninstall file("$buildRoot/scripts/preun_jdk.sh")
 diff --git a/installers/linux/universal/rpm/build.gradle b/installers/linux/universal/rpm/build.gradle
-index 2883b16ac..ed914b679 100644
+index 56f94d1..abb257f 100644
 --- a/installers/linux/universal/rpm/build.gradle
 +++ b/installers/linux/universal/rpm/build.gradle
 @@ -20,7 +20,7 @@
@@ -177,13 +171,10 @@ index 2883b16ac..ed914b679 100644
  }
  
  dependencies {
-@@ -48,20 +48,20 @@ def jdkBinaryDir = "${buildRoot}/${project.correttoJdkArchiveName}"
- def jdkPackageName = "java-${project.version.major}-amazon-corretto-devel"
+@@ -51,17 +51,17 @@ ospackage {
+     version = project.version.full
+     release = project.version.revision
  
- ospackage {
--    version project.version.upstream
--    release project.version.revision
--
 -    url "${packageInfo.url}"
 -    vendor "${packageInfo.vendor}"
 -    packager "${packageInfo.packager}"
@@ -195,9 +186,6 @@ index 2883b16ac..ed914b679 100644
 -    arch arch_redline
 -    os LINUX
 -    type BINARY
-+    version = project.version.upstream
-+    release = project.version.revision
-+
 +    url = "${packageInfo.url}"
 +    vendor = "${packageInfo.vendor}"
 +    packager = "${packageInfo.packager}"
@@ -212,7 +200,7 @@ index 2883b16ac..ed914b679 100644
  }
  
  /**
-@@ -97,14 +97,14 @@ task inflateRpmScriptTemplate(type: Copy) {
+@@ -97,12 +97,12 @@ task inflateRpmScriptTemplate(type: Copy) {
   * distributions folder.
   */
  task generateJdkRpm(type: Rpm) {
@@ -228,13 +216,10 @@ index 2883b16ac..ed914b679 100644
 +    summary = "Amazon Corretto ${project.version.major} development environment"
 +    packageGroup = 'Development/Tools'
      // Remove after https://github.com/nebula-plugins/gradle-ospackage-plugin/issues/401 is merged and released
--    sourcePackage "${jdkPackageName}-${project.version.major}.${project.version.minor}.${project.version.security}.${project.version.build}-${project.version.revision}.src.rpm"
-+    sourcePackage = "${jdkPackageName}-${project.version.major}.${project.version.minor}.${project.version.security}.${project.version.build}-${project.version.revision}.src.rpm"
+     sourcePackage = "${jdkPackageName}-${project.version.full}-${project.version.revision}.src.rpm"
  
-     prefix(jdkHome)
-     postInstall file("$buildRoot/scripts/postin_java.sh")
 diff --git a/installers/linux/universal/tar/build.gradle b/installers/linux/universal/tar/build.gradle
-index 17491d830..9ec3280e6 100644
+index 17491d8..9ec3280 100644
 --- a/installers/linux/universal/tar/build.gradle
 +++ b/installers/linux/universal/tar/build.gradle
 @@ -122,9 +122,9 @@ task bundleThirdPartyBinaries {
diff --git a/pkgs/development/compilers/corretto/17/source.json b/pkgs/development/compilers/corretto/17/source.json
index eda1230db67e..900f2b402a9a 100644
--- a/pkgs/development/compilers/corretto/17/source.json
+++ b/pkgs/development/compilers/corretto/17/source.json
@@ -1,6 +1,6 @@
 {
-  "hash": "sha256-Z8+g5jXjcWNTYU9Xvze7scu348okMauGMhSZwX1sS9w=",
+  "hash": "sha256-iXoYEvqv8MinIi8BH6QDDm5OYgF7EDW3bhYtRTSevP4=",
   "owner": "corretto",
   "repo": "corretto-17",
-  "rev": "refs/tags/17.0.17.10"
+  "rev": "refs/tags/17.0.21.1.2"
 }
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
diff --git a/pkgs/development/compilers/corretto/25/source.json b/pkgs/development/compilers/corretto/25/source.json
index eab0599d1ba6..d98e991247f1 100644
--- a/pkgs/development/compilers/corretto/25/source.json
+++ b/pkgs/development/compilers/corretto/25/source.json
@@ -1,6 +1,6 @@
 {
-  "hash": "sha256-eAjepqxp5LVQgP/HcxwwdjbXxy5jUOJC4HYntcHNX0o=",
+  "hash": "sha256-CHhYr4xkz0djp/Lqf6S1FN7hRjzilXPanD1Qo0KSYjg=",
   "owner": "corretto",
   "repo": "corretto-25",
-  "rev": "refs/tags/25.0.1.9.1"
+  "rev": "refs/tags/25.0.5.1.2"
 }
diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
index cb4e3aed4c5a..24a00afbbcbf 100644
--- a/pkgs/development/compilers/corretto/mk-corretto.nix
+++ b/pkgs/development/compilers/corretto/mk-corretto.nix
@@ -12,6 +12,7 @@
   jre-generate-cacerts,
   nixpkgs-openjdk-updater,
   extraConfig ? [ ],
+  libarchive,
   rsync,
   runCommand,
   testers,
@@ -56,6 +57,7 @@ jdk.overrideAttrs (
     nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [
       jdk
       gradle
+      libarchive # `bsdtar`
       rsync
     ];
 
@@ -130,6 +132,16 @@ jdk.overrideAttrs (
         # overrides Corretto's, and the nix-corretto-version specific flags in
         # extra_config come last and can override ours.
         gradleFlagsArray+=(-Pcorretto.extra_config="--with-cacerts-file=$NIX_BUILD_TOP/cacerts-gen/cacerts ${extra_config}")
+
+        # The tar packaging expects commitId.txt, which git checkouts don't
+        # have.
+        substituteInPlace build.gradle --replace-warn "'README.md', 'commitId.txt', 'version.txt'" "'README.md', 'version.txt'"
+
+        # The tar packaging also expects README.JAVASE, which is missing too.
+        # N.B.: build.gradle says
+        # "If this is a certified release build, exclude the README.JAVASE file"
+        # The Nix build is not "certified" but we do not have that file anyhow.
+        gradleFlagsArray+=(-Pcorretto.excludeReadmeJavaSE=true)
       '';
 
     # since we dontConfigure, we must run this manually
