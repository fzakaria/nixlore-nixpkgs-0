From: "Kai Giokas" <kai@giok.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio: experimental 2.1.12 -> 2.1.20, add arm64
Date: Fri, 18 Sep 2026 22:13:19 +0000
Message-ID: <564727.patch.ed429d3b904c@nixpkgs.nixlore.dev>
In-Reply-To: <564727@nixpkgs.nixlore.dev>
References: <564727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564727/commits/ed429d3b904cf445c9299691c7a34d693a026769
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arm64 builds are now available for experimental versions since 2.1.18.

reference: https://factorio.com/blog/post/fff-446
---
 pkgs/by-name/fa/factorio/package.nix   |  5 +-
 pkgs/by-name/fa/factorio/update.py     | 85 +++++++++++++++++++-------
 pkgs/by-name/fa/factorio/versions.json | 85 +++++++++++++++++++++-----
 3 files changed, 135 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index ce6451c8c423..9486d28c7be0 100644
--- a/pkgs/by-name/fa/factorio/package.nix
+++ b/pkgs/by-name/fa/factorio/package.nix
@@ -241,7 +241,10 @@ let
         priegger
         lukegb
       ];
-      platforms = [ "x86_64-linux" ];
+      platforms = [
+        "x86_64-linux"
+        "aarch64-linux"
+      ];
       mainProgram = "factorio";
     };
   };
diff --git a/pkgs/by-name/fa/factorio/update.py b/pkgs/by-name/fa/factorio/update.py
index a2322a3fb6fc..a0cbd0484fac 100755
--- a/pkgs/by-name/fa/factorio/update.py
+++ b/pkgs/by-name/fa/factorio/update.py
@@ -1,18 +1,16 @@
 #!/usr/bin/env nix-shell
 #! nix-shell -i python -p "python3.withPackages (ps: with ps; [ ps.absl-py ps.requests ])"
 
-from collections import defaultdict
 import copy
-from dataclasses import dataclass
 import json
 import os.path
-from typing import Callable, Dict
+from collections import defaultdict
+from collections.abc import Callable
+from dataclasses import dataclass
+from functools import total_ordering
 
-from absl import app
-from absl import flags
-from absl import logging
 import requests
-
+from absl import app, flags, logging
 
 FACTORIO_RELEASES = "https://factorio.com/api/latest-releases"
 FACTORIO_HASHES = "https://factorio.com/download/sha256sums/"
@@ -33,11 +31,26 @@ flags.DEFINE_list(
 )
 
 
+@dataclass
+@total_ordering
+class Version:
+    version: str
+    @property
+    def ver(self):
+        return [int(v) for v in self.version.split(".")]
+    def __eq__(self, other):
+        return self.ver == other.ver
+    def __lt__(self, other):
+        return self.ver < other.ver
+
+
 @dataclass
 class System:
     nix_name: str
     url_name: str
     tar_name: str
+    file_name: str
+    min_ver: Version
 
 
 @dataclass
@@ -52,34 +65,60 @@ class ReleaseChannel:
     name: str
 
 
-FactorioVersionsJSON = Dict[str, Dict[str, str]]
-OurVersionJSON = Dict[str, Dict[str, Dict[str, Dict[str, str]]]]
+FactorioVersionsJSON = dict[str, dict[str, str]]
+OurVersionJSON = dict[str, dict[str, dict[str, dict[str, str]]]]
 
-FactorioHashes = Dict[str, str]
+FactorioHashes = dict[str, str]
 
 
 SYSTEMS = [
-    System(nix_name="x86_64-linux", url_name="linux64", tar_name="x64"),
+    System(
+        nix_name="x86_64-linux",
+        url_name="linux64",
+        tar_name="x64",
+        file_name="linux",
+        min_ver=Version("1.1.86"),
+   ),
+    System(
+        nix_name="aarch64-linux",
+        url_name="linux-arm64",
+        tar_name="arm64",
+        file_name="linux-arm64",
+        min_ver=Version("2.1.18"),
+    ),
 ]
 
 RELEASE_TYPES = [
     ReleaseType(
         "alpha",
         needs_auth=True,
-        hash_filename_format=["factorio_linux_{version}.tar.xz"],
+        hash_filename_format=[
+            "factorio_{system.url_name}_{version}.tar.xz",
+            "factorio_{system.file_name}_{version}.tar.xz",
+        ],
+    ),
+    ReleaseType(
+        "demo",
+        hash_filename_format=[
+            "factorio-demo_{system.url_name}_{version}.tar.xz",
+            "factorio-demo_{system.file_name}_{version}.tar.xz",
+        ],
     ),
-    ReleaseType("demo", hash_filename_format=["factorio-demo_linux_{version}.tar.xz"]),
     ReleaseType(
         "headless",
         hash_filename_format=[
-            "factorio-headless_linux_{version}.tar.xz",
-            "factorio_headless_x64_{version}.tar.xz",
+            "factorio-headless_{system.url_name}_{version}.tar.xz",
+            "factorio-headless_{system.file_name}_{version}.tar.xz",
+            "factorio_headless_{system.tar_name}_{version}.tar.xz",
         ],
     ),
     ReleaseType(
         "expansion",
         needs_auth=True,
-        hash_filename_format=["factorio-space-age_linux_{version}.tar.xz"],
+        hash_filename_format=[
+            "factorio-space-age_{system.url_name}_{version}.tar.xz",
+            "factorio-space-age_{system.file_name}_{version}.tar.xz",
+        ],
     ),
 ]
 
