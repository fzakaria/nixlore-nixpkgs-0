From: "tbereknyei" <tbereknyei@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg: 8.1.3 -> 8.1.4
Date: Tue, 08 Dec 2026 13:24:42 +0000
Message-ID: <599245.patch.c93eb5af8e83@nixpkgs.nixlore.dev>
In-Reply-To: <599245@nixpkgs.nixlore.dev>
References: <599245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599245/commits/c93eb5af8e83971bb279dda59d9cf05e57dcda73
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 781d5a4ef980a6f0b51fab2bd8c6af6940e499a6)
---
 pkgs/development/libraries/ffmpeg/default.nix | 4 ++--
 pkgs/development/libraries/ffmpeg/generic.nix | 9 +++++++++
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/default.nix b/pkgs/development/libraries/ffmpeg/default.nix
index f025cc24d8dc..5da5b3f2a5df 100644
--- a/pkgs/development/libraries/ffmpeg/default.nix
+++ b/pkgs/development/libraries/ffmpeg/default.nix
@@ -30,8 +30,8 @@ let
     hash = "sha256-DjmW5LeI9OJmPeIh61znAns4+kolxwKguEvKawgxy8I=";
   };
   v8 = {
-    version = "8.1.3";
-    hash = "sha256-i2R/HKonZwmkqWWy2U5eY5zSMx1rPkXNHPljN3qUiKQ=";
+    version = "8.1.4";
+    hash = "sha256-CtgbGurGLqgWtihDY+uH4o1kRoPqTx8LDgGu1SSYzXE=";
   };
 in
 
diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 91eff80b0b17..8c08929025f2 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -503,6 +503,15 @@ stdenv.mkDerivation (
           url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/d1ed5c06e3edc5f2b5f3664c80121fa55b0baa95";
           hash = "sha256-2NVkIhQVS1UQJVYuDdeH+ZvWYKVbtwW9Myu5gx7JnbA=";
         })
+      ]
+      ++ optionals (lib.versionAtLeast version "8" && lib.versionOlder version "8.1.4") [
+        # compatibility with openapv 1.1. Fixed in 8.1.4 and 9.1
+        # https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/24663
+        (fetchpatch2 {
+          name = "openapv-1.1-compat.patch";
+          url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/c54710db21c1827dbc3e47658a562525af0fe528";
+          hash = "sha256-ENpPDEHtl3kj/UF52hfV+LwvO7CUaK8UvTy+OAYlWFw=";
+        })
       ];
 
     configurePlatforms = [ ];
