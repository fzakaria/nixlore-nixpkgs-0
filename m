From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] temurin-bin-27: update for java4shell
Date: Thu, 19 Nov 2026 09:37:28 +0000
Message-ID: <590305.patch.2c1bdb49fdfe@nixpkgs.nixlore.dev>
In-Reply-To: <590305@nixpkgs.nixlore.dev>
References: <590305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590305/commits/2c1bdb49fdfea19e34fa519856f0283f22d17ad7
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pin published Temurin 27.0.1.1 binaries and preserve the fourth version
component in generated metadata.

https://adoptium.net/news/2026/11/temurin-november-2026-cspu-java4shell/

Assisted-by: OpenAI Codex ([GPT-6.2 Sol](https://models.dev/models/openai/gpt-6.2-sol/))
Signed-off-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
---
 .../compilers/temurin-bin/generate-sources.py | 10 ++--
 .../compilers/temurin-bin/sources.json        | 48 +++++++++----------
 2 files changed, 29 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/compilers/temurin-bin/generate-sources.py b/pkgs/development/compilers/temurin-bin/generate-sources.py
index 7a8799dacca6..810e1c09f258 100755
--- a/pkgs/development/compilers/temurin-bin/generate-sources.py
+++ b/pkgs/development/compilers/temurin-bin/generate-sources.py
@@ -28,11 +28,11 @@ def generate_sources(assets, feature_version, out):
         if binary["heap_size"] != "normal": continue
         if binary["architecture"] not in arch_to_nixos: continue
 
-        version = ".".join(str(v) for v in [
-            asset["version"]["major"],
-            asset["version"]["minor"],
-            asset["version"]["security"]
-        ])
+        version_info = asset["version"]
+        version_parts = [version_info["major"], version_info["minor"], version_info["security"]]
+        if version_info.get("patch"):
+            version_parts.append(version_info["patch"])
+        version = ".".join(map(str, version_parts))
         build = str(asset["version"]["build"])
 
         arch_map = (
diff --git a/pkgs/development/compilers/temurin-bin/sources.json b/pkgs/development/compilers/temurin-bin/sources.json
index bddf25f639a1..7b43d0f43130 100644
--- a/pkgs/development/compilers/temurin-bin/sources.json
+++ b/pkgs/development/compilers/temurin-bin/sources.json
@@ -80,10 +80,10 @@
           "packageType": "jdk",
           "vmType": "hotspot",
           "x86_64": {
-            "build": "35",
-            "sha256": "45aef7cd5ae667c6f5dd100c96a99e5a00e61c512664bb13326cf149b7d37e0f",
-            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27%2B35/OpenJDK27U-jdk_x64_alpine-linux_hotspot_27_35.tar.gz",
-            "version": "27.0.0"
+            "build": "4",
+            "sha256": "5ac34cbeed56fba0456cf94d1d8df3568ab852e196f54abf5172257f3d167dda",
+            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27.0.1.1%2B4/OpenJDK27U-jdk_x64_alpine-linux_hotspot_27.0.1.1_4.tar.gz",
+            "version": "27.0.1.1"
           }
         },
         "openjdk8": {
@@ -140,10 +140,10 @@
           "packageType": "jmods",
           "vmType": "hotspot",
           "x86_64": {
-            "build": "35",
-            "sha256": "b72df3249081b1ada8ef31f22d8fc8fd78f79083c1a79495b32e0c00bcea8031",
-            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27%2B35/OpenJDK27U-jmods_x64_alpine-linux_hotspot_27_35.tar.gz",
-            "version": "27.0.0"
+            "build": "4",
+            "sha256": "dacb7c95deacf5a6cb06f221acd42c5f658f35ff347d8aa61c1a48b4054e78bb",
+            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27.0.1.1%2B4/OpenJDK27U-jmods_x64_alpine-linux_hotspot_27.0.1.1_4.tar.gz",
+            "version": "27.0.1.1"
           }
         }
       },
@@ -226,10 +226,10 @@
           "packageType": "jre",
           "vmType": "hotspot",
           "x86_64": {
-            "build": "35",
-            "sha256": "09323dd71131eb7f30a98cd4a6e050fe10135a23ab5e7ad01b0e097e533ce7c3",
-            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27%2B35/OpenJDK27U-jre_x64_alpine-linux_hotspot_27_35.tar.gz",
-            "version": "27.0.0"
+            "build": "4",
+            "sha256": "b77dceb6bc1ddcddb2a1c291d1e972d5e6eda22c15c4cb843c95ea36f833023f",
+            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27.0.1.1%2B4/OpenJDK27U-jre_x64_alpine-linux_hotspot_27.0.1.1_4.tar.gz",
+            "version": "27.0.1.1"
           }
         },
         "openjdk8": {
@@ -420,10 +420,10 @@
           },
           "vmType": "hotspot",
           "x86_64": {
-            "build": "35",
-            "sha256": "1cf69a4848ffb728b3b260dfd45206a51566ab571a02a30092271d4c580bccbc",
-            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27%2B35/OpenJDK27U-jdk_x64_linux_hotspot_27_35.tar.gz",
-            "version": "27.0.0"
+            "build": "4",
+            "sha256": "005e57ee860978acfeeff1be2b30f770664fe2b941e9b803c61c76992086d107",
+            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27.0.1.1%2B4/OpenJDK27U-jdk_x64_linux_hotspot_27.0.1.1_4.tar.gz",
+            "version": "27.0.1.1"
           }
         },
         "openjdk8": {
@@ -534,10 +534,10 @@
           },
           "vmType": "hotspot",
           "x86_64": {
-            "build": "35",
-            "sha256": "b9188bac7c0e4836f5b69b2401812d8add4a98eb0cfc2590c29d66dfd965ae5b",
-            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27%2B35/OpenJDK27U-jmods_x64_linux_hotspot_27_35.tar.gz",
-            "version": "27.0.0"
+            "build": "4",
+            "sha256": "1dca533664464a38d6a780107053ecc79035ff324f925bfba7efdf6c1f465126",
+            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27.0.1.1%2B4/OpenJDK27U-jmods_x64_linux_hotspot_27.0.1.1_4.tar.gz",
+            "version": "27.0.1.1"
           }
         }
       },
@@ -716,10 +716,10 @@
           },
           "vmType": "hotspot",
           "x86_64": {
-            "build": "35",
-            "sha256": "2cb1b81ab49f516e5aeb28ee8acf3c73d64c77ca432ac959c6511a335342d8e9",
-            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27%2B35/OpenJDK27U-jre_x64_linux_hotspot_27_35.tar.gz",
-            "version": "27.0.0"
+            "build": "4",
+            "sha256": "9e15835ca3451a0089aac2c3667c009bc2743b9cb15030a14c6f5ec05f8d5aaf",
+            "url": "https://github.com/adoptium/temurin27-binaries/releases/download/jdk-27.0.1.1%2B4/OpenJDK27U-jre_x64_linux_hotspot_27.0.1.1_4.tar.gz",
+            "version": "27.0.1.1"
           }
         },
         "openjdk8": {