@@ -141,7 +180,7 @@ def generate_our_versions(factorio_versions: FactorioVersionsJSON) -> OurVersion
         for release_type in RELEASE_TYPES:
             for release_channel in RELEASE_CHANNELS:
                 version = factorio_versions[release_channel.name].get(release_type.name)
-                if version is None:
+                if version is None or Version(version) < system.min_ver:
                     continue
                 this_release = {
                     "name": f"factorio_{release_type.name}_{system.tar_name}-{version}.tar.xz",
@@ -149,7 +188,7 @@ def generate_our_versions(factorio_versions: FactorioVersionsJSON) -> OurVersion
                     "version": version,
                     "needsAuth": release_type.needs_auth,
                     "candidateHashFilenames": [
-                        fmt.format(version=version)
+                        fmt.format(version=version, system=system)
                         for fmt in release_type.hash_filename_format
                     ],
                     "tarDirectory": system.tar_name,
@@ -162,7 +201,7 @@ def generate_our_versions(factorio_versions: FactorioVersionsJSON) -> OurVersion
 
 def iter_version(
     versions: OurVersionJSON,
-    it: Callable[[str, str, str, Dict[str, str]], Dict[str, str]],
+    it: Callable[[str, str, str, dict[str, str]], dict[str, str]],
 ) -> OurVersionJSON:
     versions = copy.deepcopy(versions)
     for system_name, system in versions.items():
@@ -181,8 +220,8 @@ def merge_versions(old: OurVersionJSON, new: OurVersionJSON) -> OurVersionJSON:
         system_name: str,
         release_type_name: str,
         release_channel_name: str,
-        release: Dict[str, str],
-    ) -> Dict[str, str]:
+        release: dict[str, str],
+    ) -> dict[str, str]:
         old_system = old.get(system_name, {})
         old_release_type = old_system.get(release_type_name, {})
         old_release = old_release_type.get(release_channel_name, {})
@@ -235,8 +274,8 @@ def fill_in_hash(
         system_name: str,
         release_type_name: str,
         release_channel_name: str,
-        release: Dict[str, str],
-    ) -> Dict[str, str]:
+        release: dict[str, str],
+    ) -> dict[str, str]:
         for candidate_filename in release["candidateHashFilenames"]:
             if candidate_filename in factorio_hashes:
                 release["sha256"] = factorio_hashes[candidate_filename]
