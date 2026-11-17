From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] music-assistant: 2.10.11 -> 2.10.12
Date: Tue, 17 Nov 2026 00:57:31 +0000
Message-ID: <589264.patch.8a992f71ec63@nixpkgs.nixlore.dev>
In-Reply-To: <589264@nixpkgs.nixlore.dev>
References: <589264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589264/commits/8a992f71ec631b0a6f8c93641da5bd979a735a81
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/server/compare/2.10.11...2.10.12

Changelog: https://github.com/music-assistant/server/releases/tag/2.10.12
---
 pkgs/by-name/mu/music-assistant/ffmpeg.patch  | 52 +++++++++++--------
 pkgs/by-name/mu/music-assistant/package.nix   |  4 +-
 pkgs/by-name/mu/music-assistant/providers.nix |  2 +-
 3 files changed, 34 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/ffmpeg.patch b/pkgs/by-name/mu/music-assistant/ffmpeg.patch
index cae694ba468e..80691bcd1967 100644
--- a/pkgs/by-name/mu/music-assistant/ffmpeg.patch
+++ b/pkgs/by-name/mu/music-assistant/ffmpeg.patch
@@ -81,24 +81,26 @@ diff --git a/music_assistant/helpers/tags.py b/music_assistant/helpers/tags.py
 index 87e37be5e..d1a17e742 100644
 --- a/music_assistant/helpers/tags.py
 +++ b/music_assistant/helpers/tags.py
-@@ -697,7 +697,7 @@ def parse_tags(
-     Input_file may be a (local) filename or URL accessible by ffmpeg.
+@@ -702,8 +702,8 @@ async def async_parse_tags(
+     :param file_size: Size of the file, to estimate a missing duration from its bitrate.
+     :param require_duration: Decode the whole file when its duration is not in its header.
      """
-     args = (
+     args = [
 -        "ffprobe",
 +        "@ffprobe@",
          "-hide_banner",
          "-loglevel",
          "error",
-@@ -764,7 +764,7 @@ def get_file_duration(input_file: str) -> float:
-     NOT Async friendly.
-     """
-     args = (
--        "ffmpeg",
-+        "@ffmpeg@",
-         "-hide_banner",
-         "-loglevel",
-         "info",
+@@ -736,8 +736,8 @@ async def async_parse_tags(
+         tags = await asyncio.to_thread(_parse_tags_output, res, input_file, file_size)
+         del res
+         if not tags.duration and require_duration:
+             duration_args = [
+-                "ffmpeg",
++                "@ffmpeg@",
+                 "-hide_banner",
+                 "-loglevel",
+                 "info",
 @@ -1473,7 +1473,7 @@ async def get_embedded_image(input_file: str) -> bytes | None:
  
      # Use FFmpeg for all other cases (URLs, ID3 tags, Vorbis comments, etc.)
@@ -289,12 +291,20 @@ diff --git a/tests/helpers/test_tags.py b/tests/helpers/test_tags.py
 index e21c760ea..ae3eb0493 100644
 --- a/tests/helpers/test_tags.py
 +++ b/tests/helpers/test_tags.py
-@@ -50,7 +50,7 @@ def test_parse_tags_reports_actionable_ffprobe_error(
-     """Test that tag parsing reports a useful FFprobe failure."""
-     process_error = subprocess.CalledProcessError(
-         returncode=1,
--        cmd=("ffprobe",),
-+        cmd=("@ffprobe@",),
-         output=b'{"error":{"code":-1,"string":"Unknown error occurred"}}',
-         stderr=stderr,
-     )
+@@ -130,8 +130,8 @@ async def test_async_parse_tags_decodes_missing_duration(monkeypatch: pytest.MonkeyPatch) -> None:
+     result = await tags.async_parse_tags("https://example.com/audio", require_duration=True)
+ 
+     assert result.duration == 201.25
+     decoder_args = factory.call_args.args[0]
+-    assert decoder_args[0] == "ffmpeg"
++    assert decoder_args[0].endswith("/ffmpeg")
+     assert decoder_args[decoder_args.index("-rw_timeout") + 1] == "10000000"
+     assert decoder_args.index("-rw_timeout") < decoder_args.index("-i")
+     processes[1].communicate.assert_awaited_once_with(timeout=tags.FFMPEG_DURATION_TIMEOUT)
+@@ -154,5 +154,5 @@ async def test_async_parse_tags_reaps_hanging_process(
+     }
+ 
+     async def start_process(*args: str, **kwargs: Any) -> asyncio.subprocess.Process:
+-        hanging = args[0] == command
++        hanging = pathlib.Path(args[0]).name == command
+         code = "import time; time.sleep(60)" if hanging else f"print({json.dumps(raw)!r})"
diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 947567a1c033..5ad3c1caa336 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -82,14 +82,14 @@ assert
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "music-assistant";
-  version = "2.10.11";
+  version = "2.10.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "server";
     tag = finalAttrs.version;
-    hash = "sha256-h94GhFOewOnyDB2kuNDuUQE5zZAhruq2UJVC5zb5zF4=";
+    hash = "sha256-Hk8GFCkmwPZ4oFwSWa28zoHnYsoDrXBAj+2W7OKhuKI=";
   };
 
   patches = [
diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index d6f5733de4f9..1fd21007a0ae 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -1,7 +1,7 @@
 # Do not edit manually, run ./update-providers.py
 
 {
-  version = "2.10.11";
+  version = "2.10.12";
   builtins = [
     "builtin"
     "coverartarchive"
