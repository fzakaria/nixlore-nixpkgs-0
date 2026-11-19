From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] temurin-bin-21: update for java4shell
Date: Thu, 19 Nov 2026 09:37:21 +0000
Message-ID: <590303.patch.5ee6428de86c@nixpkgs.nixlore.dev>
In-Reply-To: <590303@nixpkgs.nixlore.dev>
References: <590303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590303/commits/5ee6428de86c711b8b6e6f144182ef75fc19241b
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pin published Temurin 21.0.13.1 binaries and preserve the fourth version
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
index bddf25f639a1..2733ad7127f6 100644
--- a/pkgs/development/compilers/temurin-bin/sources.json
+++ b/pkgs/development/compilers/temurin-bin/sources.json
@@ -329,10 +329,10 @@
           },
           "packageType": "jdk",
           "powerpc64le": {
-            "build": "1",
-            "sha256": "042482fa372f12741ceb721397e277b4e69672182aaa45a1bf7af55d9ba876d6",
-            "url": "https://github.com/adoptium/temurin21-binaries/releases/download/jdk-21.0.12.1%2B1/OpenJDK21U-jdk_ppc64le_linux_hotspot_21.0.12.1_1.tar.gz",
-            "version": "21.0.12"
+            "build": "2",
+            "sha256": "4d3d75690785cf593002446005427bb3c61de163f2469343572cdcb0d258ed62",
+            "url": "https://github.com/adoptium/temurin21-binaries/releases/download/jdk-21.0.13.1%2B2/OpenJDK21U-jdk_ppc64le_linux_hotspot_21.0.13.1_2.tar.gz",
+            "version": "21.0.13.1"
           },
           "riscv64": {
             "build": "1",
@@ -342,10 +342,10 @@
           },
           "vmType": "hotspot",
           "x86_64": {
-            "build": "1",
-            "sha256": "ce79869e1307ed8ee1e2baa86a412b1eb5b75d10a01006d788a6f968bcfaee94",
-            "url": "https://github.com/adoptium/temurin21-binaries/releases/download/jdk-21.0.12.1%2B1/OpenJDK21U-jdk_x64_linux_hotspot_21.0.12.1_1.tar.gz",
-            "version": "21.0.12"
+            "build": "2",
+            "sha256": "bb8a93f9ae6e7a693b2b721e85dbeff26ae1a77447985a8d7afcdd9c7cf6222e",
+            "url": "https://github.com/adoptium/temurin21-binaries/releases/download/jdk-21.0.13.1%2B2/OpenJDK21U-jdk_x64_linux_hotspot_21.0.13.1_2.tar.gz",
+            "version": "21.0.13.1"
           }
         },
         "openjdk25": {
@@ -625,10 +625,10 @@
           },
           "packageType": "jre",
           "powerpc64le": {
-            "build": "1",
-            "sha256": "d2f07f1d97faab23b3add1af92db402b721b5b251cedab7144fdd4b2bf2e2f13",
-            "url": "https://github.com/adoptium/temurin21-binaries/releases/download/jdk-21.0.12.1%2B1/OpenJDK21U-jre_ppc64le_linux_hotspot_21.0.12.1_1.tar.gz",
-            "version": "21.0.12"
+            "build": "2",
+            "sha256": "7fbeba1a2ba03533657bf16655e642de7b32c1bf074a3e2eb406f7cfc0f29a14",
+            "url": "https://github.com/adoptium/temurin21-binaries/releases/download/jdk-21.0.13.1%2B2/OpenJDK21U-jre_ppc64le_linux_hotspot_21.0.13.1_2.tar.gz",
+            "version": "21.0.13.1"
           },
           "riscv64": {
             "build": "1",
@@ -638,10 +638,10 @@
           },
           "vmType": "hotspot",
           "x86_64": {
-            "build": "1",
-            "sha256": "2413149700df0f7d440500a84a8f764c535f21e5a5e87d38328b64eec2c5b500",
-            "url": "https://github.com/adoptium/temurin21-binaries/releases/download/jdk-21.0.12.1%2B1/OpenJDK21U-jre_x64_linux_hotspot_21.0.12.1_1.tar.gz",
-            "version": "21.0.12"
+            "build": "2",
+            "sha256": "18f44fab9065217f3ba61d0eef8a7b5f3c3713aa7293001b0d4ac10ede3850f0",
+            "url": "https://github.com/adoptium/temurin21-binaries/releases/download/jdk-21.0.13.1%2B2/OpenJDK21U-jre_x64_linux_hotspot_21.0.13.1_2.tar.gz",
+            "version": "21.0.13.1"
           }
         },
         "openjdk25": {
@@ -794,10 +794,10 @@
         },
         "openjdk21": {
           "aarch64": {
-            "build": "1",
-            "sha256": "3623232f33a9c3baadf304480b2535f9a3cba8a58d42ecbb438ba267315d9998",
-            "url": "https://github.com/adoptium/temurin21-binaries/releases/download/jdk-21.0.12.1%2B1/OpenJDK21U-jdk_aarch64_mac_hotspot_21.0.12.1_1.tar.gz",
-            "version": "21.0.12"
+            "build": "2",
+            "sha256": "48067f2b7c958ed104a9d8a5749be7d25220b0a356b4d2d1bcfaab3e16ad0b14",
+            "url": "https://github.com/adoptium/temurin21-binaries/releases/download/jdk-21.0.13.1%2B2/OpenJDK21U-jdk_aarch64_mac_hotspot_21.0.13.1_2.tar.gz",
+            "version": "21.0.13.1"
           },
           "packageType": "jdk",
           "vmType": "hotspot",
@@ -940,10 +940,10 @@
         },
         "openjdk21": {
           "aarch64": {
-            "build": "1",
-            "sha256": "dec50fc6f9fcd4fe3ae8cabf5a5fa68f6afc48841f7698e468e9aa5d54beed84",
-            "url": "https://github.com/adoptium/temurin21-binaries/releases/download/jdk-21.0.12.1%2B1/OpenJDK21U-jre_aarch64_mac_hotspot_21.0.12.1_1.tar.gz",
-            "version": "21.0.12"
+            "build": "2",
+            "sha256": "848feb1906c7de79de4f8391636042193fbd46eff86e26299506c4656f62c260",
+            "url": "https://github.com/adoptium/temurin21-binaries/releases/download/jdk-21.0.13.1%2B2/OpenJDK21U-jre_aarch64_mac_hotspot_21.0.13.1_2.tar.gz",
+            "version": "21.0.13.1"
           },
           "packageType": "jre",
           "vmType": "hotspot",
