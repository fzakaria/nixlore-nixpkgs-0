From: "tbereknyei" <tbereknyei@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg: 8.1.3 -> 8.1.4
Date: Mon, 07 Dec 2026 13:32:24 +0000
Message-ID: <598767.patch.781d5a4ef980@nixpkgs.nixlore.dev>
In-Reply-To: <598767@nixpkgs.nixlore.dev>
References: <598767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598767/commits/781d5a4ef980a6f0b51fab2bd8c6af6940e499a6
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/default.nix | 4 ++--
 pkgs/development/libraries/ffmpeg/generic.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/default.nix b/pkgs/development/libraries/ffmpeg/default.nix
index 3177c68787dc..11da5275a033 100644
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
index 5166ce6ea3ed..c8622797c6e3 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -528,8 +528,8 @@ stdenv.mkDerivation (
           hash = "sha256-TxBJ8tZUILIbfcpt8PnRYj5uVFO3ZYafOx7PiV3fiuU=";
         })
       ]
-      ++ optionals (lib.versionAtLeast version "8" && lib.versionOlder version "9.1") [
-        # compatibility with openapv 1.1. remove when >8.1.3 and >9.0.2
+      ++ optionals (lib.versionAtLeast version "8" && lib.versionOlder version "8.1.4") [
+        # compatibility with openapv 1.1. Fixed in 8.1.4 and 9.1
         # https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/24663
         (fetchpatch2 {
           name = "openapv-1.1-compat.patch";
