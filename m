From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] frigate: 0.18.3 -> 0.18.3
Date: Thu, 19 Nov 2026 16:59:22 +0000
Message-ID: <590523.patch.82b93322230c@nixpkgs.nixlore.dev>
In-Reply-To: <590523@nixpkgs.nixlore.dev>
References: <590523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590523/commits/82b93322230ccbffd808ba813ab818777297a17e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/blakeblackshear/frigate/releases/tag/v0.18.3
---
 nixos/modules/services/video/frigate.nix | 25 ++++++++-------
 pkgs/by-name/fr/frigate/ffmpeg.patch     | 40 +++++++++++++-----------
 pkgs/by-name/fr/frigate/package.nix      |  6 ++--
 pkgs/by-name/fr/frigate/web.nix          |  2 +-
 4 files changed, 40 insertions(+), 33 deletions(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 9f30265e8322..d28f3bc1d5f9 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -285,7 +285,6 @@ in
       additionalModules = with pkgs.nginxModules; [
         develkit
         rtmp
-        secure-token
         set-misc
         vod
       ];
@@ -322,6 +321,8 @@ in
             recommendedProxySettings = true;
             extraConfig = ''
               internal;
+              # $go2rtc_stream_proxy is only set by the go2rtc stream locations
+              uninitialized_variable_warn off;
 
               # Strip all request headers
               proxy_pass_request_headers off;
@@ -374,22 +375,25 @@ in
               # Smaller segments, faster generation, better browser compatibility
               vod_hls_container_format fmp4;
 
-              secure_token $args;
-              secure_token_types application/vnd.apple.mpegurl;
+              # fMP4 playlists use EXT-X-MAP, which requires HLS protocol
+              # version 6 (RFC 8216 section 7); the module default is 4
+              vod_hls_version 6;
+
+              # Pass the playlist's query args (e.g. Home Assistant's authSig) on
+              # to every URL in it. These match the only URL endings vod writes
+              # with fmp4 and no subtitles.
+              sub_filter_types application/vnd.apple.mpegurl;
+              sub_filter_once off;
+              sub_filter '.m3u8' '.m3u8$is_args$args';
+              sub_filter '.m4s' '.m4s$is_args$args';
+              sub_filter '.mp4"' '.mp4$is_args$args"';
 
               add_header Cache-Control "no-store";
               expires off;
 
               keepalive_disable safari;
-
-              # vod module returns 502 for non-existent media
-              # https://github.com/kaltura/nginx-vod-module/issues/468
-              error_page 502 =404 /vod-not-found;
             '';
           };
