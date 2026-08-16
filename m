From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] flet-client-flutter: limit platforms to linux
Date: Sun, 16 Aug 2026 13:03:40 +0000
Message-ID: <553314.patch.e49249b0c4f5@nixpkgs.nixlore.dev>
In-Reply-To: <553314@nixpkgs.nixlore.dev>
References: <553314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553314/commits/e49249b0c4f54891e7afb22f1ca877ad974bf699
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flet-client-flutter/package.nix               | 4 ++++
 .../dart/package-source-builders/sqflite_darwin/default.nix   | 3 +--
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flet-client-flutter/package.nix b/pkgs/by-name/fl/flet-client-flutter/package.nix
index 7733ee43da04..c7976ca61e86 100644
--- a/pkgs/by-name/fl/flet-client-flutter/package.nix
+++ b/pkgs/by-name/fl/flet-client-flutter/package.nix
@@ -94,5 +94,9 @@ flutter338.buildFlutterApplication rec {
       heyimnova
     ];
     mainProgram = "flet";
+    # The client only builds against the Linux embedder (its own
+    # targetFlutterPlatform defaults to "linux"); without this, evaluators on
+    # other hosts offer a derivation that can never build.
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/development/compilers/dart/package-source-builders/sqflite_darwin/default.nix b/pkgs/development/compilers/dart/package-source-builders/sqflite_darwin/default.nix
index 58b8379dd306..9e111f343b00 100644
--- a/pkgs/development/compilers/dart/package-source-builders/sqflite_darwin/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/sqflite_darwin/default.nix
@@ -28,8 +28,7 @@ else
     # absolute store path, which is fine inside a Nix environment).  The
     # podspec is left untouched (CocoaPods users still get the real sqlite3
     # pod); the library is declared in the nixpkgs-vendored-libraries.txt
-    # sidecar instead, which macos-build.py reads.  Installing a dylib only
-    # makes sense on darwin
+    # sidecar instead, which macos-build.py reads.
     postPatch =
       let
         include_dir = "darwin/sqflite_darwin/Sources/sqflite_darwin/include";
