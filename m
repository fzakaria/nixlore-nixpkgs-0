From: "William Huebner" <wilhueb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plezy: 2.20.0 -> 2.21.0
Date: Tue, 22 Sep 2026 16:50:50 +0000
Message-ID: <565923.patch.4c98b79d5074@nixpkgs.nixlore.dev>
In-Reply-To: <565923@nixpkgs.nixlore.dev>
References: <565923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565923/commits/4c98b79d5074abe95eca4244811a3b0ac48ac3c6
X-GitHub-Login: wthueb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/edde746/plezy/releases/tag/2.21.0
---
 pkgs/by-name/pl/plezy/git-hashes.json            |  2 +-
 pkgs/by-name/pl/plezy/package.nix                | 11 +++++++----
 pkgs/by-name/pl/plezy/pubspec.lock.json          | 16 ++++++++--------
 .../package-source-builders/sqlite3/default.nix  |  2 ++
 4 files changed, 18 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/pl/plezy/git-hashes.json b/pkgs/by-name/pl/plezy/git-hashes.json
index ca78d7fb3e95..1b4e922a1a3d 100644
--- a/pkgs/by-name/pl/plezy/git-hashes.json
+++ b/pkgs/by-name/pl/plezy/git-hashes.json
@@ -3,7 +3,7 @@
   "auto_updater_macos": "sha256-787cMkeT2BlfwVcy4y46XkWioNqLKJgQ/CCxQvERa+A=",
   "auto_updater_platform_interface": "sha256-787cMkeT2BlfwVcy4y46XkWioNqLKJgQ/CCxQvERa+A=",
   "auto_updater_windows": "sha256-787cMkeT2BlfwVcy4y46XkWioNqLKJgQ/CCxQvERa+A=",
-  "background_downloader": "sha256-ebNPYQVvMHX0lExBt3V+9k8cVtGFTSNPG457GH/+iVo=",
+  "background_downloader": "sha256-a+sLpjT1oDuvqQL6hD6F4isPsn5X3RTXm0cOUP/HT4k=",
   "connectivity_plus": "sha256-sVUG5/6GF0Eu47BgUCkgbGi8w1ip5o0yQS00NnNjAGs=",
   "os_media_controls": "sha256-cNNTqIVJy9Yo7IrBAbIQFngOCT6ccWnOHVti7B/5jsQ="
 }
diff --git a/pkgs/by-name/pl/plezy/package.nix b/pkgs/by-name/pl/plezy/package.nix
index 6c261b76738a..c35dc211f1f3 100644
--- a/pkgs/by-name/pl/plezy/package.nix
+++ b/pkgs/by-name/pl/plezy/package.nix
@@ -24,13 +24,13 @@
 }:
 let
   pname = "plezy";
-  version = "2.20.0";
+  version = "2.21.0";
 
   src = fetchFromGitHub {
     owner = "edde746";
     repo = "plezy";
     tag = version;
-    hash = "sha256-q0oGOAHco7wWS8P2sUdplZS/Rvlh4a1/MVfRbrETQ/0=";
+    hash = "sha256-X5EoRR65TE+LoaKksu5+F++IUBCPtyJXavprMFO4+iY=";
   };
 
   simdutf = fetchurl {
@@ -66,7 +66,10 @@ let
   linux = flutter347.buildFlutterApplication rec {
     inherit pname version src;
 
-    pubspecLock = lib.importJSON ./pubspec.lock.json;
+    # upstream targets 3.12 until its freezed 4 migration: https://github.com/edde746/plezy/blob/2.21.0/pubspec.yaml#L6-L9
+    pubspecLock = lib.recursiveUpdate (lib.importJSON ./pubspec.lock.json) {
+      sdks.dart = ">=3.12.0 <4.0.0";
+    };
 
     gitHashes = lib.importJSON ./git-hashes.json;
 
@@ -138,7 +141,7 @@ let
 
     src = fetchurl {
       url = "https://github.com/edde746/plezy/releases/download/${version}/plezy-macos.dmg";
-      hash = "sha256-cQ5lGdhnWnfVUI6fqx8pk5zgdaQrZbZxD5mSwVpTbmM=";
+      hash = "sha256-jM4qKLT1szelq6yggbOLwyn8s3iN/gkpKIb1gsCionI=";
     };
 
     nativeBuildInputs = [
diff --git a/pkgs/by-name/pl/plezy/pubspec.lock.json b/pkgs/by-name/pl/plezy/pubspec.lock.json
index 9f859c3f2f24..28af9abca46f 100644
--- a/pkgs/by-name/pl/plezy/pubspec.lock.json
+++ b/pkgs/by-name/pl/plezy/pubspec.lock.json
@@ -128,12 +128,12 @@
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "c52103f4a2d683c22ce3b8b8661da610644bfef1",
-        "resolved-ref": "c52103f4a2d683c22ce3b8b8661da610644bfef1",
+        "ref": "1bcc9978e9b5e503dd08176cc423cfabee703761",
+        "resolved-ref": "1bcc9978e9b5e503dd08176cc423cfabee703761",
         "url": "https://github.com/edde746/background_downloader"
       },
       "source": "git",
-      "version": "9.5.6"
+      "version": "9.6.2"
     },
     "boolean_selector": {
       "dependency": "transitive",
@@ -1264,21 +1264,21 @@
       "dependency": "transitive",
       "description": {
         "name": "sentry",
-        "sha256": "a84bf3a83b3ce1c89fce28b9f97659e3826df14a73a256952465aac2c5efdf5a",
+        "sha256": "bf80a571e370aad3f68b5c26d43f31cc230a084c250fb3138a83da6032ba0c01",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.25.0"
+      "version": "9.30.0"
     },
     "sentry_flutter": {
       "dependency": "direct main",
       "description": {
         "name": "sentry_flutter",
-        "sha256": "c85575266d91f57364e9b4cb522835156ec3c5581c78339dc7fae491cd0c6f76",
+        "sha256": "da36fbb1581c0f66a0c8fc76f8aadb62d9ea567ba950c97eb326e959482c342a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.25.0"
+      "version": "9.30.0"
     },
     "serial_csv": {
       "dependency": "transitive",
@@ -1845,7 +1845,7 @@
     }
   },
   "sdks": {
-    "dart": ">=3.12.0 <4.0.0",
+    "dart": ">=3.13.0 <4.0.0",
     "flutter": ">=3.47.0"
   }
 }
diff --git a/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix b/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
index be5b8b7252db..dc4860e72d6d 100644
--- a/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
@@ -10,6 +10,7 @@ let
   sqlcipher =
     let
       system-alias = {
+        aarch64-linux = "arm64.linux";
         x86_64-linux = "x64.linux";
       };
     in
@@ -23,6 +24,7 @@ let
         }.so";
         sha256 =
           {
+            _3_5_0-aarch64-linux = "sha256-m2Op1KowdxErQ9nFa1+0TIshwjBSdXdrnlsyO4mULos=";
             _3_5_0-x86_64-linux = "sha256-GH+3MhYXTwWD7WmEHzc8wecYcaOcCXsy93UWiEjh6Eo=";
           }
           .${"_" + (lib.replaceStrings [ "." ] [ "_" ] version) + "-" + stdenv.hostPlatform.system}