-          "/vod-not-found" = {
-            return = 404;
-          };
           "/stream/" = {
             alias = "/var/cache/frigate/stream/";
             extraConfig = nginxAuthRequest + ''
@@ -647,7 +651,6 @@ in
           listen 127.0.0.1:5000;
 
           # vod settings
-          vod_hls_version 6;
           vod_base_url "";
           vod_segments_base_url "";
           vod_mode mapped;
diff --git a/pkgs/by-name/fr/frigate/ffmpeg.patch b/pkgs/by-name/fr/frigate/ffmpeg.patch
index fac28675ed3d..f779822f6865 100644
--- a/pkgs/by-name/fr/frigate/ffmpeg.patch
+++ b/pkgs/by-name/fr/frigate/ffmpeg.patch
@@ -1,5 +1,5 @@
 diff --git a/frigate/api/classification.py b/frigate/api/classification.py
-index 6caa745..8b7483a 100644
+index 6caa74525..8b7483ada 100644
 --- a/frigate/api/classification.py
 +++ b/frigate/api/classification.py
 @@ -1269,7 +1269,7 @@ async def generate_state_examples(request: Request, body: GenerateStateExamplesB
@@ -12,10 +12,10 @@ index 6caa745..8b7483a 100644
      return JSONResponse(
          content={"success": True, "message": "Example generation completed"},
 diff --git a/frigate/api/media.py b/frigate/api/media.py
-index d6e2a7f..4fdc8da 100644
+index cd287f166..cd1e1d414 100644
 --- a/frigate/api/media.py
 +++ b/frigate/api/media.py
-@@ -564,6 +564,7 @@ async def recording_clip(
+@@ -576,6 +576,7 @@ async def recording_clip(
      description="Returns an HLS playlist for the specified timestamp-range on the specified camera. Append /master.m3u8 or /index.m3u8 for HLS playback.",
  )
  async def vod_ts(
@@ -23,7 +23,7 @@ index d6e2a7f..4fdc8da 100644
      camera_name: str,
      start_ts: float,
      end_ts: float,
-@@ -631,7 +632,7 @@ async def vod_ts(
+@@ -643,7 +644,7 @@ async def vod_ts(
          # segment. Snap clipFrom back to the preceding keyframe so the
          # segment always starts with a decodable frame.
          if "clipFrom" in clip:
@@ -32,7 +32,7 @@ index d6e2a7f..4fdc8da 100644
              if keyframe_ms is not None:
                  gained = clip["clipFrom"] - keyframe_ms
                  clip["clipFrom"] = keyframe_ms
-@@ -705,10 +706,10 @@ async def vod_ts(
+@@ -717,10 +718,10 @@ async def vod_ts(
      dependencies=[Depends(require_camera_access)],
      description="Returns an HLS playlist for the specified date-time on the specified camera. Append /master.m3u8 or /index.m3u8 for HLS playback.",
  )
@@ -45,7 +45,7 @@ index d6e2a7f..4fdc8da 100644
      )
  
  
-@@ -718,7 +719,7 @@ async def vod_hour_no_timezone(year_month: str, day: int, hour: int, camera_name
+@@ -730,7 +731,7 @@ async def vod_hour_no_timezone(year_month: str, day: int, hour: int, camera_name
      description="Returns an HLS playlist for the specified date-time (with timezone) on the specified camera. Append /master.m3u8 or /index.m3u8 for HLS playback.",
  )
  async def vod_hour(
@@ -54,7 +54,7 @@ index d6e2a7f..4fdc8da 100644
  ):
      parts = year_month.split("-")
      start_date = (
-@@ -729,7 +730,7 @@ async def vod_hour(
+@@ -741,7 +742,7 @@ async def vod_hour(
      start_ts = start_date.timestamp()
      end_ts = end_date.timestamp()
  
@@ -63,7 +63,7 @@ index d6e2a7f..4fdc8da 100644
  
  
  @router.get(
-@@ -761,7 +762,7 @@ async def vod_event(
+@@ -773,7 +774,7 @@ async def vod_event(
          if event.end_time is None
          else (event.end_time + padding)
      )
@@ -72,7 +72,7 @@ index d6e2a7f..4fdc8da 100644
  
      # If the recordings are not found and the event started more than 5 minutes ago, set has_clip to false
      if (
-@@ -781,11 +782,12 @@ async def vod_event(
+@@ -793,11 +794,12 @@ async def vod_event(
      description="Returns an HLS playlist for a timestamp range with HLS discontinuity enabled. Append /master.m3u8 or /index.m3u8 for HLS playback.",
  )
  async def vod_clip(
@@ -87,7 +87,7 @@ index d6e2a7f..4fdc8da 100644
  
  @router.get(
 diff --git a/frigate/record/export.py b/frigate/record/export.py
-index 00addda..795043a 100644
+index 00addda12..795043af9 100644
 --- a/frigate/record/export.py
 +++ b/frigate/record/export.py
 @@ -623,7 +623,7 @@ class RecordingExporter(threading.Thread):
@@ -100,7 +100,7 @@ index 00addda..795043a 100644
                  "-loglevel",
                  "warning",
 diff --git a/frigate/util/classification.py b/frigate/util/classification.py
-index a9345bb..0bdff6a 100644
+index a9345bbc5..0bdff6aa2 100644
 --- a/frigate/util/classification.py
 +++ b/frigate/util/classification.py
 @@ -353,7 +353,7 @@ def kickoff_model_training(
@@ -151,10 +151,10 @@ index a9345bb..0bdff6a 100644
                  relative_time,
                  codec="mjpeg",
 diff --git a/frigate/util/config.py b/frigate/util/config.py
-index 3c7f0ca..86d4d03 100644
+index 4a48c2b6f..a959758ff 100644
 --- a/frigate/util/config.py
 +++ b/frigate/util/config.py
-@@ -10,9 +10,7 @@ from ruamel.yaml import YAML
+@@ -11,9 +11,7 @@ from ruamel.yaml import YAML
  
  from frigate.const import (
      CONFIG_DIR,
@@ -164,12 +164,14 @@ index 3c7f0ca..86d4d03 100644
      REDACTED_CREDENTIAL_SENTINEL,
  )
  from frigate.util.builtin import deep_merge
-@@ -32,16 +30,7 @@ def resolve_ffmpeg_path(path: str, binary: str = "ffmpeg") -> str:
-     bundled version so existing configs keep working across an upgrade or a
-     revert. Custom install paths (anything absolute) are used as-is.
+@@ -43,18 +41,7 @@ def resolve_ffmpeg_path(path: str, binary: str = "ffmpeg") -> str:
+     revert. Custom install paths (anything absolute) are used as-is, unless
+     they fail `is_valid_ffmpeg_path`, which also falls back to the default.
      """
--    if path == "default" or (
--        not path.startswith("/") and path not in INCLUDED_FFMPEG_VERSIONS
+-    if (
+-        path == "default"
+-        or not is_valid_ffmpeg_path(path)
+-        or (not path.startswith("/") and path not in INCLUDED_FFMPEG_VERSIONS)
 -    ):
 -        version = DEFAULT_FFMPEG_VERSION
 -    elif path in INCLUDED_FFMPEG_VERSIONS:
@@ -183,7 +185,7 @@ index 3c7f0ca..86d4d03 100644
  
  def redact_credential(obj: dict[str, Any], key: str) -> None:
 diff --git a/frigate/util/media.py b/frigate/util/media.py
-index e4e84e9..1bf6780 100644
+index e4e84e914..1bf6780e0 100644
 --- a/frigate/util/media.py
 +++ b/frigate/util/media.py
 @@ -13,7 +13,6 @@ from peewee import DatabaseError, chunked
diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index 18611bf2795c..72b2c778776d 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -73,7 +73,7 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "frigate";
-  version = "0.18.2";
+  version = "0.18.3";
   pyproject = false;
 
   src = fetchFromGitHub {
@@ -81,7 +81,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "blakeblackshear";
     repo = "frigate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uu+TCH5QW6OZhPyA/QiORnqIsVxT+h3FDocv1K/cDNk=";
+    hash = "sha256-HhxfY3tg15lK2AEisqLJzJtENa2ijKMBuqgArRzZ7f8=";
   };
 
   patches = [
@@ -265,6 +265,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_restricted_role_can_access_allowed_camera"
     "test_stream_alias_allowed_for_owning_camera"
     "test_unconfigured_role_can_access_any_stream"
+    # Side-effect of patching ffmpeg lookup
+    "test_resolve_falls_back_for_unsafe_path"
   ];
 
   passthru = {
diff --git a/pkgs/by-name/fr/frigate/web.nix b/pkgs/by-name/fr/frigate/web.nix
index 7ea2aecce45d..fab82e252fb0 100644
--- a/pkgs/by-name/fr/frigate/web.nix
+++ b/pkgs/by-name/fr/frigate/web.nix
@@ -31,7 +31,7 @@ buildNpmPackage {
       --replace-fail "/tmp/cache" "/var/cache/frigate"
   '';
 
-  npmDepsHash = "sha256-k21UBr4agbJDZD0PYVjylRcyuRCFeBE2YBqZzE8v+jU=";
+  npmDepsHash = "sha256-pTR1Jq9VJumSjb/q7TQoDGimBeoPjhPxCSWUcR4216Y=";
 
   installPhase = ''
     cp -rv dist/ $out
