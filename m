From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] servarr-ffmpeg: fetch patch from code.ffmpeg.org
Date: Wed, 11 Nov 2026 20:28:54 +0000
Message-ID: <586893.patch.1395479e66a8@nixpkgs.nixlore.dev>
In-Reply-To: <586893@nixpkgs.nixlore.dev>
References: <586893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586893/commits/1395479e66a8c1cc49a103a2d183fc481d71dd23
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git.ffmpeg.org/gitweb now serves an Anubis challenge page instead of patches.
Use fetchpatch, as fetchpatch2 hashes change whenever git abbreviates
the index line hashes differently.
---
 pkgs/by-name/se/servarr-ffmpeg/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/servarr-ffmpeg/package.nix b/pkgs/by-name/se/servarr-ffmpeg/package.nix
index bd64094bc982..283c0cc007b4 100644
--- a/pkgs/by-name/se/servarr-ffmpeg/package.nix
+++ b/pkgs/by-name/se/servarr-ffmpeg/package.nix
@@ -1,7 +1,7 @@
 {
   ffmpeg-headless,
   fetchFromGitHub,
-  fetchpatch2,
+  fetchpatch,
   lib,
 }:
 
@@ -78,10 +78,10 @@ in
     pname = "servarr-ffmpeg";
 
     patches = old.patches ++ [
-      (fetchpatch2 {
+      (fetchpatch {
         name = "fix_build_failure_due_to_libjxl_version_to_new";
-        url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/75b1a555a70c178a9166629e43ec2f6250219eb2";
-        hash = "sha256-+2kzfPJf5piim+DqEgDuVEEX5HLwRsxq0dWONJ4ACrU=";
+        url = "https://code.ffmpeg.org/FFmpeg/FFmpeg/commit/75b1a555a70c178a9166629e43ec2f6250219eb2.patch";
+        hash = "sha256-prgag4Q1inVXwKhXRZubyoDhoKtnsaCtXQ4McALTaPU=";
       })
     ];
 
