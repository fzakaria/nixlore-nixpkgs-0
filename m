From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] yt-dlp: Add deno javascript runtime by default
Date: Mon, 01 Dec 2025 13:43:48 +0000
Message-ID: <466816.patch.b6ac19a2c40c@nixpkgs.nixlore.dev>
In-Reply-To: <466816@nixpkgs.nixlore.dev>
References: <466816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466816/commits/b6ac19a2c40c69ed3cb8da4aeca1544c2cd88f36
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now required for full YouTube extraction support. The upstream
project recommends deno as JavaScript runtime for its complete sandbox
support.
See https://github.com/yt-dlp/yt-dlp/wiki/EJS for more info.

Also disable the new javascript support in yt-dlp-light.

(cherry picked from commit 5ec4b3fc6d95bff202484f23ae4e34e01a20be5b)
---
 pkgs/by-name/yt/yt-dlp/package.nix | 7 +++++--
 pkgs/top-level/all-packages.nix    | 1 +
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
index ac8a15934ba6..6b3d81a0439d 100644
--- a/pkgs/by-name/yt/yt-dlp/package.nix
+++ b/pkgs/by-name/yt/yt-dlp/package.nix
@@ -4,11 +4,13 @@
   fetchFromGitHub,
   ffmpeg-headless,
   rtmpdump,
+  deno,
   atomicparsley,
   pandoc,
   installShellFiles,
   atomicparsleySupport ? true,
   ffmpegSupport ? true,
+  javascriptSupport ? true,
   rtmpSupport ? true,
   withAlias ? false, # Provides bin/youtube-dl for backcompat
   nix-update-script,
@@ -80,14 +82,15 @@ python3Packages.buildPythonApplication rec {
 
   # Ensure these utilities are available in $PATH:
   # - ffmpeg: post-processing & transcoding support
+  # - deno: required for full YouTube support (since 2025.11.12)
   # - rtmpdump: download files over RTMP
   # - atomicparsley: embedding thumbnails
   makeWrapperArgs =
     let
       packagesToBinPath =
-        [ ]
-        ++ lib.optional atomicparsleySupport atomicparsley
+        lib.optional atomicparsleySupport atomicparsley
         ++ lib.optional ffmpegSupport ffmpeg-headless
+        ++ lib.optional javascriptSupport deno
         ++ lib.optional rtmpSupport rtmpdump;
     in
     lib.optionals (packagesToBinPath != [ ]) [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0465701087b..4bb78987a428 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14698,6 +14698,7 @@ with pkgs;
   yt-dlp-light = yt-dlp.override {
     atomicparsleySupport = false;
     ffmpegSupport = false;
+    javascriptSupport = false;
     rtmpSupport = false;
   };
 
