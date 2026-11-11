From: "Robbert Gurdeep Singh" <Robbert.GurdeepSingh@imec.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextcloud34Packages.apps.memories: add vips to the nix-managed paths
Date: Wed, 11 Nov 2026 13:39:17 +0000
Message-ID: <586723.patch.1f0ffc7cb621@nixpkgs.nixlore.dev>
In-Reply-To: <586723@nixpkgs.nixlore.dev>
References: <586723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586723/commits/1f0ffc7cb6218846da246305b86dead7d51e77b2
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/apps/memories-paths.diff | 7 ++++---
 pkgs/servers/nextcloud/packages/apps/memories.nix        | 5 +++++
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/memories-paths.diff b/pkgs/servers/nextcloud/packages/apps/memories-paths.diff
index 79f97fe72508..12571d8557c2 100644
--- a/pkgs/servers/nextcloud/packages/apps/memories-paths.diff
+++ b/pkgs/servers/nextcloud/packages/apps/memories-paths.diff
@@ -2,7 +2,7 @@ diff --git a/lib/Settings/SystemConfig.php b/lib/Settings/SystemConfig.php
 index 7814f071..bb1309fa 100644
 --- a/lib/Settings/SystemConfig.php
 +++ b/lib/Settings/SystemConfig.php
-@@ -124,6 +125,14 @@ class SystemConfig
+@@ -124,6 +125,15 @@ class SystemConfig
       */
      public static function get(string $key, mixed $default = null): mixed
      {
@@ -12,18 +12,19 @@ index 7814f071..bb1309fa 100644
 +          case "memories.vod.ffmpeg": return "@ffmpeg@";
 +          case "memories.vod.ffprobe": return "@ffprobe@";
 +          case "memories.vod.path": return "@go-vod@";
++          case "memories.vips.path": return "@vips@";
 +        }
 +
          if (!\array_key_exists($key, self::DEFAULTS)) {
              throw new \InvalidArgumentException("Invalid system config key: {$key}");
          }
-@@ -154,6 +161,12 @@ public static function get(string $key, mixed $default = null): mixed
+@@ -154,6 +162,12 @@ public static function get(string $key, mixed $default = null): mixed
       */
      public static function set(string $key, mixed $value): void
      {
 +        // Ignore those paths and always use the nix paths.
 +        // We cannot return a proper error message except a 500 here without changing the code to much.
-+        if (in_array($key, array("memories.exiftool", "memories.exiftool_no_local", "memories.vod.ffmpeg", "memories.vod.ffprobe", "memories.vod.path"))) {
++        if (in_array($key, array("memories.exiftool", "memories.exiftool_no_local", "memories.vod.ffmpeg", "memories.vod.ffprobe", "memories.vod.path", "memories.vips.path"))) {
 +            throw new \InvalidArgumentException("Cannot set nix-managed key: {$key}");
 +        }
 +
diff --git a/pkgs/servers/nextcloud/packages/apps/memories.nix b/pkgs/servers/nextcloud/packages/apps/memories.nix
index 9a265d0dcc46..da4a865d1a44 100644
--- a/pkgs/servers/nextcloud/packages/apps/memories.nix
+++ b/pkgs/servers/nextcloud/packages/apps/memories.nix
@@ -2,6 +2,7 @@
   stdenv,
   buildGo127Module,
   exiftool,
+  vips,
   fetchurl,
   ffmpeg-headless,
   fetchFromGitHub,
@@ -73,6 +74,7 @@ stdenv.mkDerivation rec {
       ffmpeg = lib.getExe ffmpeg-headless;
       ffprobe = lib.getExe' ffmpeg-headless "ffprobe";
       go-vod = lib.getExe go-vod;
+      vips = lib.getExe vips;
     })
   ];
 
@@ -81,8 +83,11 @@ stdenv.mkDerivation rec {
     rm -rf bin-ext/
 
     sed -i 's/EXIFTOOL_VER = .*/EXIFTOOL_VER = @;/' lib/Service/BinExt.php
+    sed -i 's/VIPS_VER = .*/VIPS_VER = @;/' lib/Service/BinExt.php
     substituteInPlace lib/Service/BinExt.php \
       --replace-fail "EXIFTOOL_VER = @" "EXIFTOOL_VER = '${exiftool.version}'"
+    substituteInPlace lib/Service/BinExt.php \
+      --replace-fail "VIPS_VER = @" "VIPS_VER = '${vips.version}'"
   '';
 
   installPhase = ''
