From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mopidy: address extension packaging review
Date: Sun, 19 Jul 2026 16:56:29 +0000
Message-ID: <543550.patch.5470003c382b@nixpkgs.nixlore.dev>
In-Reply-To: <543550@nixpkgs.nixlore.dev>
References: <543550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543550/commits/5470003c382ba8944bbe1e9da56a9e965f7db605
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://redirect.github.com/natumbri/mopidy-youtube/releases/tag/v4.0.4
Assisted-by: pi coding agent / Mika (OpenAI gpt-6.2-sol)
---
 doc/release-notes/rl-2611.section.md          |  5 --
 doc/release-notes/rl-2705.section.md          |  5 ++
 .../audio/mopidy/fix-youtube-mopidy-4.patch   | 81 -------------------
 pkgs/applications/audio/mopidy/muse.nix       |  3 +-
 pkgs/applications/audio/mopidy/subidy.nix     |  3 +-
 pkgs/applications/audio/mopidy/youtube.nix    | 49 +++--------
 6 files changed, 16 insertions(+), 130 deletions(-)
 delete mode 100644 pkgs/applications/audio/mopidy/fix-youtube-mopidy-4.patch

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index c106a73a8aa3..f490853067a1 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -202,11 +202,6 @@
 
 - `mcphost` has been removed, as it was archived upstream and declared unmaintained.
 
