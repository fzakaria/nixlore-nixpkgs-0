From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] nixos/music-assistant,music-assistant: minor clean ups
Date: Fri, 31 Jul 2026 10:02:36 +0000
Message-ID: <547702.patch.cb222ac20a27@nixpkgs.nixlore.dev>
In-Reply-To: <547702@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702/commits/cb222ac20a27600a6f63eb566ca74048e6cc178c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/music-assistant.nix | 9 ++++-----
 pkgs/by-name/mu/music-assistant/package.nix      | 4 ++--
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
index a9508671bb3e..f3e8c97a7955 100644
--- a/nixos/modules/services/audio/music-assistant.nix
+++ b/nixos/modules/services/audio/music-assistant.nix
@@ -27,9 +27,6 @@ let
   finalPackage = cfg.package.override {
     inherit (cfg) providers;
   };
-
-  # YouTube Music needs deno with JIT to solve yt-dlp challenges
-  useYTMusic = lib.elem "ytmusic" cfg.providers;
 in
 
 {
@@ -154,7 +151,8 @@ in
         ++ lib.optionals (lib.elem "snapcast" cfg.providers) [
           snapcast
         ]
-        ++ lib.optionals useYTMusic [
+        # YouTube Music needs deno with JIT to solve yt-dlp challenges
+        ++ lib.optionals (lib.elem "ytmusic" cfg.providers) [
           deno
           ffmpeg-headless
         ];
@@ -203,7 +201,8 @@ in
           "~@privileged"
           "mbind"
         ]
-        ++ lib.optionals useYTMusic [
+        # YouTube Music needs deno with JIT to solve yt-dlp challenges
+        ++ lib.optionals (lib.elem "ytmusic" cfg.providers) [
           "@pkey"
         ];
         RestrictSUIDSGID = true;
diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index aa02b5147044..64d8aa9557b6 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -93,8 +93,8 @@ pythonPackages.buildPythonApplication (finalAttrs: {
 
   patches = [
     (replaceVars ./ffmpeg.patch {
-      ffmpeg = "${lib.getBin ffmpeg_7-headless}/bin/ffmpeg";
-      ffprobe = "${lib.getBin ffmpeg_7-headless}/bin/ffprobe";
+      ffmpeg = lib.getExe' ffmpeg_7-headless "ffmpeg";
+      ffprobe = lib.getExe' ffmpeg_7-headless "ffprobe";
     })
 
     # Look up librespot from PATH at runtime
