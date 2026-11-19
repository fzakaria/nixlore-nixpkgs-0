From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] temurin-bin-25: update for java4shell
Date: Thu, 19 Nov 2026 09:37:25 +0000
Message-ID: <590304.patch.b2a08413e315@nixpkgs.nixlore.dev>
In-Reply-To: <590304@nixpkgs.nixlore.dev>
References: <590304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590304/commits/b2a08413e315a638988c0532092a986fa2a9a86a
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pin published Temurin 25.0.5.1 binaries and preserve the fourth version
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
index bddf25f639a1..301bbbce393c 100644
--- a/pkgs/development/compilers/temurin-bin/sources.json
+++ b/pkgs/development/compilers/temurin-bin/sources.json
@@ -370,10 +370,10 @@
           },
           "vmType": "hotspot",
           "x86_64": {
-            "build": "1",
-            "sha256": "dbb698396d478e7fa2b1e50f4103324b2a99b90569ee27c33f2261f9215cf41e",
-            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jdk_x64_linux_hotspot_25.0.4.1_1.tar.gz",
-            "version": "25.0.4"
+            "build": "2",
+            "sha256": "760f91b22c3efc9bd1b64ff950598231be82928cc807e30691a0e7a2995a62c0",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jdk_x64_linux_hotspot_25.0.5.1_2.tar.gz",
+            "version": "25.0.5.1"
           }
         },
         "openjdk26": {
@@ -484,10 +484,10 @@
           },
           "vmType": "hotspot",
           "x86_64": {
-            "build": "1",
-            "sha256": "c51cb1900283b00e7f9b1db1c6e430cc168d43ed240f496eb34b4d5796fdb81d",
-            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jmods_x64_linux_hotspot_25.0.4.1_1.tar.gz",
-            "version": "25.0.4"
+            "build": "2",
+            "sha256": "dc3ddb2debedd571473622a77e847dc6627959e7031f0a8ff17ad88b8f4f7f20",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jmods_x64_linux_hotspot_25.0.5.1_2.tar.gz",
+            "version": "25.0.5.1"
           }
         },
         "openjdk26": {
@@ -666,10 +666,10 @@
           },
           "vmType": "hotspot",
           "x86_64": {
-            "build": "1",
-            "sha256": "1731a34baadec5479258ea0202e4d5d865d2efeee60cb0c7d7eb056fe96ca219",
-            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jre_x64_linux_hotspot_25.0.4.1_1.tar.gz",
-            "version": "25.0.4"
+            "build": "2",
+            "sha256": "2edef9e4f81ec5ee426d023336d4cfbd7b4644e99884e7a73a6a867b70b17acf",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jre_x64_linux_hotspot_25.0.5.1_2.tar.gz",
+            "version": "25.0.5.1"
           }
         },
         "openjdk26": {
@@ -810,10 +810,10 @@
         },
         "openjdk25": {
           "aarch64": {
-            "build": "1",
-            "sha256": "61979887f7506a24a57439ff99adb8b3a7fc89977d9cfe3b8984f58a981b7b9d",
-            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jdk_aarch64_mac_hotspot_25.0.4.1_1.tar.gz",
-            "version": "25.0.4"
+            "build": "2",
+            "sha256": "248353ea41be39d5d2c1c67c7ce0ae4d1668966aacd0c5308464bc1be42f677b",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jdk_aarch64_mac_hotspot_25.0.5.1_2.tar.gz",
+            "version": "25.0.5.1"
           },
           "packageType": "jdk",
           "vmType": "hotspot",
@@ -864,10 +864,10 @@
       "jmods": {
         "openjdk25": {
           "aarch64": {
-            "build": "1",
-            "sha256": "182f3c09df135883f3800bfd5e1e5b65a2cd44172863be8e7db48bb3d8233bd9",
-            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jmods_aarch64_mac_hotspot_25.0.4.1_1.tar.gz",
-            "version": "25.0.4"
+            "build": "2",
+            "sha256": "a0ed7960eb9c59bdbebfdb11597760ef76de4a2ac45487fa9cbeabf58ebe4e1a",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jmods_aarch64_mac_hotspot_25.0.5.1_2.tar.gz",
+            "version": "25.0.5.1"
           },
           "packageType": "jmods",
           "vmType": "hotspot",
@@ -956,10 +956,10 @@
         },
         "openjdk25": {
           "aarch64": {
-            "build": "1",
-            "sha256": "5b02bcc908da092e7e00b9772d4f9bbb87f44a60b7c90f7cf5a91a1d98f37e1b",
-            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jre_aarch64_mac_hotspot_25.0.4.1_1.tar.gz",
-            "version": "25.0.4"
+            "build": "2",
+            "sha256": "70adbb3ce5cf924c8b60dd84272fdd5fba6d021014aa0c1f5cf66a198bd270c5",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jre_aarch64_mac_hotspot_25.0.5.1_2.tar.gz",
+            "version": "25.0.5.1"
           },
           "packageType": "jre",
           "vmType": "hotspot",
