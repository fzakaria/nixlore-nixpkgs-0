From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] temurin-bin-17: update for java4shell
Date: Wed, 18 Nov 2026 21:33:40 +0000
Message-ID: <590084.patch.811dd13bc61c@nixpkgs.nixlore.dev>
In-Reply-To: <590084@nixpkgs.nixlore.dev>
References: <590084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590084/commits/811dd13bc61cbd5d50b6141ac675593ec1c282f5
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pin published Temurin 17.0.21.1 binaries and preserve the fourth version
component in generated metadata.

https://adoptium.net/news/2026/11/temurin-november-2026-cspu-java4shell/

Assisted-by: OpenAI Codex ([GPT-6.2 Sol](https://models.dev/models/openai/gpt-6.2-sol/))
Signed-off-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
---
 .../compilers/temurin-bin/generate-sources.py    | 10 +++++-----
 .../compilers/temurin-bin/sources.json           | 16 ++++++++--------
 2 files changed, 13 insertions(+), 13 deletions(-)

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
index bddf25f639a1..0e44fa9b5623 100644
--- a/pkgs/development/compilers/temurin-bin/sources.json
+++ b/pkgs/development/compilers/temurin-bin/sources.json
@@ -314,10 +314,10 @@
           },
           "vmType": "hotspot",
           "x86_64": {
-            "build": "1",
-            "sha256": "3808d1d15e3ec6bd5b84057fb5d84c33d8a1536a258146bcea2e603fc726e08e",
-            "url": "https://github.com/adoptium/temurin17-binaries/releases/download/jdk-17.0.20.1%2B1/OpenJDK17U-jdk_x64_linux_hotspot_17.0.20.1_1.tar.gz",
-            "version": "17.0.20"
+            "build": "2",
+            "sha256": "0b0ac5eab6db6abaec68c9913bcddb31321e5da411c45073d520d9c125e6f7b4",
+            "url": "https://github.com/adoptium/temurin17-binaries/releases/download/jdk-17.0.21.1%2B2/OpenJDK17U-jdk_x64_linux_hotspot_17.0.21.1_2.tar.gz",
+            "version": "17.0.21.1"
           }
         },
         "openjdk21": {
@@ -610,10 +610,10 @@
           },
           "vmType": "hotspot",
           "x86_64": {
-            "build": "1",
-            "sha256": "0b2b640e3046b64c8ec504de0ab9d91bb5610182bda21fad454681ce54d45a62",
-            "url": "https://github.com/adoptium/temurin17-binaries/releases/download/jdk-17.0.20.1%2B1/OpenJDK17U-jre_x64_linux_hotspot_17.0.20.1_1.tar.gz",
-            "version": "17.0.20"
+            "build": "2",
+            "sha256": "5a092a0bc21de4c3d855480edd7945be9cfe157b38cdb84dac280511893bb009",
+            "url": "https://github.com/adoptium/temurin17-binaries/releases/download/jdk-17.0.21.1%2B2/OpenJDK17U-jre_x64_linux_hotspot_17.0.21.1_2.tar.gz",
+            "version": "17.0.21.1"
           }
         },
         "openjdk21": {
