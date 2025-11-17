From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maven: remove mvn2nix-based functions and docs
Date: Mon, 17 Nov 2025 23:55:21 +0000
Message-ID: <462735.patch.0ba4c9f19c60@nixpkgs.nixlore.dev>
In-Reply-To: <462735@nixpkgs.nixlore.dev>
References: <462735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462735/commits/0ba4c9f19c60e59cd1210e0f903a80b903209f61
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/maven.section.md | 111 +--------------------
 doc/redirects.json                        |  14 +--
 doc/release-notes/rl-2605.section.md      |   2 +
 pkgs/by-name/ma/maven/build-maven.nix     | 115 ----------------------
 pkgs/by-name/ma/maven/package.nix         |   4 +-
 5 files changed, 13 insertions(+), 233 deletions(-)
 delete mode 100644 pkgs/by-name/ma/maven/build-maven.nix

diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
index 095eaba4e648..8d3b32ae89ae 100644
--- a/doc/languages-frameworks/maven.section.md
+++ b/doc/languages-frameworks/maven.section.md
@@ -174,110 +174,7 @@ To make sure that your package does not add extra manual effort when upgrading M
 </plugin>
 ```
 
-## Manually using `mvn2nix` {#maven-mvn2nix}
-::: {.warning}
-This way is no longer recommended; see [](#maven-buildmavenpackage) for the simpler and preferred way.
-:::
-
-For the purposes of this example let's consider a very basic Maven project with the following `pom.xml` with a single dependency on [emoji-java](https://github.com/vdurmont/emoji-java).
-
-```xml
-<?xml version="1.0" encoding="UTF-8"?>
-<project xmlns="http://maven.apache.org/POM/4.0.0" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
-        xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 http://maven.apache.org/xsd/maven-4.0.0.xsd">
-  <modelVersion>4.0.0</modelVersion>
-  <groupId>io.github.fzakaria</groupId>
-  <artifactId>maven-demo</artifactId>
-  <version>1.0</version>
-  <packaging>jar</packaging>
-  <name>NixOS Maven Demo</name>
-
-  <dependencies>
-    <dependency>
-        <groupId>com.vdurmont</groupId>
-        <artifactId>emoji-java</artifactId>
-        <version>5.1.1</version>
-      </dependency>
-  </dependencies>
-</project>
-```
-
-Our main class file will be very simple:
-
-```java
-import com.vdurmont.emoji.EmojiParser;
-
-public class Main {
-  public static void main(String[] args) {
-    String str = "NixOS :grinning: is super cool :smiley:!";
-    String result = EmojiParser.parseToUnicode(str);
-    System.out.println(result);
-  }
-}
-```
-
-You find this demo project at [https://github.com/fzakaria/nixos-maven-example](https://github.com/fzakaria/nixos-maven-example).
-
-### Solving for dependencies {#solving-for-dependencies}
-
-#### buildMaven with NixOS/mvn2nix-maven-plugin {#buildmaven-with-nixosmvn2nix-maven-plugin}
-`buildMaven` is an alternative method that tries to follow similar patterns of other programming languages by generating a lock file. It relies on the maven plugin [mvn2nix-maven-plugin](https://github.com/NixOS/mvn2nix-maven-plugin).
-
-First you generate a `project-info.json` file using the maven plugin.
-
-> This should be executed in the project's source repository or be told which `pom.xml` to execute with.
-
-```bash
-# run this step within the project's source repository
-❯ mvn org.nixos.mvn2nix:mvn2nix-maven-plugin:mvn2nix
-
-❯ cat project-info.json | jq | head
-{
-  "project": {
-    "artifactId": "maven-demo",
-    "groupId": "org.nixos",
-    "version": "1.0",
-    "classifier": "",
-    "extension": "jar",
-    "dependencies": [
-      {
-        "artifactId": "maven-resources-plugin",
-```
-
-This file is then given to the `buildMaven` function, and it returns 2 attributes.
-
-**`repo`**:
-    A Maven repository that is a symlink farm of all the dependencies found in the `project-info.json`
-
-
-**`build`**:
-    A simple derivation that runs through `mvn compile` & `mvn package` to build the JAR. You may use this as inspiration for more complicated derivations.
-
-Here is an [example](https://github.com/fzakaria/nixos-maven-example/blob/main/build-maven-repository.nix) of building the Maven repository
-
-```nix
-{
-  pkgs ? import <nixpkgs> { },
-}:
-with pkgs;
-(buildMaven ./project-info.json).repo
-```
-
-The benefit over the _double invocation_ as we will see below, is that the _/nix/store_ entry is a _linkFarm_ of every package, so that changes to your dependency set doesn't involve downloading everything from scratch.
-
-```bash
-❯ tree $(nix-build --no-out-link build-maven-repository.nix) | head
-/nix/store/g87va52nkc8jzbmi1aqdcf2f109r4dvn-maven-repository
-├── antlr
-│   └── antlr
-│       └── 2.7.2
-│           ├── antlr-2.7.2.jar -> /nix/store/d027c8f2cnmj5yrynpbq2s6wmc9cb559-antlr-2.7.2.jar
-│           └── antlr-2.7.2.pom -> /nix/store/mv42fc5gizl8h5g5vpywz1nfiynmzgp2-antlr-2.7.2.pom
-├── avalon-framework
-│   └── avalon-framework
-│       └── 4.1.3
-│           ├── avalon-framework-4.1.3.jar -> /nix/store/iv5fp3955w3nq28ff9xfz86wvxbiw6n9-avalon-framework-4.1.3.jar
-```
+### Solving for Dependencies {#maven-solving-for-dependencies}
 
 #### Double Invocation {#double-invocation}
 ::: {.note}
@@ -354,7 +251,7 @@ Some additional files are deleted that would cause the output hash to change pot
 │       │   ├── classworlds-1.1.jar
 ```
 
-If your package uses _SNAPSHOT_ dependencies or _version ranges_; there is a strong likelihood that over time, your output hash will change since the resolved dependencies may change. Hence this method is less recommended than using `buildMaven`.
+If your package uses _SNAPSHOT_ dependencies or _version ranges_; there is a strong likelihood that over time, your output hash will change since the resolved dependencies may change.
 
 ### Building a JAR {#building-a-jar}
 
@@ -367,7 +264,6 @@ Regardless of which strategy is chosen above, the step to build the derivation i
   callPackage,
 }:
 let
-  # pick a repository derivation, here we will use buildMaven
   repository = callPackage ./build-maven-repository.nix { };
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -418,7 +314,7 @@ You need to use it with `java -jar $out/share/java/output.jar` and make sure to
 
 The following explains how to use `makeWrapper` in order to make the derivation produce an executable that will run the JAR file you created.
 
-We will use the same repository we built above (either _double invocation_ or _buildMaven_) to setup a CLASSPATH for our JAR.
+We will use the same repository we built above with _double invocation_  to setup a CLASSPATH for our JAR.
 
 The following two methods are more suited to Nix then building an [UberJar](https://imagej.net/Uber-JAR) which may be the more traditional approach.
 
@@ -531,7 +427,6 @@ We will modify the derivation above to add a symlink to our repository so that i
   jre,
 }:
 let
-  # pick a repository derivation, here we will use buildMaven
   repository = callPackage ./build-maven-repository.nix { };
 in
 stdenv.mkDerivation (finalAttrs: {
diff --git a/doc/redirects.json b/doc/redirects.json
index 2570eec68018..c7423d3b3d13 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -362,6 +362,11 @@
   "sec-nixpkgs-release-25.05-notable-changes": [
     "release-notes.html#sec-nixpkgs-release-25.05-notable-changes"
   ],
+  "sec-nixpkgs-release-26.05-incompatibilities": [
+    "release-notes.html#sec-nixpkgs-release-26.05-incompatibilities",
+    "index.html#maven-mvn2nix",
+    "index.html#buildmaven-with-nixosmvn2nix-maven-plugin"
+  ],
   "sec-nrfutil": [
     "index.html#sec-nrfutil"
   ],
@@ -3665,15 +3670,10 @@
   "stable-maven-plugins": [
     "index.html#stable-maven-plugins"
   ],
-  "maven-mvn2nix": [
-    "index.html#maven-mvn2nix"
-  ],
-  "solving-for-dependencies": [
+  "maven-solving-for-dependencies": [
+    "index.html#maven-solving-for-dependencies",
     "index.html#solving-for-dependencies"
   ],
-  "buildmaven-with-nixosmvn2nix-maven-plugin": [
-    "index.html#buildmaven-with-nixosmvn2nix-maven-plugin"
-  ],
   "double-invocation": [
     "index.html#double-invocation"
   ],
diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index af5fde898449..1ca495cd22c8 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -9,6 +9,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `maven.buildMaven` has been removed, as it relied on mvn2nix, which is outdated and is not used in nixpkgs. Use [`maven.buildMavenPackage`](#maven-buildmavenpackage) instead.
+
 - `spoof` has been removed, as there are many issues upstream with it working on modern OS versions, and it appears to be unmaintained.
 
 - All Log4Shell vulnerability scanners were removed, as they were all unmaintained upstream and are no longer relevant given that the vulnerability has been fixed upstream for several years.
diff --git a/pkgs/by-name/ma/maven/build-maven.nix b/pkgs/by-name/ma/maven/build-maven.nix
deleted file mode 100644
index 4dbe24c5e8b0..000000000000
--- a/pkgs/by-name/ma/maven/build-maven.nix
+++ /dev/null
@@ -1,115 +0,0 @@
-{
-  stdenv,
-  maven,
-  runCommand,
-  writeText,
-  fetchurl,
-  lib,
-  requireFile,
-  linkFarm,
-}:
-# Takes an info file generated by mvn2nix
-# (https://github.com/NixOS/mvn2nix-maven-plugin) and builds the maven
-# project with it.
-#
-# repo: A local maven repository with the project's dependencies.
-#
-# settings: A settings.xml to pass to maven to use the repo.
-#
-# build: A simple build derivation that uses mvn compile and package to build
-#        the project.
-#
-# @example
-#     project = pkgs.buildMaven ./project-info.json
-infoFile:
-let
-  info = lib.importJSON infoFile;
-
-  dependencies = lib.flatten (
-    map (
-      dep:
-      let
-        inherit (dep)
-          sha1
-          groupId
-          artifactId
-          version
-          metadata
-          repository-id
-          ;
-        versionDir = dep.unresolved-version or version;
-        authenticated = dep.authenticated or false;
-        url = dep.url or "";
-
-        fetch =
-          if (url != "") then
-            ((if authenticated then requireFile else fetchurl) {
-              inherit url sha1;
-            })
-          else
-            "";
-
-        fetchMetadata = (if authenticated then requireFile else fetchurl) {
-          inherit (metadata) url sha1;
-        };
-
-        layout = "${builtins.replaceStrings [ "." ] [ "/" ] groupId}/${artifactId}/${versionDir}";
-      in
-      lib.optional (url != "") {
-        layout = "${layout}/${fetch.name}";
-        drv = fetch;
-      }
-      ++ lib.optionals (dep ? metadata) (
-        [
-          {
-            layout = "${layout}/maven-metadata-${repository-id}.xml";
-            drv = fetchMetadata;
-          }
-        ]
-        ++ lib.optional (fetch != "") {
-          layout = "${layout}/${builtins.replaceStrings [ version ] [ dep.unresolved-version ] fetch.name}";
-          drv = fetch;
-        }
-      )
-    ) info.dependencies
-  );
-
-  repo = linkFarm "maven-repository" (
-    lib.forEach dependencies (dependency: {
-      name = dependency.layout;
-      path = dependency.drv;
-    })
-  );
-
-  settings = writeText "settings.xml" ''
-    <settings xmlns="http://maven.apache.org/SETTINGS/1.0.0"
-      xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
-      xsi:schemaLocation="http://maven.apache.org/SETTINGS/1.0.0
-                          http://maven.apache.org/xsd/settings-1.0.0.xsd">
-      <localRepository>${repo}</localRepository>
-    </settings>
-  '';
-
-  src = dirOf infoFile;
-in
-{
-  inherit repo settings info;
-
-  build = stdenv.mkDerivation {
-    name = "${info.project.artifactId}-${info.project.version}.jar";
-
-    src = builtins.filterSource (
-      path: type:
-      (toString path) != (toString (src + "/target")) && (toString path) != (toString (src + "/.git"))
-    ) src;
-
-    buildInputs = [ maven ];
-
-    buildPhase = "mvn --offline --settings ${settings} compile";
-
-    installPhase = ''
-      mvn --offline --settings ${settings} package
-      mv target/*.jar $out
-    '';
-  };
-}
diff --git a/pkgs/by-name/ma/maven/package.nix b/pkgs/by-name/ma/maven/package.nix
index 20d6103e48d0..447fe16df209 100644
--- a/pkgs/by-name/ma/maven/package.nix
+++ b/pkgs/by-name/ma/maven/package.nix
@@ -49,9 +49,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         };
     in
     {
-      buildMaven = callPackage ./build-maven.nix {
-        maven = finalAttrs.finalPackage;
-      };
+      buildMaven = throw "'maven.buildMaven' has been removed, as it relies on mvn2nix, which has also been removed. Please use maven.buildMavenPackage instead.";
 
       buildMavenPackage = makeOverridableMavenPackage (
         callPackage ./build-maven-package.nix {
