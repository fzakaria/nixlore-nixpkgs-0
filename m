From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] music-assistant: 2.9.8 -> 2.9.9
Date: Fri, 17 Jul 2026 20:31:36 +0000
Message-ID: <543046.patch.0d161896ee31@nixpkgs.nixlore.dev>
In-Reply-To: <543046@nixpkgs.nixlore.dev>
References: <543046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543046/commits/0d161896ee31515709e849b0f1509398de9a70e2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/server/compare/2.9.8...2.9.9

Changelog: https://github.com/music-assistant/server/releases/tag/2.9.9
---
 pkgs/by-name/mu/music-assistant/package.nix   | 10 ++++++----
 pkgs/by-name/mu/music-assistant/providers.nix |  2 +-
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 508c6154dcee..c9bf314d2e64 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -16,10 +16,10 @@ let
       music-assistant-frontend = prev.callPackage ./frontend.nix { };
 
       music-assistant-models = final.music-assistant-models.overridePythonAttrs (oldAttrs: {
-        version = "1.1.129";
+        version = "1.1.129.post1";
 
         src = oldAttrs.src.override {
-          hash = "sha256-6gVHlFTt/bsj4nUGPS6HDUQ7zczpfos75U6l4Yk9W6k=";
+          hash = "sha256-86BmUmduNcSbEHxK+/he78b5fAM/XBhnNEc28Uv74GI=";
         };
       });
     }
@@ -40,7 +40,7 @@ assert
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "music-assistant";
-  version = "2.9.8";
+  version = "2.9.9";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -48,7 +48,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     owner = "music-assistant";
     repo = "server";
     tag = finalAttrs.version;
-    hash = "sha256-Zk9jgcGwksMQo45qzzlE2Dqw1IQr0rsBkzMnFHTdl1U=";
+    hash = "sha256-ooe+QW+7S5LCgpin5/2g4L8+UDtr4TGZRpeR5F/tqZo=";
   };
 
   patches = [
@@ -203,6 +203,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       "snapcast"
       "sonic_analysis"
       "sonic_similarity"
+      "sonos_s1"
       "tidal"
       "wiim"
       "ytmusic"
@@ -227,6 +228,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "tests/providers/kion_music"
     "tests/providers/nicovideo"
     "tests/providers/qqmusic"
+    "tests/providers/siriusxm"
     "tests/providers/yandex_music"
     "tests/providers/yandex_ynison"
     "tests/providers/zvuk_music"
diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index da5c0fc054f9..9ac2b0a5ec6f 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -1,7 +1,7 @@
 # Do not edit manually, run ./update-providers.py
 
 {
-  version = "2.9.8";
+  version = "2.9.9";
   builtins = [
     "builtin"
     "coverartarchive"
