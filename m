From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] music-assistant: 2.7.9 -> 2.7.11
Date: Sun, 08 Mar 2026 19:01:26 +0000
Message-ID: <497992.patch.4a168cd694fa@nixpkgs.nixlore.dev>
In-Reply-To: <497992@nixpkgs.nixlore.dev>
References: <497992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497992/commits/4a168cd694fa978e9e1589da25a1d7fea0cdd15e
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/music-assistant/server/releases/tag/2.7.10

https://github.com/music-assistant/server/releases/tag/2.7.11

diff: https://github.com/music-assistant/server/compare/2.7.9...2.7.11
---
 pkgs/by-name/mu/music-assistant/package.nix   | 6 +++---
 pkgs/by-name/mu/music-assistant/providers.nix | 8 +++++---
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 1d486ac6cfc2..da451012f6aa 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -47,14 +47,14 @@ assert
 
 python.pkgs.buildPythonApplication rec {
   pname = "music-assistant";
-  version = "2.7.9";
+  version = "2.7.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "server";
     tag = version;
-    hash = "sha256-c6WTalpjaZcUvppyYaTP03ErX5b+k7fUbphj58FVBS8=";
+    hash = "sha256-HLd7PAYdBzpzdfCRPc4elPq3KfzusIXYXTV8fRmo1lU=";
   };
 
   patches = [
@@ -107,6 +107,7 @@ python.pkgs.buildPythonApplication rec {
     "cryptography"
     "getmac"
     "mashumaro"
+    "numpy"
     "orjson"
     "pillow"
     "podcastparser"
@@ -130,7 +131,6 @@ python.pkgs.buildPythonApplication rec {
     aiortc
     aiorun
     aiosqlite
-    aiovban
     awesomeversion
     brotli
     certifi
diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index 21995efc72b2..caac5bb1170b 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -1,7 +1,7 @@
 # Do not edit manually, run ./update-providers.py
 
 {
-  version = "2.7.9";
+  version = "2.7.11";
   providers = {
     airplay =
       ps: with ps; [
@@ -183,8 +183,10 @@
     ];
     universal_group = ps: [
     ];
-    vban_receiver = ps: [
-    ];
+    vban_receiver =
+      ps: with ps; [
+        aiovban
+      ];
     ytmusic =
       ps: with ps; [
         bgutil-ytdlp-pot-provider