diff --git a/pkgs/by-name/fa/factorio/versions.json b/pkgs/by-name/fa/factorio/versions.json
index 7242c663e25f..8019aafa56ae 100644
--- a/pkgs/by-name/fa/factorio/versions.json
+++ b/pkgs/by-name/fa/factorio/versions.json
@@ -1,19 +1,66 @@
 {
+  "aarch64-linux": {
+    "alpha": {
+      "experimental": {
+        "candidateHashFilenames": [
+          "factorio_linux-arm64_2.1.20.tar.xz",
+          "factorio_linux-arm64_2.1.20.tar.xz"
+        ],
+        "name": "factorio_alpha_arm64-2.1.20.tar.xz",
+        "needsAuth": true,
+        "sha256": "78420b2a8347ab1d9840c63d8dea439d191617d7748bb5562323faef484715fc",
+        "tarDirectory": "arm64",
+        "url": "https://factorio.com/get-download/2.1.20/alpha/linux-arm64",
+        "version": "2.1.20"
+      }
+    },
+    "expansion": {
+      "experimental": {
+        "candidateHashFilenames": [
+          "factorio-space-age_linux-arm64_2.1.20.tar.xz",
+          "factorio-space-age_linux-arm64_2.1.20.tar.xz"
+        ],
+        "name": "factorio_expansion_arm64-2.1.20.tar.xz",
+        "needsAuth": true,
+        "sha256": "373417bab9ac51cdedfc88307ae9562ae0d27a3cb29bb5aa748945169e5a8a76",
+        "tarDirectory": "arm64",
+        "url": "https://factorio.com/get-download/2.1.20/expansion/linux-arm64",
+        "version": "2.1.20"
+      }
+    },
+    "headless": {
+      "experimental": {
+        "candidateHashFilenames": [
+          "factorio-headless_linux-arm64_2.1.20.tar.xz",
+          "factorio-headless_linux-arm64_2.1.20.tar.xz",
+          "factorio_headless_arm64_2.1.20.tar.xz"
+        ],
+        "name": "factorio_headless_arm64-2.1.20.tar.xz",
+        "needsAuth": false,
+        "sha256": "6543968b416129f7ce905714e649bf7ae7b63e9eb2a01de53687ce1adf58d517",
+        "tarDirectory": "arm64",
+        "url": "https://factorio.com/get-download/2.1.20/headless/linux-arm64",
+        "version": "2.1.20"
+      }
+    }
+  },
   "x86_64-linux": {
     "alpha": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio_linux_2.1.12.tar.xz"
+          "factorio_linux64_2.1.20.tar.xz",
+          "factorio_linux_2.1.20.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.1.12.tar.xz",
+        "name": "factorio_alpha_x64-2.1.20.tar.xz",
         "needsAuth": true,
-        "sha256": "551765f1c0b3d7500cdfd86f6ee9811d081341f23326ee07d6cb8b649d890b0e",
+        "sha256": "cb50311886b4e4218d1bdf9afe18b2b0298696f2a2b3711494676ac1fc77242a",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.12/alpha/linux64",
-        "version": "2.1.12"
+        "url": "https://factorio.com/get-download/2.1.20/alpha/linux64",
+        "version": "2.1.20"
       },
       "stable": {
         "candidateHashFilenames": [
+          "factorio_linux64_2.0.77.tar.xz",
           "factorio_linux_2.0.77.tar.xz"
         ],
         "name": "factorio_alpha_x64-2.0.77.tar.xz",
@@ -27,6 +74,7 @@
     "demo": {
       "experimental": {
         "candidateHashFilenames": [
+          "factorio-demo_linux64_2.0.77.tar.xz",
           "factorio-demo_linux_2.0.77.tar.xz"
         ],
         "name": "factorio_demo_x64-2.0.77.tar.xz",
@@ -38,6 +86,7 @@
       },
       "stable": {
         "candidateHashFilenames": [
+          "factorio-demo_linux64_2.0.77.tar.xz",
           "factorio-demo_linux_2.0.77.tar.xz"
         ],
         "name": "factorio_demo_x64-2.0.77.tar.xz",
@@ -51,17 +100,19 @@
     "expansion": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux_2.1.12.tar.xz"
+          "factorio-space-age_linux64_2.1.20.tar.xz",
+          "factorio-space-age_linux_2.1.20.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.1.12.tar.xz",
+        "name": "factorio_expansion_x64-2.1.20.tar.xz",
         "needsAuth": true,
-        "sha256": "abffbe356b15081017e0d319e4498210d162557cfc61aea0c425c892ffad3214",
+        "sha256": "eaf3cd9a3274a6e6ea0d44840f02403440ab039b70dd37d5717e6a988ce0a08d",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.12/expansion/linux64",
-        "version": "2.1.12"
+        "url": "https://factorio.com/get-download/2.1.20/expansion/linux64",
+        "version": "2.1.20"
       },
       "stable": {
         "candidateHashFilenames": [
+          "factorio-space-age_linux64_2.0.77.tar.xz",
           "factorio-space-age_linux_2.0.77.tar.xz"
         ],
         "name": "factorio_expansion_x64-2.0.77.tar.xz",
@@ -75,18 +126,20 @@
     "headless": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-headless_linux_2.1.12.tar.xz",
-          "factorio_headless_x64_2.1.12.tar.xz"
+          "factorio-headless_linux64_2.1.20.tar.xz",
+          "factorio-headless_linux_2.1.20.tar.xz",
+          "factorio_headless_x64_2.1.20.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.1.12.tar.xz",
+        "name": "factorio_headless_x64-2.1.20.tar.xz",
         "needsAuth": false,
-        "sha256": "885ff029a40b0edd815cfe1fc13845f232723da1ea8fe9a83eae114d1eccd3fe",
+        "sha256": "421a483dbcf69b76d854b7fdb86a800c94da04e414c20803c9fce82fc191bbb5",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.12/headless/linux64",
-        "version": "2.1.12"
+        "url": "https://factorio.com/get-download/2.1.20/headless/linux64",
+        "version": "2.1.20"
       },
       "stable": {
         "candidateHashFilenames": [
+          "factorio-headless_linux64_2.0.77.tar.xz",
           "factorio-headless_linux_2.0.77.tar.xz",
           "factorio_headless_x64_2.0.77.tar.xz"
         ],
