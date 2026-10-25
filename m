From: "roblabla" <unfiltered@roblab.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ghidra: Update protobuf-gradle-plugin to 0.10.0
Date: Sun, 25 Oct 2026 11:44:55 +0000
Message-ID: <578761.patch.25b35529d81d@nixpkgs.nixlore.dev>
In-Reply-To: <578761@nixpkgs.nixlore.dev>
References: <578761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578761/commits/25b35529d81d26c740c1570641e37dcb8903a944
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will be necessary for compatibility with gradle 9, necessary to
build ghidra 12.2.
---
 .../0001-Use-protobuf-gradle-plugin.patch     | 24 +++++++++++++++----
 pkgs/tools/security/ghidra/deps.json          |  6 ++---
 2 files changed, 23 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/security/ghidra/0001-Use-protobuf-gradle-plugin.patch b/pkgs/tools/security/ghidra/0001-Use-protobuf-gradle-plugin.patch
index f88b70781ff7..706519b90407 100644
--- a/pkgs/tools/security/ghidra/0001-Use-protobuf-gradle-plugin.patch
+++ b/pkgs/tools/security/ghidra/0001-Use-protobuf-gradle-plugin.patch
@@ -1,5 +1,18 @@
+From d3107c590446ab1587762972504b585db96280f8 Mon Sep 17 00:00:00 2001
+From: roblabla <unfiltered@roblab.la>
+Date: Sun, 25 Oct 2026 11:56:58 +0100
+Subject: [PATCH] Use protobuf gradle plugin
+
+---
+ Ghidra/Debug/Debugger-isf/build.gradle       |   8 +-
+ Ghidra/Debug/Debugger-rmi-trace/build.gradle |  18 ++--
+ build.gradle                                 |   6 ++
+ gradle/hasProtobuf.gradle                    | 103 -------------------
+ 4 files changed, 23 insertions(+), 112 deletions(-)
+ delete mode 100644 gradle/hasProtobuf.gradle
+
 diff --git a/Ghidra/Debug/Debugger-isf/build.gradle b/Ghidra/Debug/Debugger-isf/build.gradle
-index 2db94ed67e..925f394cf0 100644
+index 2db94ed67e..ec54abc690 100644
 --- a/Ghidra/Debug/Debugger-isf/build.gradle
 +++ b/Ghidra/Debug/Debugger-isf/build.gradle
 @@ -18,11 +18,17 @@ apply from: "${rootProject.projectDir}/gradle/javaProject.gradle"
@@ -14,7 +27,7 @@ index 2db94ed67e..925f394cf0 100644
  
 +buildscript {
 +	dependencies {
-+		classpath 'com.google.protobuf:protobuf-gradle-plugin:0.8.18'
++		classpath 'com.google.protobuf:protobuf-gradle-plugin:0.10.0'
 +	}
 +}
 +
@@ -22,7 +35,7 @@ index 2db94ed67e..925f394cf0 100644
  	api project(':ProposedUtils')
  }
 diff --git a/Ghidra/Debug/Debugger-rmi-trace/build.gradle b/Ghidra/Debug/Debugger-rmi-trace/build.gradle
-index 4fa3b9a539..2663aeaeb0 100644
+index 9dd8522d88..5ea55bd8b2 100644
 --- a/Ghidra/Debug/Debugger-rmi-trace/build.gradle
 +++ b/Ghidra/Debug/Debugger-rmi-trace/build.gradle
 @@ -20,12 +20,17 @@ apply from: "${rootProject.projectDir}/gradle/jacocoProject.gradle"
@@ -38,7 +51,7 @@ index 4fa3b9a539..2663aeaeb0 100644
  
 +buildscript {
 +	dependencies {
-+		classpath 'com.google.protobuf:protobuf-gradle-plugin:0.8.18'
++		classpath 'com.google.protobuf:protobuf-gradle-plugin:0.10.0'
 +	}
 +}
 +
@@ -185,3 +198,6 @@ index a8c176bcbe..0000000000
 -	}
 -}
 -zipSourceSubproject.dependsOn generateProto
+-- 
+2.55.0
+
diff --git a/pkgs/tools/security/ghidra/deps.json b/pkgs/tools/security/ghidra/deps.json
index 90d4f70f367d..0e4e7ea1b4f9 100644
--- a/pkgs/tools/security/ghidra/deps.json
+++ b/pkgs/tools/security/ghidra/deps.json
@@ -334,9 +334,9 @@
   "com/google/protobuf#protobuf-bom/4.31.0": {
    "pom": "sha256-Y9iGmhie8C2+3XxnN+FsGYa0aYOufQyNG+8s92sz2Ac="
   },
-  "com/google/protobuf#protobuf-gradle-plugin/0.8.18": {
-   "jar": "sha256-RP2JrzepsvHdQcCUqbtzPAe/f8eg4jhooQuvbjUfpeA=",
-   "pom": "sha256-Gwqekab09LYqWmB4wibudwqo3FdnueRzwvwY8KOImAQ="
+  "com/google/protobuf#protobuf-gradle-plugin/0.10.0": {
+   "jar": "sha256-QhN92PXZUggB6eVAWLa9ZeSjOiM7q7PyQcxIz3OHDyc=",
+   "pom": "sha256-eXblGp381DjApRGWcEj1n5xLCgr35LX3sDV5uJEWz1w="
   },
   "com/google/protobuf#protobuf-java/3.25.5": {
    "pom": "sha256-51IDIVeno5vpvjeGaEB1RSpGzVhrKGWr0z5wdWikyK8="
