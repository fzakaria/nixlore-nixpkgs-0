From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mopidy-youtube: 3.7 -> 4.0.2
Date: Sun, 19 Jul 2026 16:56:26 +0000
Message-ID: <543550.patch.75df4744155f@nixpkgs.nixlore.dev>
In-Reply-To: <543550@nixpkgs.nixlore.dev>
References: <543550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543550/commits/75df4744155f30f5770f98cbf021a15bfb61e9f7
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the PyPI sdist because upstream has not tagged this release. Vendor
the pending cache-serialization fix because its PR commits are not
reachable from the default branch.

Changelog:
https://redirect.github.com/natumbri/mopidy-youtube/blob/develop/CHANGELOG.rst#v402-2024-05-04

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 .../audio/mopidy/fix-youtube-mopidy-4.patch   | 81 +++++++++++++++++++
 pkgs/applications/audio/mopidy/youtube.nix    | 20 +++--
 2 files changed, 94 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/applications/audio/mopidy/fix-youtube-mopidy-4.patch

diff --git a/pkgs/applications/audio/mopidy/fix-youtube-mopidy-4.patch b/pkgs/applications/audio/mopidy/fix-youtube-mopidy-4.patch
new file mode 100644
index 000000000000..14871c3fd5f6
--- /dev/null
+++ b/pkgs/applications/audio/mopidy/fix-youtube-mopidy-4.patch
@@ -0,0 +1,81 @@
+From: Gerhard Schwanzer <geri@sdf.org>
+Subject: [PATCH] Restore Mopidy 4 cache metadata serialization
+Upstream-Status: Submitted [https://github.com/natumbri/mopidy-youtube/pull/265]
+
+diff --git a/mopidy_youtube/youtube.py b/mopidy_youtube/youtube.py
+index 4a988d0..d02d9e6 100644
+--- a/mopidy_youtube/youtube.py
++++ b/mopidy_youtube/youtube.py
+@@ -733,13 +733,16 @@ def my_hook(d):
+                         with open(
+                             os.path.join(cache_location, f"{self.id}.json"), "w"
+                         ) as outfile:
+-                            json.dump(
+-                                convert_video_to_track(
+-                                    self, bitrate=int(info.get("tbr", 0))
+-                                ),
+-                                cls=ModelJSONEncoder,
+-                                fp=outfile,
+-                            )
++                            if ModelJSONEncoder:
++                                # Mopidy < 4.0
++                                json.dump(track, cls=ModelJSONEncoder, fp=outfile)
++                            else:
++                                # Mopidy >= 4.0
++                                outfile.write(
++                                    track.model_dump_json(
++                                        by_alias=True, exclude_none=True
++                                    )
++                                )
+                 else:
+                     with youtube_dl.YoutubeDL(ytdl_options) as ydl:
+                         info = ydl.extract_info(
+diff --git a/tests/test_extension.py b/tests/test_extension.py
+index 4c9ab45..85b900a 100644
+--- a/tests/test_extension.py
++++ b/tests/test_extension.py
+@@ -26,7 +26,7 @@ def test_get_config_schema():
+     assert "api_enabled" in schema
+     assert "channel_id" in schema
+     assert "musicapi_enabled" in schema
+-    assert "musicapi_cookie" in schema
++    assert "musicapi_cookiefile" in schema
+     assert "autoplay_enabled" in schema
+     assert "strict_autoplay" in schema
+     assert "max_autoplay_length" in schema
+diff --git a/tests/test_youtube.py b/tests/test_youtube.py
+index c1ec385..ba27c4a 100644
+--- a/tests/test_youtube.py
++++ b/tests/test_youtube.py
+@@ -1,3 +1,5 @@
++import json
++
+ import pytest
+
+ from mopidy_youtube import youtube
+@@ -84,20 +86,20 @@ def test_audio_url(api, config, headers, youtube_dl_mock_with_video):
+
+ @pytest.mark.parametrize("api", apis)
+ def test_audio_url_with_cache_metadata(
+-    api, config, headers, youtube_dl_mock_with_video, tmp_path
++    api, config, headers, youtube_dl_mock_with_video, tmp_path, monkeypatch
+ ):
+     setup_entry_api(api, config, headers)
+     youtube.Video.proxy = None
+-    youtube.cache_location = str(tmp_path)
++    monkeypatch.setattr(youtube, "cache_location", str(tmp_path))
+     video = youtube.Video.get("e1YqueG2gtQ")
+
+     (tmp_path / f"{video.id}.webm").write_bytes(b"cached audio")
+     (tmp_path / f"{video.id}.webp").write_bytes(b"cached image")
+
+     assert video.audio_url.get()
+-    assert (tmp_path / f"{video.id}.json").exists()
+-
+-    youtube.cache_location = None
++    with (tmp_path / f"{video.id}.json").open() as metadata_file:
++        metadata = json.load(metadata_file)
++    assert metadata["uri"] == f"youtube:video:{video.id}"
+
+
+ @pytest.mark.parametrize("api", apis)
diff --git a/pkgs/applications/audio/mopidy/youtube.nix b/pkgs/applications/audio/mopidy/youtube.nix
index dc9aaaaaae7a..dc6bec68d033 100644
--- a/pkgs/applications/audio/mopidy/youtube.nix
+++ b/pkgs/applications/audio/mopidy/youtube.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitHub,
+  fetchPypi,
   pythonPackages,
   mopidy,
   pkgs,
@@ -9,16 +9,20 @@
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "mopidy-youtube";
-  version = "3.7";
+  version = "4.0.2";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "natumbri";
-    repo = "mopidy-youtube";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-iFt7r8Ljymc+grNJiOClTHkZOeo7AcYpcNc8tLMPROk=";
+  src = fetchPypi {
+    pname = "mopidy_youtube";
+    inherit (finalAttrs) version;
+    hash = "sha256-KgD6cE10efNPyP0XWkpSl386Vgw+ad7Ogqo96ZGJs7w=";
   };
 
+  patches = [
+    # https://github.com/natumbri/mopidy-youtube/pull/265
+    ./fix-youtube-mopidy-4.patch
+  ];
+
   postPatch = ''
     substituteInPlace mopidy_youtube/youtube.py \
       --replace-fail 'youtube_dl_package = "youtube_dl"' 'youtube_dl_package = "yt_dlp"'
@@ -39,6 +43,8 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     pythonPackages.cachetools
     pythonPackages.pykka
     pythonPackages.requests
+    # Provides pkg_resources; remove when upstream replaces it.
+    pythonPackages.setuptools_80
     pythonPackages.ytmusicapi
     pythonPackages.yt-dlp
   ]
