From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] jetbrains.*-oss: Add fallback URLs w/o the cache redirector
Date: Sun, 21 Dec 2025 16:04:17 +0000
Message-ID: <472992.patch.7cfb37ff8bc4@nixpkgs.nixlore.dev>
In-Reply-To: <472992@nixpkgs.nixlore.dev>
References: <472992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472992/commits/7cfb37ff8bc4ac8b354ddc10c206334d4114727c
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/source/build.nix        | 37 +++++++++-------
 .../editors/jetbrains/source/sources.json     | 44 +++++++++----------
 2 files changed, 43 insertions(+), 38 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
index 875ba7e6850e..fc1c0c90b762 100644
--- a/pkgs/applications/editors/jetbrains/source/build.nix
+++ b/pkgs/applications/editors/jetbrains/source/build.nix
@@ -173,7 +173,14 @@ let
   mkRepoEntry = entry: {
     name = ".m2/repository/" + entry.path;
     path = fetchurl {
-      urls = map (url: "${url}/${entry.url}") repositories;
+      urls = lib.flatten (
+        map (url: [
+          "https://cache-redirector.jetbrains.com/${url}/${entry.url}"
+          "https://${url}/${entry.url}"
+        ]) repositories
+      );
+      # Do not try to retry 4xx errors
+      curlOptsList = [ "--no-retry-all-errors" ];
       sha256 = entry.hash;
     };
   };
@@ -181,25 +188,20 @@ let
 
   kotlin-jps-plugin-classpath =
     let
-      repoUrl = "https://packages.jetbrains.team/maven/p/ij/intellij-dependencies/org/jetbrains/kotlin/kotlin-jps-plugin-classpath";
+      repoBaseUrl = "packages.jetbrains.team/maven/p/ij/intellij-dependencies/org/jetbrains/kotlin/kotlin-jps-plugin-classpath";
+      repoUrls = [
+        "https://cache-redirector.jetbrains.com/${repoBaseUrl}"
+        "https://${repoBaseUrl}"
+      ];
       groupId = builtins.replaceStrings [ "." ] [ "/" ] "org.jetbrains.kotlin";
       artefactId = "kotlin-jps-plugin-classpath";
       version = kotlin-jps-plugin.version;
     in
     fetchurl {
-      url =
-        repoUrl
-        + "/"
-        + groupId
-        + "/"
-        + artefactId
-        + "/"
-        + version
-        + "/"
-        + artefactId
-        + "-"
-        + version
-        + ".jar";
+      urls = map (
+        url:
+        url + "/" + groupId + "/" + artefactId + "/" + version + "/" + artefactId + "-" + version + ".jar"
+      ) repoUrls;
       hash = kotlin-jps-plugin.hash;
     };
 
@@ -215,7 +217,10 @@ let
       "OpenSourceCommunityInstallersBuildTarget";
 
   xplat-launcher = fetchzip {
-    url = "https://cache-redirector.jetbrains.com/intellij-dependencies/org/jetbrains/intellij/deps/launcher/242.22926/launcher-242.22926.tar.gz";
+    urls = [
+      "https://cache-redirector.jetbrains.com/intellij-dependencies/org/jetbrains/intellij/deps/launcher/242.22926/launcher-242.22926.tar.gz"
+      "https://packages.jetbrains.team/maven/p/ij/intellij-dependencies/org/jetbrains/intellij/deps/launcher/242.22926/launcher-242.22926.tar.gz"
+    ];
     hash = "sha256-ttrQZUbBvvyH1BSVt1yWOoD82WwRi/hkoRfrsdCjwTA=";
     stripRoot = false;
   };
