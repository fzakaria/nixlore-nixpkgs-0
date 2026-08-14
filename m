From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] flutter344: apply gradle wrapper patch
Date: Fri, 14 Aug 2026 07:15:31 +0000
Message-ID: <552567.patch.fe866cc7943d@nixpkgs.nixlore.dev>
In-Reply-To: <552567@nixpkgs.nixlore.dev>
References: <552567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552567/commits/fe866cc7943dce8fd16e8aedb068029b84c442b4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gradle-flutter-tools-wrapper.patch        | 49 ++++++++++---------
 1 file changed, 26 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/compilers/flutter/versions/3_44/patches/gradle-flutter-tools-wrapper.patch b/pkgs/development/compilers/flutter/versions/3_44/patches/gradle-flutter-tools-wrapper.patch
index 4c5b258be373..45a3eaf069a5 100644
--- a/pkgs/development/compilers/flutter/versions/3_44/patches/gradle-flutter-tools-wrapper.patch
+++ b/pkgs/development/compilers/flutter/versions/3_44/patches/gradle-flutter-tools-wrapper.patch
@@ -1,35 +1,41 @@
-This patch introduces an intermediate Gradle build step to alter the behavior
-of flutter_tools' Gradle project, specifically moving the creation of `build`
-and `.gradle` directories from within the Nix Store to somewhere in `$HOME/.cache/flutter/nix-flutter-tools-gradle/$engineShortRev`.
+
+This patch redirects flutter_tools' Gradle project to build in a writable
+directory at `$HOME/.cache/flutter/nix-flutter-tools-gradle/$engineShortRev`,
+instead of within the read-only Nix Store.
 
 Without this patch, flutter_tools' Gradle project tries to generate `build` and `.gradle`
 directories within the Nix Store. Resulting in read-only errors when trying to build a
-Flutter Android app at runtime.
-
-This patch takes advantage of the fact settings.gradle takes priority over settings.gradle.kts to build the intermediate Gradle project
-when a Flutter app runs `includeBuild("${settings.ext.flutterSdkPath}/packages/flutter_tools/gradle")`
-
-`rootProject.buildFileName = "/dev/null"` so that the intermediate project doesn't use `build.gradle.kts` that's in the same directory.
+Flutter Android app at runtime. In Gradle 9+, even the project directory itself must be
+writable.
 
-The intermediate project makes a `settings.gradle` file in `$HOME/.cache/flutter/nix-flutter-tools-gradle/<short engine rev>/` and `includeBuild`s it.
-This Gradle project will build the actual `packages/flutter_tools/gradle` project by setting
-`rootProject.projectDir = new File("$settingsDir")` and `apply from: new File("$settingsDir/settings.gradle.kts")`.
+This patch takes advantage of the fact settings.gradle takes priority over settings.gradle.kts.
+When a Flutter app runs `includeBuild("${settings.ext.flutterSdkPath}/packages/flutter_tools/gradle")`,
+Gradle evaluates the `settings.gradle` we add, which:
+1. Creates symlinks to `build.gradle.kts` and `src/` in the writable cache directory
+2. Sets `rootProject.projectDir` to the writable cache directory
+3. Applies the original `settings.gradle.kts` for dependency resolution
+4. Redirects `buildDirectory` to the cache
 
-To move `build` to `$HOME/.cache/flutter/nix-flutter-tools-gradle/<short engine rev>/`, we need to set `buildDirectory`.
 To move `.gradle` as well, the `--project-cache-dir` argument must be passed to the Gradle wrapper.
-Changing the `GradleUtils.getExecutable` function signature is a delibarate choice, to ensure that no new unpatched usages slip in.
+Changing the `GradleUtils.getExecutable` function signature is a deliberate choice, to ensure that no new unpatched usages slip in.
 --- /dev/null
 +++ b/packages/flutter_tools/gradle/settings.gradle
-@@ -0,0 +1,19 @@
-+rootProject.buildFileName = "/dev/null"
-+
+@@ -0,0 +1,22 @@
 +def engineShortRev = (new File("$settingsDir/../../../bin/internal/engine.version")).text.take(10)
 +def dir = new File("$System.env.HOME/.cache/flutter/nix-flutter-tools-gradle/$engineShortRev")
 +dir.mkdirs()
-+def file = new File(dir, "settings.gradle")
 +
-+file.text = """
-+rootProject.projectDir = new File("$settingsDir")
++def buildScript = new File(dir, "build.gradle.kts")
++if (!buildScript.exists()) {
++  java.nio.file.Files.createSymbolicLink(buildScript.toPath(), new File("$settingsDir/build.gradle.kts").toPath())
++}
++def srcLink = new File(dir, "src")
++if (!srcLink.exists()) {
++  java.nio.file.Files.createSymbolicLink(srcLink.toPath(), new File("$settingsDir/src").toPath())
++}
++
++rootProject.projectDir = dir
++
 +apply from: new File("$settingsDir/settings.gradle.kts")
 +
 +gradle.allprojects { project ->
@@ -37,9 +43,6 @@ Changing the `GradleUtils.getExecutable` function signature is a delibarate choi
 +    project.layout.buildDirectory = new File("$dir/build")
 +  }
 +}
-+"""
-+
-+includeBuild(dir)
 --- a/packages/flutter_tools/gradle/build.gradle.kts
 +++ b/packages/flutter_tools/gradle/build.gradle.kts
 @@ -4,6 +4,11 @@
