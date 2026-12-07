From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] chatgpt: 26.1120.50957 -> 26.1123.101703
Date: Mon, 07 Dec 2026 02:44:36 +0000
Message-ID: <598565.patch.50750fae6a44@nixpkgs.nixlore.dev>
In-Reply-To: <598565@nixpkgs.nixlore.dev>
References: <598565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598565/commits/50750fae6a44c16aac754087d31bdb9710930eea
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
(cherry picked from commit 2e032a32bad914c799c9cbd857ded7f5ed310c60)
---
 pkgs/by-name/ch/chatgpt/package.nix |  3 +++
 pkgs/by-name/ch/chatgpt/source.json | 32 +++++++++++++++++------------
 2 files changed, 22 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
index 9adca9ac1cbe..43ae04b680cf 100644
--- a/pkgs/by-name/ch/chatgpt/package.nix
+++ b/pkgs/by-name/ch/chatgpt/package.nix
@@ -124,6 +124,9 @@ stdenv.mkDerivation (finalAttrs: {
       replaceInBundle 1 '"framework"===(0,' '!0||"framework"===(0,'
       replaceInBundle -E 1 '\.rename\(([A-Za-z0-9_$]+),([A-Za-z0-9_$]+)\),\2\}finally\{' \
         '.rename(\1,\2),require("node:child_process").execFileSync("${lib.getExe' coreutils "chmod"}",["-R","u+w",\2]),\2}finally{'
+      # Match codex's dirs::cache_dir() lookup so custom XDG_CACHE_HOME does not fail reserved-marketplace validation.
+      replaceInBundle -E 1 'cacheRoot:([A-Za-z0-9_$]+)\(\)\.join\(([A-Za-z0-9_$]+\(\)\.homedir\(\)),"\.cache","codex-runtimes",([A-Za-z0-9_$.]+),"plugins"\)' \
+        'cacheRoot:\1().join(\1().isAbsolute(process.env.XDG_CACHE_HOME||"")?process.env.XDG_CACHE_HOME:\1().join(\2,".cache"),"codex-runtimes",\3,"plugins")'
 
       for js in app/.vite/build/*.js; do node --check "$js"; done
     ''
diff --git a/pkgs/by-name/ch/chatgpt/source.json b/pkgs/by-name/ch/chatgpt/source.json
index 35d7840ae5ef..7843ff61c086 100644
--- a/pkgs/by-name/ch/chatgpt/source.json
+++ b/pkgs/by-name/ch/chatgpt/source.json
@@ -1,30 +1,36 @@
 {
   "aarch64-darwin": {
-    "version": "26.1120.50957",
+    "version": "26.1123.101703",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/ChatGPT-darwin-arm64-26.1120.50957.zip",
-      "hash": "sha256-LBZnH8qtUpGi9r4TXhKClh1TQmOcPbVVFKGvGogd3m8="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/ChatGPT-darwin-arm64-26.1123.101703.zip",
+      "hash": "sha256-Jy7erha8cCtuJe6wQBU7EM3iZgRkXorxTune0LyP40o="
     }
   },
   "aarch64-linux": {
-    "version": "26.1120.50957",
+    "version": "26.1123.101703",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1120.50957_arm64.deb",
-      "hash": "sha256-0RrbmhPSG8X1FIhZJCB68OhompeDKFUOOkOJWmlgPYk="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1123.101703_arm64.deb",
+      "hash": "sha256-lurbHDs+siZYSccd0bleqkghA7OUD/ihJQ+o6siYY5E="
     },
-    "primaryRuntime": null
+    "primaryRuntime": {
+      "version": "26.1203.11240",
+      "src": {
+        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1203.11240/codex-primary-runtime-linux-arm64-26.1203.11240.tar.xz",
+        "hash": "sha256-Jrt7GiXP7ctevs1GqrHNZ5KWpkqGJsmQyg2TUQEfoCI="
+      }
+    }
   },
   "x86_64-linux": {
-    "version": "26.1120.50957",
+    "version": "26.1123.101703",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1120.50957_amd64.deb",
-      "hash": "sha256-6Ks435bWBw/V1FgqYGSQY3coJDu1Kentrhmz8KbmZNI="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1123.101703_amd64.deb",
+      "hash": "sha256-lun+GgfX2Bj7p/0BZFpf+OxKm8cXy3ICjN9YbZj/pzE="
     },
     "primaryRuntime": {
-      "version": "26.1123.11515",
+      "version": "26.1203.11240",
       "src": {
-        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1123.11515/codex-primary-runtime-linux-x64-26.1123.11515.tar.xz",
-        "hash": "sha256-IOJD95HPCqhzgLp8eseXcQDRE63Bl+32XilEp2XQC4k="
+        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1203.11240/codex-primary-runtime-linux-x64-26.1203.11240.tar.xz",
+        "hash": "sha256-T1wJ8EEREiVsuHK4l40lFiPoCzsrYGJtnbp4yMOZWA8="
       }
     }
   }