-- `mopidy` has been updated from 3.x to 4.x.
-  Third-party extensions must support Mopidy 4.
-  See the [upstream changelog](https://docs.mopidy.com/stable/changelog/) before upgrading.
-  `mopidyPackages.mopidy-tidal` and `mopidyPackages.mopidy-ytmusic` are marked broken because they are not yet compatible.
-
 - `fflogs` has been removed because it was no longer functional. Users should switch to `archon-lite`.
 
 - `keycloak.plugins.scim-for-keycloak` has been removed. The upstream open-source project is [end-of-life](https://github.com/Captain-P-Goldfish/scim-for-keycloak) and its last release targets Keycloak 20, which is incompatible with the packaged Keycloak.
diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 8fbafa57b9c2..19f04408284d 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -7,6 +7,11 @@
 
 ## Backward Incompatibilities {#sec-nixpkgs-release-27.05-incompatibilities}
 
+- `mopidy` has been updated from 3.x to 4.x.
+  Third-party extensions must support Mopidy 4.
+  See the [upstream changelog](https://docs.mopidy.com/stable/changelog/) before upgrading.
+  `mopidyPackages.mopidy-tidal` and `mopidyPackages.mopidy-ytmusic` are marked broken because they are not yet compatible.
+
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 - `mangohud` now names its Vulkan layers as upstream does, `VK_LAYER_MANGOHUD_overlay_x86_64` and `VK_LAYER_MANGOHUD_overlay_x86`, instead of `VK_LAYER_MANGOHUD_overlay_64_x86_64` and `VK_LAYER_MANGOHUD_overlay_32_x86`.
diff --git a/pkgs/applications/audio/mopidy/fix-youtube-mopidy-4.patch b/pkgs/applications/audio/mopidy/fix-youtube-mopidy-4.patch
deleted file mode 100644
index 14871c3fd5f6..000000000000
--- a/pkgs/applications/audio/mopidy/fix-youtube-mopidy-4.patch
+++ /dev/null
@@ -1,81 +0,0 @@
-From: Gerhard Schwanzer <geri@sdf.org>
-Subject: [PATCH] Restore Mopidy 4 cache metadata serialization
-Upstream-Status: Submitted [https://github.com/natumbri/mopidy-youtube/pull/265]
-
-diff --git a/mopidy_youtube/youtube.py b/mopidy_youtube/youtube.py
-index 4a988d0..d02d9e6 100644
---- a/mopidy_youtube/youtube.py
-+++ b/mopidy_youtube/youtube.py
-@@ -733,13 +733,16 @@ def my_hook(d):
-                         with open(
-                             os.path.join(cache_location, f"{self.id}.json"), "w"
-                         ) as outfile:
--                            json.dump(
--                                convert_video_to_track(
--                                    self, bitrate=int(info.get("tbr", 0))
--                                ),
--                                cls=ModelJSONEncoder,
--                                fp=outfile,
--                            )
-+                            if ModelJSONEncoder:
-+                                # Mopidy < 4.0
-+                                json.dump(track, cls=ModelJSONEncoder, fp=outfile)
-+                            else:
-+                                # Mopidy >= 4.0
-+                                outfile.write(
-+                                    track.model_dump_json(
-+                                        by_alias=True, exclude_none=True
-+                                    )
-+                                )
-                 else:
-                     with youtube_dl.YoutubeDL(ytdl_options) as ydl:
-                         info = ydl.extract_info(
-diff --git a/tests/test_extension.py b/tests/test_extension.py
-index 4c9ab45..85b900a 100644
---- a/tests/test_extension.py
-+++ b/tests/test_extension.py
-@@ -26,7 +26,7 @@ def test_get_config_schema():
-     assert "api_enabled" in schema
-     assert "channel_id" in schema
-     assert "musicapi_enabled" in schema
--    assert "musicapi_cookie" in schema
-+    assert "musicapi_cookiefile" in schema
-     assert "autoplay_enabled" in schema
-     assert "strict_autoplay" in schema
-     assert "max_autoplay_length" in schema
-diff --git a/tests/test_youtube.py b/tests/test_youtube.py
-index c1ec385..ba27c4a 100644
---- a/tests/test_youtube.py
-+++ b/tests/test_youtube.py
-@@ -1,3 +1,5 @@
-+import json
-+
- import pytest
-
- from mopidy_youtube import youtube
-@@ -84,20 +86,20 @@ def test_audio_url(api, config, headers, youtube_dl_mock_with_video):
-
- @pytest.mark.parametrize("api", apis)
- def test_audio_url_with_cache_metadata(
--    api, config, headers, youtube_dl_mock_with_video, tmp_path
-+    api, config, headers, youtube_dl_mock_with_video, tmp_path, monkeypatch
- ):
-     setup_entry_api(api, config, headers)
-     youtube.Video.proxy = None
--    youtube.cache_location = str(tmp_path)
-+    monkeypatch.setattr(youtube, "cache_location", str(tmp_path))
-     video = youtube.Video.get("e1YqueG2gtQ")
-
-     (tmp_path / f"{video.id}.webm").write_bytes(b"cached audio")
-     (tmp_path / f"{video.id}.webp").write_bytes(b"cached image")
-
-     assert video.audio_url.get()
--    assert (tmp_path / f"{video.id}.json").exists()
--
--    youtube.cache_location = None
-+    with (tmp_path / f"{video.id}.json").open() as metadata_file:
-+        metadata = json.load(metadata_file)
-+    assert metadata["uri"] == f"youtube:video:{video.id}"
-
-
- @pytest.mark.parametrize("api", apis)
diff --git a/pkgs/applications/audio/mopidy/muse.nix b/pkgs/applications/audio/mopidy/muse.nix
index 0a5f9df3bd0f..3e57f135d449 100644
--- a/pkgs/applications/audio/mopidy/muse.nix
+++ b/pkgs/applications/audio/mopidy/muse.nix
@@ -23,8 +23,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   dependencies = [
     mopidy
     pythonPackages.pykka
-    # Provides pkg_resources; remove when upstream replaces it.
-    pythonPackages.setuptools_80
+    pythonPackages.pkg-resources-backport
   ];
 
   pythonImportsCheck = [ "mopidy_muse" ];
diff --git a/pkgs/applications/audio/mopidy/subidy.nix b/pkgs/applications/audio/mopidy/subidy.nix
index 83b6531d44ad..7ef8051a8c4c 100644
--- a/pkgs/applications/audio/mopidy/subidy.nix
+++ b/pkgs/applications/audio/mopidy/subidy.nix
@@ -24,8 +24,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   dependencies = [
     mopidy
     pythonPackages.py-sonic
-    # Provides pkg_resources; remove when upstream replaces it.
-    pythonPackages.setuptools_80
+    pythonPackages.pkg-resources-backport
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/applications/audio/mopidy/youtube.nix b/pkgs/applications/audio/mopidy/youtube.nix
index dc6bec68d033..6683a8ec8667 100644
--- a/pkgs/applications/audio/mopidy/youtube.nix
+++ b/pkgs/applications/audio/mopidy/youtube.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchPypi,
+  fetchFromGitHub,
   pythonPackages,
   mopidy,
   pkgs,
@@ -9,63 +9,32 @@
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "mopidy-youtube";
-  version = "4.0.2";
+  version = "4.0.4";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "mopidy_youtube";
-    inherit (finalAttrs) version;
-    hash = "sha256-KgD6cE10efNPyP0XWkpSl386Vgw+ad7Ogqo96ZGJs7w=";
+  src = fetchFromGitHub {
+    owner = "natumbri";
+    repo = "mopidy-youtube";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/0kehIM60pAQld4dYHAE+bdSdGRzHO5tmeeqYzDXnC0=";
   };
 
-  patches = [
-    # https://github.com/natumbri/mopidy-youtube/pull/265
-    ./fix-youtube-mopidy-4.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace mopidy_youtube/youtube.py \
-      --replace-fail 'youtube_dl_package = "youtube_dl"' 'youtube_dl_package = "yt_dlp"'
-    substituteInPlace tests/conftest.py \
-      --replace-fail 'import youtube_dl' 'import yt_dlp' \
-      --replace-fail 'patcher = mock.patch.object(youtube, "youtube_dl", spec=youtube_dl)' \
-      'patcher = mock.patch.object(youtube, "youtube_dl", spec=yt_dlp)' \
-      --replace-fail '"youtube_dl_package": "youtube_dl",' '"youtube_dl_package": "yt_dlp",'
-  '';
-
   build-system = [
     pythonPackages.setuptools
   ];
 
   dependencies = [
     mopidy
-    pythonPackages.beautifulsoup4
     pythonPackages.cachetools
     pythonPackages.pykka
     pythonPackages.requests
-    # Provides pkg_resources; remove when upstream replaces it.
-    pythonPackages.setuptools_80
+    pythonPackages.tornado
     pythonPackages.ytmusicapi
     pythonPackages.yt-dlp
   ]
   ++ extraPkgs pkgs; # should we remove this? If we do, don't forget to also change the docs!
 
-  nativeCheckInputs = with pythonPackages; [
-    vcrpy
-    pytestCheckHook
-  ];
-
-  disabledTests = [
-    # Test requires a YouTube API key
-    "test_get_default_config"
-  ];
-
-  disabledTestPaths = [
-    # Disable tests which interact with Youtube
-    "tests/test_api.py"
-    "tests/test_backend.py"
-    "tests/test_youtube.py"
-  ];
+  nativeCheckInputs = [ pythonPackages.pytestCheckHook ];
 
   pythonImportsCheck = [ "mopidy_youtube" ];
 
