From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] temurin-{,jre-}bin-24: drop, open{jdk,jfx}24: drop
Date: Sat, 04 Oct 2025 14:37:10 +0000
Message-ID: <448547.patch.47513a1990cb@nixpkgs.nixlore.dev>
In-Reply-To: <448547@nixpkgs.nixlore.dev>
References: <448547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448547/commits/47513a1990cb919b476b73215025606f7a5d498b
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ed-odyssey-materials-helper/package.nix   |   4 +-
 pkgs/by-name/op/openjfx/package.nix           |   2 -
 pkgs/by-name/we/weasis/package.nix            |   8 +-
 .../24/patches/fix-java-home-jdk24.patch      |  13 --
 .../read-truststore-from-env-jdk24.patch      |  30 -----
 .../compilers/openjdk/24/source.json          |   6 -
 .../25/patches/fix-java-home-jdk25.patch      |  13 ++
 .../read-truststore-from-env-jdk25.patch      |  30 +++++
 .../development/compilers/openjdk/generic.nix |  17 +--
 .../compilers/temurin-bin/generate-sources.py |   2 +-
 .../compilers/temurin-bin/jdk-darwin.nix      |   3 -
 .../compilers/temurin-bin/jdk-linux.nix       |   3 -
 .../compilers/temurin-bin/sources.json        | 120 ------------------
 pkgs/top-level/aliases.nix                    |   7 +
 pkgs/top-level/all-packages.nix               |   9 --
 pkgs/top-level/java-packages.nix              |   1 -
 16 files changed, 63 insertions(+), 205 deletions(-)
 delete mode 100644 pkgs/development/compilers/openjdk/24/patches/fix-java-home-jdk24.patch
 delete mode 100644 pkgs/development/compilers/openjdk/24/patches/read-truststore-from-env-jdk24.patch
 delete mode 100644 pkgs/development/compilers/openjdk/24/source.json
 create mode 100644 pkgs/development/compilers/openjdk/25/patches/fix-java-home-jdk25.patch
 create mode 100644 pkgs/development/compilers/openjdk/25/patches/read-truststore-from-env-jdk25.patch

diff --git a/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix b/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
index 9760b78020ad..275ca9f0ac82 100644
--- a/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
+++ b/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitHub,
   gradle,
-  jdk24,
+  jdk25,
   wrapGAppsHook3,
   libXxf86vm,
   libXtst,
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
   };
 
   gradleFlags = [
-    "-Dorg.gradle.java.home=${jdk24}"
+    "-Dorg.gradle.java.home=${jdk25}"
     "--stacktrace"
   ];
 
diff --git a/pkgs/by-name/op/openjfx/package.nix b/pkgs/by-name/op/openjfx/package.nix
index ca4cab8b6cba..0b15ba7706c6 100644
--- a/pkgs/by-name/op/openjfx/package.nix
+++ b/pkgs/by-name/op/openjfx/package.nix
@@ -36,14 +36,12 @@
   jdk17_headless,
   jdk21_headless,
   jdk23_headless,
-  jdk24_headless,
   jdk25_headless,
   jdk-bootstrap ?
     {
       "17" = jdk17_headless;
       "21" = jdk21_headless;
       "23" = jdk23_headless;
-      "24" = jdk24_headless;
       "25" = jdk25_headless;
     }
     .${featureVersion},
diff --git a/pkgs/by-name/we/weasis/package.nix b/pkgs/by-name/we/weasis/package.nix
index 36a94c147f32..f3c7fbdecbb8 100644
--- a/pkgs/by-name/we/weasis/package.nix
+++ b/pkgs/by-name/we/weasis/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchzip,
-  jdk24,
+  jdk25,
   unzip,
   copyDesktopItems,
   makeDesktopItem,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    ./build/script/package-weasis.sh --no-installer --jdk ${jdk24}