diff --git a/pkgs/applications/editors/jetbrains/source/sources.json b/pkgs/applications/editors/jetbrains/source/sources.json
index 9e3d738608b7..563127c87d45 100644
--- a/pkgs/applications/editors/jetbrains/source/sources.json
+++ b/pkgs/applications/editors/jetbrains/source/sources.json
@@ -9,17 +9,17 @@
     "restarterHash": "sha256-acCmC58URd6p9uKZrm0qWgdZkqu9yqCs23v8qgxV2Ag=",
     "mvnDeps": "idea_maven_artefacts.json",
     "repositories": [
-      "https://cache-redirector.jetbrains.com/repo1.maven.org/maven2",
-      "https://cache-redirector.jetbrains.com/packages.jetbrains.team/maven/p/ij/intellij-dependencies",
-      "https://cache-redirector.jetbrains.com/dl.google.com/dl/android/maven2",
-      "https://cache-redirector.jetbrains.com/download.jetbrains.com/teamcity-repository",
-      "https://cache-redirector.jetbrains.com/maven.pkg.jetbrains.space/kotlin/p/kotlin/kotlin-ide-plugin-dependencies",
-      "https://cache-redirector.jetbrains.com/packages.jetbrains.team/maven/p/grazi/grazie-platform-public",
-      "https://cache-redirector.jetbrains.com/packages.jetbrains.team/maven/p/kpm/public",
-      "https://cache-redirector.jetbrains.com/packages.jetbrains.team/maven/p/ki/maven",
-      "https://cache-redirector.jetbrains.com/maven.pkg.jetbrains.space/public/p/compose/dev",
-      "https://cache-redirector.jetbrains.com/packages.jetbrains.team/maven/p/amper/amper",
-      "https://packages.jetbrains.team/maven/p/kt/bootstrap"
+      "repo1.maven.org/maven2",
+      "packages.jetbrains.team/maven/p/ij/intellij-dependencies",
+      "dl.google.com/dl/android/maven2",
+      "download.jetbrains.com/teamcity-repository",
+      "maven.pkg.jetbrains.space/kotlin/p/kotlin/kotlin-ide-plugin-dependencies",
+      "packages.jetbrains.team/maven/p/grazi/grazie-platform-public",
+      "packages.jetbrains.team/maven/p/kpm/public",
+      "packages.jetbrains.team/maven/p/ki/maven",
+      "maven.pkg.jetbrains.space/public/p/compose/dev",
+      "packages.jetbrains.team/maven/p/amper/amper",
+      "packages.jetbrains.team/maven/p/kt/bootstrap"
     ],
     "kotlin-jps-plugin": {
       "version": "2.2.20",
@@ -36,17 +36,17 @@
     "restarterHash": "sha256-acCmC58URd6p9uKZrm0qWgdZkqu9yqCs23v8qgxV2Ag=",
     "mvnDeps": "pycharm_maven_artefacts.json",
     "repositories": [
-      "https://cache-redirector.jetbrains.com/repo1.maven.org/maven2",
-      "https://cache-redirector.jetbrains.com/packages.jetbrains.team/maven/p/ij/intellij-dependencies",
-      "https://cache-redirector.jetbrains.com/dl.google.com/dl/android/maven2",
-      "https://cache-redirector.jetbrains.com/download.jetbrains.com/teamcity-repository",
-      "https://cache-redirector.jetbrains.com/maven.pkg.jetbrains.space/kotlin/p/kotlin/kotlin-ide-plugin-dependencies",
-      "https://cache-redirector.jetbrains.com/packages.jetbrains.team/maven/p/grazi/grazie-platform-public",
-      "https://cache-redirector.jetbrains.com/packages.jetbrains.team/maven/p/kpm/public",
-      "https://cache-redirector.jetbrains.com/packages.jetbrains.team/maven/p/ki/maven",
-      "https://cache-redirector.jetbrains.com/maven.pkg.jetbrains.space/public/p/compose/dev",
-      "https://cache-redirector.jetbrains.com/packages.jetbrains.team/maven/p/amper/amper",
-      "https://packages.jetbrains.team/maven/p/kt/bootstrap"
+      "repo1.maven.org/maven2",
+      "packages.jetbrains.team/maven/p/ij/intellij-dependencies",
+      "dl.google.com/dl/android/maven2",
+      "download.jetbrains.com/teamcity-repository",
+      "maven.pkg.jetbrains.space/kotlin/p/kotlin/kotlin-ide-plugin-dependencies",
+      "packages.jetbrains.team/maven/p/grazi/grazie-platform-public",
+      "packages.jetbrains.team/maven/p/kpm/public",
+      "packages.jetbrains.team/maven/p/ki/maven",
+      "maven.pkg.jetbrains.space/public/p/compose/dev",
+      "packages.jetbrains.team/maven/p/amper/amper",
+      "packages.jetbrains.team/maven/p/kt/bootstrap"
     ],
     "kotlin-jps-plugin": {
       "version": "2.2.20",
