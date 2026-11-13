From: =?utf-8?q?=E9=AA=91=E5=A3=AB=E5=A7=AC?= <2067834160@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rustdesk-flutter: 1.5.0 -> 1.5.4
Date: Fri, 13 Nov 2026 16:02:14 +0000
Message-ID: <587741.patch.dc548afa90b5@nixpkgs.nixlore.dev>
In-Reply-To: <587741@nixpkgs.nixlore.dev>
References: <587741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587741/commits/dc548afa90b569ddd670c3c825e2015018159b29
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustdesk-flutter/git-hashes.json   |  2 +-
 pkgs/by-name/ru/rustdesk-flutter/package.nix       | 10 +++++-----
 pkgs/by-name/ru/rustdesk-flutter/pubspec.lock.json |  4 ++--
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ru/rustdesk-flutter/git-hashes.json b/pkgs/by-name/ru/rustdesk-flutter/git-hashes.json
index 4f4e1f4c7827..e3ea91902b25 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/git-hashes.json
+++ b/pkgs/by-name/ru/rustdesk-flutter/git-hashes.json
@@ -1,6 +1,6 @@
 {
   "dash_chat_2": "sha256-J5Bc6CeCoRGN870aNEVJ2dkQNb+LOIZetfG2Dsfz5Ow=",
-  "desktop_multi_window": "sha256-t+8AqEc8UWgj3i/iwP34yxm3vqg+34/Z0gx94qjqHS8=",
+  "desktop_multi_window": "sha256-d9WpOZC8Z+jI+r67pHgWeQKToB+gHikjKt01kVtr2uM=",
   "dynamic_layouts": "sha256-eFp1YVI6vI2HRgtE5nTqGZIylB226H0O8kuxy9ypuf8=",
   "flutter_custom_cursor": "sha256-gCX3LcTo8NgnvpUcxnD/QoLGnK2XLHxl+VzT4t6mGiw=",
   "flutter_gpu_texture_renderer": "sha256-EZa1FOMbcwdVs/m0vsUvlHv+MifPby4I97ZFe1bqmwQ=",
diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index 0720fc592b3c..23a82b833a3d 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -40,7 +40,7 @@
 let
   flutterRustBridge = rustPlatform.buildRustPackage (finalAttrs: {
     pname = "flutter_rust_bridge_codegen";
-    version = "1.80.1"; # https://github.com/rustdesk/rustdesk/blob/1.5.0/.github/workflows/bridge.yml#L10
+    version = "1.80.1"; # https://github.com/rustdesk/rustdesk/blob/{version}/.github/workflows/bridge.yml#L10
 
     src = fetchFromGitHub {
       owner = "fzyzcjy";
@@ -70,14 +70,14 @@ let
 in
 flutter329.buildFlutterApplication (finalAttrs: {
   pname = "rustdesk";
-  version = "1.5.0";
+  version = "1.5.4";
 
   src = fetchFromGitHub {
     owner = "rustdesk";
     repo = "rustdesk";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-1xa7X+swBIb8Lz3c6m8SeNZAiJWNCUpw+UbdSsMkeSk=";
+    hash = "sha256-S1/U2H8RSXdYafN42/8qF7QUKLyIbLqoYWZ8c0InrN4=";
   };
 
   env.VCPKG_ROOT = "/homeless-shelter"; # idk man, makes the build go since https://github.com/21pages/hwcodec/commit/1873c34e3da070a462540f61c0b782b7ab15dc84
@@ -91,7 +91,7 @@ flutter329.buildFlutterApplication (finalAttrs: {
 
   # Configure the Flutter/Dart build
   sourceRoot = "${finalAttrs.src.name}/flutter";
-  # curl -sL https://raw.githubusercontent.com/rustdesk/rustdesk/1.5.0/flutter/pubspec.lock | yq > pubspec.lock.json
+  # curl -sL https://raw.githubusercontent.com/rustdesk/rustdesk/{version}/flutter/pubspec.lock | yq > pubspec.lock.json
   # Then add flutter_test, fake_async, leak_tracker*, vm_service SDK deps manually
   pubspecLock = lib.importJSON ./pubspec.lock.json;
   gitHashes = lib.importJSON ./git-hashes.json;
@@ -105,7 +105,7 @@ flutter329.buildFlutterApplication (finalAttrs: {
       src
       patches
       ;
-    hash = "sha256-Ym4USlB1NJO0bm0cr2l/yZhoUBfxtd2uTkkjrR7iD3o=";
+    hash = "sha256-HU873gn0Yw3ADQjWyqiK8yemct/GBIA4ii70390CJjI=";
   };
 
   dontCargoBuild = true;
diff --git a/pkgs/by-name/ru/rustdesk-flutter/pubspec.lock.json b/pkgs/by-name/ru/rustdesk-flutter/pubspec.lock.json
index 6f3b71ea79b0..1cd4b22d8f0d 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/pubspec.lock.json
+++ b/pkgs/by-name/ru/rustdesk-flutter/pubspec.lock.json
@@ -421,8 +421,8 @@
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "cddc2e64f8fefce4f80db87b20bcda2dd019bed6",
-        "resolved-ref": "cddc2e64f8fefce4f80db87b20bcda2dd019bed6",
+        "ref": "27d0a46fcff13153b46e0777fe92ff03a5834286",
+        "resolved-ref": "27d0a46fcff13153b46e0777fe92ff03a5834286",
         "url": "https://github.com/rustdesk-org/rustdesk_desktop_multi_window"
       },
       "source": "git",
