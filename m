From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg_8: fix vulkan vp9
Date: Fri, 10 Apr 2026 21:14:01 +0000
Message-ID: <508756.patch.68bb68bb7adb@nixpkgs.nixlore.dev>
In-Reply-To: <508756@nixpkgs.nixlore.dev>
References: <508756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508756/commits/68bb68bb7adbe4f1611b2f0cfeb85998cdf27184
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 6310aff338aa..764d4954a5f0 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -509,6 +509,13 @@ stdenv.mkDerivation (
           url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/d1ed5c06e3edc5f2b5f3664c80121fa55b0baa95";
           hash = "sha256-2NVkIhQVS1UQJVYuDdeH+ZvWYKVbtwW9Myu5gx7JnbA=";
         })
+      ]
+      ++ optionals (lib.versionAtLeast version "8.0" && lib.versionOlder version "8.1") [
+        (fetchpatch2 {
+          name = "fix-ffmpeg-8.0-vulkan-vp9.patch";
+          url = "https://code.ffmpeg.org/FFmpeg/FFmpeg/commit/672635932684c0ee7cfbb7f9eef6999b4e72df4b.patch";
+          hash = "sha256-qT+ghGwpW9feV9aMVbc9pIAo4UR8qAX+M1u4EByV/tY=";
+        })
       ];
 
     configurePlatforms = [ ];
