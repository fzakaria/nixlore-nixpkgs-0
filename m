From: =?utf-8?q?=E9=AA=91=E5=A3=AB=E5=A7=AC?= <2067834160@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustdesk-flutter: 1.4.9 -> 1.5.0
Date: Sat, 17 Oct 2026 06:50:05 +0000
Message-ID: <575150.patch.67b9f27f4e19@nixpkgs.nixlore.dev>
In-Reply-To: <575150@nixpkgs.nixlore.dev>
References: <575150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575150/commits/67b9f27f4e1968f7d1335d1f2b6f5708a51f3048
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ru/rustdesk-flutter/git-hashes.json       |  7 ++--
 pkgs/by-name/ru/rustdesk-flutter/package.nix  | 11 +++---
 .../ru/rustdesk-flutter/pubspec.lock.json     | 37 +++++++------------
 3 files changed, 24 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/ru/rustdesk-flutter/git-hashes.json b/pkgs/by-name/ru/rustdesk-flutter/git-hashes.json
index 4fcdba63036a..4f4e1f4c7827 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/git-hashes.json
+++ b/pkgs/by-name/ru/rustdesk-flutter/git-hashes.json
@@ -1,10 +1,11 @@
 {
   "dash_chat_2": "sha256-J5Bc6CeCoRGN870aNEVJ2dkQNb+LOIZetfG2Dsfz5Ow=",
-  "desktop_multi_window": "sha256-NOe0jMcH02c0TDTtv62OMTR/qDPnRQrRe73vXDuEq8Q=",
+  "desktop_multi_window": "sha256-t+8AqEc8UWgj3i/iwP34yxm3vqg+34/Z0gx94qjqHS8=",
   "dynamic_layouts": "sha256-eFp1YVI6vI2HRgtE5nTqGZIylB226H0O8kuxy9ypuf8=",
+  "flutter_custom_cursor": "sha256-gCX3LcTo8NgnvpUcxnD/QoLGnK2XLHxl+VzT4t6mGiw=",
   "flutter_gpu_texture_renderer": "sha256-EZa1FOMbcwdVs/m0vsUvlHv+MifPby4I97ZFe1bqmwQ=",
   "texture_rgba_renderer": "sha256-V/bmT/5x+Bt7kdjLTkgkoXdBcFVXxPyp9kIUhf+Rnt4=",
   "uni_links": "sha256-O2BgNwu5HFRQyaNkskWHORx8pZhdwEjtljvw1+zFzfo=",
-  "window_manager": "sha256-40mwj4D8W2xW8C7RshTjOhelOiLPM7uU9rsF4NvQn8c=",
-  "window_size": "sha256-XelNtp7tpZ91QCEcvewVphNUtgQX7xrp5QP0oFo6DgM="
+  "window_manager": "sha256-IxxijadcRC+uElywhf1sDjqiqWkvWBInhG/8RrkH5m8=",
+  "window_size": "sha256-RzusJYTgVBEjusiGlCskGjURM/A0UrQB50l4ir9ZDY8="
 }
diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index aee9238f57ae..4b72996302c1 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -36,7 +36,7 @@
 let
   flutterRustBridge = rustPlatform.buildRustPackage rec {
     pname = "flutter_rust_bridge_codegen";
-    version = "1.80.1"; # https://github.com/rustdesk/rustdesk/blob/1.4.4/.github/workflows/bridge.yml#L10
+    version = "1.80.1"; # https://github.com/rustdesk/rustdesk/blob/1.5.0/.github/workflows/bridge.yml#L10
 
     src = fetchFromGitHub {
       owner = "fzyzcjy";
@@ -66,14 +66,14 @@ let
 in
 flutter329.buildFlutterApplication rec {
   pname = "rustdesk";
-  version = "1.4.9";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "rustdesk";
     repo = "rustdesk";
     tag = version;
     fetchSubmodules = true;
-    hash = "sha256-AnwdIO4TveC48uMioBCvH60xun24ckK420ONSEB9lQI=";
+    hash = "sha256-1xa7X+swBIb8Lz3c6m8SeNZAiJWNCUpw+UbdSsMkeSk=";
   };
 
   strictDeps = true;
@@ -82,7 +82,7 @@ flutter329.buildFlutterApplication rec {
 
   # Configure the Flutter/Dart build
   sourceRoot = "${src.name}/flutter";
-  # curl -sL https://raw.githubusercontent.com/rustdesk/rustdesk/1.4.9/flutter/pubspec.lock | yq > pubspec.lock.json
+  # curl -sL https://raw.githubusercontent.com/rustdesk/rustdesk/1.5.0/flutter/pubspec.lock | yq > pubspec.lock.json
   # Then add flutter_test, fake_async, leak_tracker*, vm_service SDK deps manually
   pubspecLock = lib.importJSON ./pubspec.lock.json;
   gitHashes = lib.importJSON ./git-hashes.json;
@@ -96,7 +96,7 @@ flutter329.buildFlutterApplication rec {
       src
       patches
       ;
-    hash = "sha256-HPvvsTcjSErGfdNwsHgWhs930Fe0hmK1g5J/ngtlkKM=";
+    hash = "sha256-Ym4USlB1NJO0bm0cr2l/yZhoUBfxtd2uTkkjrR7iD3o=";
   };
 
   dontCargoBuild = true;
@@ -252,6 +252,7 @@ flutter329.buildFlutterApplication rec {
     maintainers = with lib.maintainers; [
       das_j
       helsinki-Jo
+      knightfemale
     ];
     mainProgram = "rustdesk";
     platforms = lib.platforms.linux; # should work on darwin as well but I have no machine to test with
diff --git a/pkgs/by-name/ru/rustdesk-flutter/pubspec.lock.json b/pkgs/by-name/ru/rustdesk-flutter/pubspec.lock.json
index d2c4ad5811b9..6f3b71ea79b0 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/pubspec.lock.json
+++ b/pkgs/by-name/ru/rustdesk-flutter/pubspec.lock.json
@@ -380,7 +380,7 @@
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "HEAD",
+        "ref": "bd6b5b41254e57c5bcece202ebfb234de63e6487",
         "resolved-ref": "bd6b5b41254e57c5bcece202ebfb234de63e6487",
         "url": "https://github.com/rustdesk-org/Dash-Chat-2"
       },
@@ -421,8 +421,8 @@
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "HEAD",
-        "resolved-ref": "b47e8385e5a75d38319ad706a64b0ead3108b093",
+        "ref": "cddc2e64f8fefce4f80db87b20bcda2dd019bed6",
+        "resolved-ref": "cddc2e64f8fefce4f80db87b20bcda2dd019bed6",
         "url": "https://github.com/rustdesk-org/rustdesk_desktop_multi_window"
       },
       "source": "git",
@@ -509,16 +509,6 @@
       "source": "hosted",
       "version": "12.0.1"
     },
-    "external_path": {
-      "dependency": "direct main",
-      "description": {
-        "name": "external_path",
-        "sha256": "2095c626fbbefe70d5a4afc9b1137172a68ee2c276e51c3c1283394485bea8f4",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.0.3"
-    },
     "fake_async": {
       "dependency": "transitive",
       "description": {
@@ -668,12 +658,13 @@
     "flutter_custom_cursor": {
       "dependency": "direct main",
       "description": {
-        "name": "flutter_custom_cursor",
-        "sha256": "3850a32ac6de351ccc5e4286b6d94ff70c10abecd44479ea6c5aaea17264285d",
-        "url": "https://pub.dev"
+        "path": ".",
+        "ref": "db63b785c38153603e9fb84b50d3ec46f0d7e05e",
+        "resolved-ref": "db63b785c38153603e9fb84b50d3ec46f0d7e05e",
+        "url": "https://github.com/rustdesk-org/flutter_custom_cursor"
       },
-      "source": "hosted",
-      "version": "0.0.4"
+      "source": "git",
+      "version": "0.0.3"
     },
     "flutter_gpu_texture_renderer": {
       "dependency": "direct main",
@@ -2046,8 +2037,8 @@
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "HEAD",
-        "resolved-ref": "85789bfe6e4cfaf4ecc00c52857467fdb7f26879",
+        "ref": "cf4aef0512092fad9344a27ffe1c47ad83269dfc",
+        "resolved-ref": "cf4aef0512092fad9344a27ffe1c47ad83269dfc",
         "url": "https://github.com/rustdesk-org/window_manager"
       },
       "source": "git",
@@ -2057,9 +2048,9 @@
       "dependency": "direct main",
       "description": {
         "path": "plugins/window_size",
-        "ref": "eb3964990cf19629c89ff8cb4a37640c7b3d5601",
-        "resolved-ref": "eb3964990cf19629c89ff8cb4a37640c7b3d5601",
-        "url": "https://github.com/google/flutter-desktop-embedding.git"
+        "ref": "51e67ce047c72b26810b99e8473ddb44612fe356",
+        "resolved-ref": "51e67ce047c72b26810b99e8473ddb44612fe356",
+        "url": "https://github.com/21pages/flutter-desktop-embedding.git"
       },
       "source": "git",
       "version": "0.1.0"
