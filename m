From: "tbereknyei" <tbereknyei@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg: 8.1.3 -> 8.1.4
Date: Tue, 08 Dec 2026 13:23:56 +0000
Message-ID: <599243.patch.b5937ea0e5b9@nixpkgs.nixlore.dev>
In-Reply-To: <599243@nixpkgs.nixlore.dev>
References: <599243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599243/commits/b5937ea0e5b96e52ff2487da1a2b2a6b1eb55c05
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 781d5a4ef980a6f0b51fab2bd8c6af6940e499a6)
---
 pkgs/development/libraries/ffmpeg/default.nix | 4 ++--
 pkgs/development/libraries/ffmpeg/generic.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/default.nix b/pkgs/development/libraries/ffmpeg/default.nix
index ad151438d795..d42ae251f8c5 100644
--- a/pkgs/development/libraries/ffmpeg/default.nix
+++ b/pkgs/development/libraries/ffmpeg/default.nix
@@ -31,8 +31,8 @@ let
   };
 
   v8 = {
-    version = "8.1.3";
-    hash = "sha256-i2R/HKonZwmkqWWy2U5eY5zSMx1rPkXNHPljN3qUiKQ=";
+    version = "8.1.4";
+    hash = "sha256-CtgbGurGLqgWtihDY+uH4o1kRoPqTx8LDgGu1SSYzXE=";
   };
 
   v9 = {
diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 78e88d9af700..46f41b85ac59 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -517,8 +517,8 @@ stdenv.mkDerivation (
           hash = "sha256-peIXXU5+5DRQc3Xdpz5V+xIN7Vohs0Dlal6mHiMryXc=";
         })
       ]
-      ++ optionals (lib.versionAtLeast version "8") [
-        # compatibility with openapv 1.1. remove when >8.1.3 and >9.0.2
+      ++ optionals (lib.versionAtLeast version "8" && lib.versionOlder version "8.1.4") [
+        # compatibility with openapv 1.1. Fixed in 8.1.4 and 9.1
         # https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/24663
         (fetchpatch2 {
           name = "openapv-1.1-compat.patch";