+    ./build/script/package-weasis.sh --no-installer --jdk ${jdk25}
 
     runHook postBuild
   '';
@@ -70,12 +70,12 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString stdenv.isLinux ''
     mkdir -p $out/share/{applications,pixmaps}
-    mv weasis-${platform}-jdk${lib.versions.major jdk24.version}-${finalAttrs.version}/Weasis/* $out/
+    mv weasis-${platform}-jdk${lib.versions.major jdk25.version}-${finalAttrs.version}/Weasis/* $out/
     mv $out/lib/*.png $out/share/pixmaps/
   ''
   + lib.optionalString stdenv.isDarwin ''
     mkdir -p $out/Applications
-    mv weasis-${platform}-jdk${lib.versions.major jdk24.version}-${finalAttrs.version}/Weasis.app $out/Applications/
+    mv weasis-${platform}-jdk${lib.versions.major jdk25.version}-${finalAttrs.version}/Weasis.app $out/Applications/
   ''
   + ''
     runHook postInstall
diff --git a/pkgs/development/compilers/openjdk/24/patches/fix-java-home-jdk24.patch b/pkgs/development/compilers/openjdk/24/patches/fix-java-home-jdk24.patch
deleted file mode 100644
index 8196ffba753c..000000000000
--- a/pkgs/development/compilers/openjdk/24/patches/fix-java-home-jdk24.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- a/src/hotspot/os/linux/os_linux.cpp	2025-04-08 14:43:06.765198522 +0200
-+++ b/src/hotspot/os/linux/os_linux.cpp	2025-04-08 14:43:27.890301990 +0200
-@@ -2758,9 +2758,7 @@
-   assert(ret, "cannot locate libjvm");
-   char *rp = nullptr;
-   if (ret && dli_fname[0] != '\0') {
--    rp = os::realpath(dli_fname, buf, buflen);
--  }
--  if (rp == nullptr) {
-+    snprintf(buf, buflen, "%s", dli_fname);
-     return;
-   }
- 
diff --git a/pkgs/development/compilers/openjdk/24/patches/read-truststore-from-env-jdk24.patch b/pkgs/development/compilers/openjdk/24/patches/read-truststore-from-env-jdk24.patch
deleted file mode 100644
index 7ca74359c529..000000000000
--- a/pkgs/development/compilers/openjdk/24/patches/read-truststore-from-env-jdk24.patch
+++ /dev/null
@@ -1,30 +0,0 @@
---- a/src/java.base/share/classes/sun/security/ssl/TrustStoreManager.java	2017-06-26 21:48:25.000000000 -0400
-+++ b/src/java.base/share/classes/sun/security/ssl/TrustStoreManager.java	2017-07-05 20:45:57.491295030 -0400
-@@ -71,6 +71,7 @@
-      *
-      * The preference of the default trusted KeyStore is:
-      *    javax.net.ssl.trustStore
-+     *    system environment variable JAVAX_NET_SSL_TRUSTSTORE
-      *    jssecacerts
-      *    cacerts
-      */
-@@ -125,7 +126,8 @@
-         static TrustStoreDescriptor run() {
-             // Get the system properties for trust store.
-             String storePropName = System.getProperty(
--                    "javax.net.ssl.trustStore", jsseDefaultStore);
-+                    "javax.net.ssl.trustStore",
-+                    System.getenv("JAVAX_NET_SSL_TRUSTSTORE"));
-             String storePropType = System.getProperty(
-                     "javax.net.ssl.trustStoreType",
-                     KeyStore.getDefaultType());
-@@ -137,6 +139,9 @@
-             String temporaryName = "";
-             File temporaryFile = null;
-             long temporaryTime = 0L;
-+            if (storePropName == null) {
-+                storePropName = jsseDefaultStore;
-+            }
-             if (!"NONE".equals(storePropName)) {
-                 String[] fileNames =
-                         new String[] {storePropName, defaultStore};
diff --git a/pkgs/development/compilers/openjdk/24/source.json b/pkgs/development/compilers/openjdk/24/source.json
deleted file mode 100644
index ef9e52624b4c..000000000000
--- a/pkgs/development/compilers/openjdk/24/source.json
+++ /dev/null
@@ -1,6 +0,0 @@
-{
-  "hash": "sha256-YgkTSh7U/tJxiJIi8fxCkVgcogMQbcN4PgjmlcHcOBE=",
-  "owner": "openjdk",
-  "repo": "jdk24u",
-  "rev": "refs/tags/jdk-24.0.2+12"
-}
diff --git a/pkgs/development/compilers/openjdk/25/patches/fix-java-home-jdk25.patch b/pkgs/development/compilers/openjdk/25/patches/fix-java-home-jdk25.patch
new file mode 100644
index 000000000000..8196ffba753c
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/25/patches/fix-java-home-jdk25.patch
@@ -0,0 +1,13 @@
+--- a/src/hotspot/os/linux/os_linux.cpp	2025-04-08 14:43:06.765198522 +0200
++++ b/src/hotspot/os/linux/os_linux.cpp	2025-04-08 14:43:27.890301990 +0200
+@@ -2758,9 +2758,7 @@
+   assert(ret, "cannot locate libjvm");
+   char *rp = nullptr;
+   if (ret && dli_fname[0] != '\0') {
+-    rp = os::realpath(dli_fname, buf, buflen);
+-  }
+-  if (rp == nullptr) {
++    snprintf(buf, buflen, "%s", dli_fname);
+     return;
+   }
+ 
diff --git a/pkgs/development/compilers/openjdk/25/patches/read-truststore-from-env-jdk25.patch b/pkgs/development/compilers/openjdk/25/patches/read-truststore-from-env-jdk25.patch
new file mode 100644
index 000000000000..7ca74359c529
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/25/patches/read-truststore-from-env-jdk25.patch
@@ -0,0 +1,30 @@
+--- a/src/java.base/share/classes/sun/security/ssl/TrustStoreManager.java	2017-06-26 21:48:25.000000000 -0400
++++ b/src/java.base/share/classes/sun/security/ssl/TrustStoreManager.java	2017-07-05 20:45:57.491295030 -0400
+@@ -71,6 +71,7 @@
+      *
+      * The preference of the default trusted KeyStore is:
+      *    javax.net.ssl.trustStore
++     *    system environment variable JAVAX_NET_SSL_TRUSTSTORE
+      *    jssecacerts
+      *    cacerts
+      */
+@@ -125,7 +126,8 @@
+         static TrustStoreDescriptor run() {
+             // Get the system properties for trust store.
+             String storePropName = System.getProperty(
+-                    "javax.net.ssl.trustStore", jsseDefaultStore);
++                    "javax.net.ssl.trustStore",
++                    System.getenv("JAVAX_NET_SSL_TRUSTSTORE"));
+             String storePropType = System.getProperty(
+                     "javax.net.ssl.trustStoreType",
+                     KeyStore.getDefaultType());
+@@ -137,6 +139,9 @@
+             String temporaryName = "";
+             File temporaryFile = null;
+             long temporaryTime = 0L;
++            if (storePropName == null) {
++                storePropName = jsseDefaultStore;
++            }
+             if (!"NONE".equals(storePropName)) {
+                 String[] fileNames =
+                         new String[] {storePropName, defaultStore};
diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index 2a9012113690..6196350c32c8 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -59,14 +59,12 @@
   openjfx17,
   openjfx21,
   openjfx23,
-  openjfx24,
   openjfx25,
   openjfx_jdk ?
     {
       "17" = openjfx17;
       "21" = openjfx21;
       "23" = openjfx23;
-      "24" = openjfx24;
       "25" = openjfx25;
     }
     .${featureVersion} or (throw "JavaFX is not supported on OpenJDK ${featureVersion}"),
@@ -81,7 +79,6 @@
   temurin-bin-17,
   temurin-bin-21,
   temurin-bin-23,
-  temurin-bin-24,
   temurin-bin-25,
   jdk-bootstrap ?
     {
@@ -90,7 +87,6 @@
       "17" = temurin-bin-17.__spliced.buildBuild or temurin-bin-17;
       "21" = temurin-bin-21.__spliced.buildBuild or temurin-bin-21;
       "23" = temurin-bin-23.__spliced.buildBuild or temurin-bin-23;
-      "24" = temurin-bin-24.__spliced.buildBuild or temurin-bin-24;
       "25" = temurin-bin-25.__spliced.buildBuild or temurin-bin-25;
     }
     .${featureVersion},
@@ -107,7 +103,6 @@ let
   atLeast17 = lib.versionAtLeast featureVersion "17";
   atLeast21 = lib.versionAtLeast featureVersion "21";
   atLeast23 = lib.versionAtLeast featureVersion "23";
-  atLeast24 = lib.versionAtLeast featureVersion "24";
   atLeast25 = lib.versionAtLeast featureVersion "25";
 
   tagPrefix = if atLeast11 then "jdk-" else "jdk";
@@ -152,8 +147,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     (
-      if atLeast24 then
-        ./24/patches/fix-java-home-jdk24.patch
+      if atLeast25 then
+        ./25/patches/fix-java-home-jdk25.patch
       else if atLeast21 then
         ./21/patches/fix-java-home-jdk21.patch
       else if atLeast11 then
@@ -162,8 +157,8 @@ stdenv.mkDerivation (finalAttrs: {
         ./8/patches/fix-java-home-jdk8.patch
     )
     (
-      if atLeast24 then
-        ./24/patches/read-truststore-from-env-jdk24.patch
+      if atLeast25 then
+        ./25/patches/read-truststore-from-env-jdk25.patch
       else if atLeast11 then
         ./11/patches/read-truststore-from-env-jdk10.patch
       else
@@ -271,7 +266,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals atLeast21 [
     ensureNewerSourcesForZipFilesHook
   ]
-  ++ lib.optionals atLeast24 [
+  ++ lib.optionals atLeast25 [
     pandoc
   ];
 
@@ -477,7 +472,7 @@ stdenv.mkDerivation (finalAttrs: {
     chmod +x configure
     patchShebangs --build configure
   ''
-  + lib.optionalString atLeast24 ''
+  + lib.optionalString atLeast25 ''
     chmod +x make/scripts/*.{template,sh,pl}
     patchShebangs --build make/scripts
   '';
diff --git a/pkgs/development/compilers/temurin-bin/generate-sources.py b/pkgs/development/compilers/temurin-bin/generate-sources.py
index d101e08b002f..d2f840632a89 100755
--- a/pkgs/development/compilers/temurin-bin/generate-sources.py
+++ b/pkgs/development/compilers/temurin-bin/generate-sources.py
@@ -6,7 +6,7 @@ import re
 import requests
 import sys
 
-feature_versions = (8, 11, 17, 21, 23, 24, 25)
+feature_versions = (8, 11, 17, 21, 23, 25)
 oses = ("mac", "linux", "alpine-linux")
 types = ("jre", "jdk")
 impls = ("hotspot",)
diff --git a/pkgs/development/compilers/temurin-bin/jdk-darwin.nix b/pkgs/development/compilers/temurin-bin/jdk-darwin.nix
index 4677a640e2c8..6a97a46675dc 100644
--- a/pkgs/development/compilers/temurin-bin/jdk-darwin.nix
+++ b/pkgs/development/compilers/temurin-bin/jdk-darwin.nix
@@ -22,9 +22,6 @@ in
   jdk-23 = common { sourcePerArch = sources.jdk.openjdk23; };
   jre-23 = common { sourcePerArch = sources.jre.openjdk23; };
 
-  jdk-24 = common { sourcePerArch = sources.jdk.openjdk24; };
-  jre-24 = common { sourcePerArch = sources.jre.openjdk24; };
-
   jdk-25 = common { sourcePerArch = sources.jdk.openjdk25; };
   jre-25 = common { sourcePerArch = sources.jre.openjdk25; };
 }
diff --git a/pkgs/development/compilers/temurin-bin/jdk-linux.nix b/pkgs/development/compilers/temurin-bin/jdk-linux.nix
index ec2c1168fe68..2ec2e35a80fc 100644
--- a/pkgs/development/compilers/temurin-bin/jdk-linux.nix
+++ b/pkgs/development/compilers/temurin-bin/jdk-linux.nix
@@ -27,9 +27,6 @@ in
   jdk-23 = common { sourcePerArch = sources.jdk.openjdk23; };
   jre-23 = common { sourcePerArch = sources.jre.openjdk23; };
 
-  jdk-24 = common { sourcePerArch = sources.jdk.openjdk24; };
-  jre-24 = common { sourcePerArch = sources.jre.openjdk24; };
-
   jdk-25 = common { sourcePerArch = sources.jdk.openjdk25; };
   jre-25 = common { sourcePerArch = sources.jre.openjdk25; };
 }
diff --git a/pkgs/development/compilers/temurin-bin/sources.json b/pkgs/development/compilers/temurin-bin/sources.json
index 23e0673fb4bb..ba71e263bef1 100644
--- a/pkgs/development/compilers/temurin-bin/sources.json
+++ b/pkgs/development/compilers/temurin-bin/sources.json
@@ -54,22 +54,6 @@
             "version": "23.0.2"
           }
         },
-        "openjdk24": {
-          "aarch64": {
-            "build": "12",
-            "sha256": "5563867bf1abfc466c59bf3d08e9957a30666fe96fb8f9c5bae939ab11d262d5",
-            "url": "https://github.com/adoptium/temurin24-binaries/releases/download/jdk-24.0.2%2B12/OpenJDK24U-jdk_aarch64_alpine-linux_hotspot_24.0.2_12.tar.gz",
-            "version": "24.0.2"
-          },
-          "packageType": "jdk",
-          "vmType": "hotspot",
-          "x86_64": {
-            "build": "12",
-            "sha256": "947ba234c65cdbd4d852e8f2812334ed093530d86b32cca5d9b45d6672186f77",
-            "url": "https://github.com/adoptium/temurin24-binaries/releases/download/jdk-24.0.2%2B12/OpenJDK24U-jdk_x64_alpine-linux_hotspot_24.0.2_12.tar.gz",
-            "version": "24.0.2"
-          }
-        },
         "openjdk25": {
           "aarch64": {
             "build": "36",
@@ -150,22 +134,6 @@
             "version": "23.0.2"
           }
         },
-        "openjdk24": {
-          "aarch64": {
-            "build": "12",
-            "sha256": "389100187cf328c7b6b6b390fc0f5071ab38e93e8a6c06beb11e59363d2fd0d0",
-            "url": "https://github.com/adoptium/temurin24-binaries/releases/download/jdk-24.0.2%2B12/OpenJDK24U-jre_aarch64_alpine-linux_hotspot_24.0.2_12.tar.gz",
-            "version": "24.0.2"
-          },
-          "packageType": "jre",
-          "vmType": "hotspot",
-          "x86_64": {
-            "build": "12",
-            "sha256": "b63b888d2415828168c4d35a62d88f385a5532a20b7391e30a5d5d0a9a73b892",
-            "url": "https://github.com/adoptium/temurin24-binaries/releases/download/jdk-24.0.2%2B12/OpenJDK24U-jre_x64_alpine-linux_hotspot_24.0.2_12.tar.gz",
-            "version": "24.0.2"
-          }
-        },
         "openjdk25": {
           "aarch64": {
             "build": "36",
@@ -326,34 +294,6 @@
             "version": "23.0.2"
           }
         },
-        "openjdk24": {
-          "aarch64": {
-            "build": "12",
-            "sha256": "6f8725d186d05c627176db9c46c732a6ef3ba41d9e9b3775c4727fc8ac642bb2",
-            "url": "https://github.com/adoptium/temurin24-binaries/releases/download/jdk-24.0.2%2B12/OpenJDK24U-jdk_aarch64_linux_hotspot_24.0.2_12.tar.gz",
-            "version": "24.0.2"
-          },
-          "packageType": "jdk",
-          "powerpc64le": {
-            "build": "12",
-            "sha256": "00f55805b4fa34c2557428e7f43ac847a8af0177ecb0b9dd8a6016f313ec43a9",
-            "url": "https://github.com/adoptium/temurin24-binaries/releases/download/jdk-24.0.2%2B12/OpenJDK24U-jdk_ppc64le_linux_hotspot_24.0.2_12.tar.gz",
-            "version": "24.0.2"
-          },
-          "riscv64": {
-            "build": "12",
-            "sha256": "93fb5af13491b5b05ac378002b8a997614dc0f422870c10d5fadcdfcbcd0b948",
-            "url": "https://github.com/adoptium/temurin24-binaries/releases/download/jdk-24.0.2%2B12/OpenJDK24U-jdk_riscv64_linux_hotspot_24.0.2_12.tar.gz",
-            "version": "24.0.2"
-          },
-          "vmType": "hotspot",
-          "x86_64": {
-            "build": "12",
-            "sha256": "aea1cc55e51cf651c85f2f00ad021603fe269c4bb6493fa97a321ad770c9b096",
-            "url": "https://github.com/adoptium/temurin24-binaries/releases/download/jdk-24.0.2%2B12/OpenJDK24U-jdk_x64_linux_hotspot_24.0.2_12.tar.gz",
-            "version": "24.0.2"
-          }
-        },
         "openjdk25": {
           "aarch64": {
             "build": "36",
@@ -548,34 +488,6 @@
             "version": "23.0.2"
           }
         },
-        "openjdk24": {
-          "aarch64": {
-            "build": "12",
-            "sha256": "6b06ed1d91930ef86afc7d2159948aa9b3054b154cd8afda35d1fddd158fc11d",
-            "url": "https://github.com/adoptium/temurin24-binaries/releases/download/jdk-24.0.2%2B12/OpenJDK24U-jre_aarch64_linux_hotspot_24.0.2_12.tar.gz",
-            "version": "24.0.2"
-          },
-          "packageType": "jre",
-          "powerpc64le": {
-            "build": "12",
-            "sha256": "de9ec7034fb369ec9b5d12bba9d51984d14d859006e89ef2b86bbae9bc4c7ae4",
-            "url": "https://github.com/adoptium/temurin24-binaries/releases/download/jdk-24.0.2%2B12/OpenJDK24U-jre_ppc64le_linux_hotspot_24.0.2_12.tar.gz",
-            "version": "24.0.2"
-          },
-          "riscv64": {
-            "build": "12",
-            "sha256": "4a1177077bc5937ec93cfaaff60fd212a8591af241827869c73f87949a1268e9",
-            "url": "https://github.com/adoptium/temurin24-binaries/releases/download/jdk-24.0.2%2B12/OpenJDK24U-jre_riscv64_linux_hotspot_24.0.2_12.tar.gz",
-            "version": "24.0.2"
-          },
-          "vmType": "hotspot",
-          "x86_64": {
-            "build": "12",
-            "sha256": "bee902852ae8b6698e04eb1599dc94af844ae45b72b3b8ec854350b9aba41335",
-            "url": "https://github.com/adoptium/temurin24-binaries/releases/download/jdk-24.0.2%2B12/OpenJDK24U-jre_x64_linux_hotspot_24.0.2_12.tar.gz",
-            "version": "24.0.2"
-          }
-        },
         "openjdk25": {
           "aarch64": {
             "build": "36",
@@ -706,22 +618,6 @@
             "version": "23.0.2"
           }
         },
-        "openjdk24": {
-          "aarch64": {
-            "build": "12",
-            "sha256": "db2ba6f72c19ad8b742303a504f58474bceeb94174a185de5f095c1d45577f1c",
-            "url": "https://github.com/adoptium/temurin24-binaries/releases/download/jdk-24.0.2%2B12/OpenJDK24U-jdk_aarch64_mac_hotspot_24.0.2_12.tar.gz",
-            "version": "24.0.2"
-          },
-          "packageType": "jdk",
-          "vmType": "hotspot",
-          "x86_64": {
-            "build": "12",
-            "sha256": "4f63497563f6f0eb109f6898bb2e45e6cb428a6e4abe0772698493e373e8f0c7",
-            "url": "https://github.com/adoptium/temurin24-binaries/releases/download/jdk-24.0.2%2B12/OpenJDK24U-jdk_x64_mac_hotspot_24.0.2_12.tar.gz",
-            "version": "24.0.2"
-          }
-        },
         "openjdk25": {
           "aarch64": {
             "build": "36",
@@ -814,22 +710,6 @@
             "version": "23.0.2"
           }
         },
-        "openjdk24": {
-          "aarch64": {
-            "build": "12",
-            "sha256": "430546a697213e8a56653ca10ea59557054b2d5451ed82aad3a2cb7359fa1e2f",
-            "url": "https://github.com/adoptium/temurin24-binaries/releases/download/jdk-24.0.2%2B12/OpenJDK24U-jre_aarch64_mac_hotspot_24.0.2_12.tar.gz",
-            "version": "24.0.2"
-          },
-          "packageType": "jre",
-          "vmType": "hotspot",
-          "x86_64": {
-            "build": "12",
-            "sha256": "a246ba0487432ef06d1d13c3588a10663c89b15aea73c8a1c3a81211c4d22627",
-            "url": "https://github.com/adoptium/temurin24-binaries/releases/download/jdk-24.0.2%2B12/OpenJDK24U-jre_x64_mac_hotspot_24.0.2_12.tar.gz",
-            "version": "24.0.2"
-          }
-        },
         "openjdk25": {
           "aarch64": {
             "build": "36",
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f4ab658fb70d..24bd04beec4e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1963,11 +1963,16 @@ mapAliases {
   openjdk22_headless = throw "OpenJDK 22 was removed as it has reached its end of life"; # Added 2024-09-24
   jdk22 = throw "OpenJDK 22 was removed as it has reached its end of life"; # Added 2024-09-24
   jdk22_headless = throw "OpenJDK 22 was removed as it has reached its end of life"; # Added 2024-09-24
+  openjdk24 = throw "OpenJDK 24 was removed as it has reached its end of life"; # Added 2025-10-04
+  openjdk24_headless = throw "OpenJDK 24 was removed as it has reached its end of life"; # Added 2025-10-04
+  jdk24 = throw "OpenJDK 24 was removed as it has reached its end of life"; # Added 2025-10-04
+  jdk24_headless = throw "OpenJDK 24 was removed as it has reached its end of life"; # Added 2025-10-04
   oobicpl = throw "oobicpl was removed as it is unmaintained upstream"; # Added 2025-04-26
   openjfx11 = throw "OpenJFX 11 was removed as it has reached its end of life"; # Added 2024-10-07
   openjfx19 = throw "OpenJFX 19 was removed as it has reached its end of life"; # Added 2024-08-01
   openjfx20 = throw "OpenJFX 20 was removed as it has reached its end of life"; # Added 2024-08-01
   openjfx22 = throw "OpenJFX 22 was removed as it has reached its end of life"; # Added 2024-09-24
+  openjfx24 = throw "OpenJFX 24 was removed as it has reached its end of life"; # Added 2025-10-04
   openjpeg_2 = throw "'openjpeg_2' has been renamed to/replaced by 'openjpeg'"; # Converted to throw 2024-10-17
   openlens = throw "Lens Closed its source code, package obsolete/stale - consider lens as replacement"; # Added 2024-09-04
   openlp = throw "openlp has been removed for now because the outdated version depended on insecure and removed packages and it needs help to upgrade and maintain it; see https://github.com/NixOS/nixpkgs/pull/314882"; # Added 2024-07-29
@@ -2532,6 +2537,8 @@ mapAliases {
   temurin-bin-16 = throw "Temurin 16 has been removed as it has reached its end of life"; # Added 2024-08-01
   temurin-jre-bin-22 = throw "Temurin 22 has been removed as it has reached its end of life"; # Added 2024-09-24
   temurin-bin-22 = throw "Temurin 22 has been removed as it has reached its end of life"; # Added 2024-09-24
+  temurin-bin-24 = throw "Temurin 24 has been removed as it has reached its end of life"; # Added 2025-10-04
+  temurin-jre-bin-24 = throw "Temurin 24 has been removed as it has reached its end of life"; # Added 2025-10-04
   tepl = libgedit-tepl; # Added 2024-04-29
   termplay = throw "'termplay' has been removed due to lack of maintenance upstream"; # Added 2025-01-25
   testVersion = testers.testVersion; # Added 2022-04-20
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 764e7985b0ad..b0be33a6dcca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4411,9 +4411,6 @@ with pkgs;
   temurin-bin-25 = javaPackages.compiler.temurin-bin.jdk-25;
   temurin-jre-bin-25 = javaPackages.compiler.temurin-bin.jre-25;
 
-  temurin-bin-24 = javaPackages.compiler.temurin-bin.jdk-24;
-  temurin-jre-bin-24 = javaPackages.compiler.temurin-bin.jre-24;
-
   temurin-bin-23 = javaPackages.compiler.temurin-bin.jdk-23;
   temurin-jre-bin-23 = javaPackages.compiler.temurin-bin.jre-23;
 
@@ -5090,7 +5087,6 @@ with pkgs;
   openjfx17 = openjfx;
   openjfx21 = callPackage ../by-name/op/openjfx/package.nix { featureVersion = "21"; };
   openjfx23 = callPackage ../by-name/op/openjfx/package.nix { featureVersion = "23"; };
-  openjfx24 = callPackage ../by-name/op/openjfx/package.nix { featureVersion = "24"; };
   openjfx25 = callPackage ../by-name/op/openjfx/package.nix { featureVersion = "25"; };
 
   openjdk8-bootstrap = javaPackages.compiler.openjdk8-bootstrap;
@@ -5123,11 +5119,6 @@ with pkgs;
   jdk23 = openjdk23;
   jdk23_headless = openjdk23_headless;
 
-  openjdk24 = javaPackages.compiler.openjdk24;
-  openjdk24_headless = javaPackages.compiler.openjdk24.headless;
-  jdk24 = openjdk24;
-  jdk24_headless = openjdk24_headless;
-
   openjdk25 = javaPackages.compiler.openjdk25;
   openjdk25_headless = javaPackages.compiler.openjdk25.headless;
   jdk25 = openjdk25;
diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
index f0095f5be91b..fd91ab54cda7 100644
--- a/pkgs/top-level/java-packages.nix
+++ b/pkgs/top-level/java-packages.nix
@@ -49,7 +49,6 @@ with pkgs;
       openjdk17 = mkOpenjdk "17";
       openjdk21 = mkOpenjdk "21";
       openjdk23 = mkOpenjdk "23";
-      openjdk24 = mkOpenjdk "24";
       openjdk25 = mkOpenjdk "25";
 
       # Legacy aliases
