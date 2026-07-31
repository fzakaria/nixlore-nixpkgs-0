From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] music-assistant: 2.9.13 -> 2.10.0
Date: Fri, 31 Jul 2026 10:02:31 +0000
Message-ID: <547702.patch.2571105e5874@nixpkgs.nixlore.dev>
In-Reply-To: <547702@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702/commits/2571105e58740a5f9cec0fddaaafdcc1c6fce020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/music-assistant/server/releases/tag/2.10.0
Diff: https://github.com/music-assistant/server/compare/2.9.13...2.10.0
---
 .../services/audio/music-assistant.nix        |   3 +-
 .../mu/music-assistant/aiolibdatachannel.nix  |  80 ++++++
 .../builtin-snapcast-server.patch             |  31 +--
 .../mu/music-assistant/cliairplay.patch       |  45 ++++
 .../mu/music-assistant/cliraop-cliap2.patch   |  29 --
 .../disable-default-provider.diff             |   4 +-
 .../music-assistant/dont-install-deps.patch   |  61 +++--
 pkgs/by-name/mu/music-assistant/ffmpeg.patch  | 250 ++++++++++++++++--
 .../fix-webserver-tests-in-sandbox.patch      |  20 +-
 pkgs/by-name/mu/music-assistant/frontend.nix  |   4 +-
 .../mu/music-assistant/librespot.patch        |  12 +-
 pkgs/by-name/mu/music-assistant/package.nix   | 110 ++++++--
 pkgs/by-name/mu/music-assistant/providers.nix | 116 ++++++--
 .../mu/music-assistant/shairport-sync.patch   |   2 +-
 14 files changed, 610 insertions(+), 157 deletions(-)
 create mode 100644 pkgs/by-name/mu/music-assistant/aiolibdatachannel.nix
 create mode 100644 pkgs/by-name/mu/music-assistant/cliairplay.patch
 delete mode 100644 pkgs/by-name/mu/music-assistant/cliraop-cliap2.patch

diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
index be69ad9ba057..a9508671bb3e 100644
--- a/nixos/modules/services/audio/music-assistant.nix
+++ b/nixos/modules/services/audio/music-assistant.nix
@@ -140,8 +140,7 @@ in
           lsof
         ]
         ++ lib.optionals (lib.elem "airplay" cfg.providers) [
-          cliairplay
-          libraop
+          airplay-cli
         ]
         ++ lib.optionals (lib.elem "airplay_receiver" cfg.providers) [
           shairport-sync
diff --git a/pkgs/by-name/mu/music-assistant/aiolibdatachannel.nix b/pkgs/by-name/mu/music-assistant/aiolibdatachannel.nix
new file mode 100644
index 000000000000..6557c4f3a091
--- /dev/null
+++ b/pkgs/by-name/mu/music-assistant/aiolibdatachannel.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  buildPythonPackage,
+  cmake,
+  fetchFromGitHub,
+  music-assistant,
+  nanobind,
+  ninja,
+  openssl,
+  pytest-asyncio,
+  pytestCheckHook,
+  scikit-build-core,
+  setuptools-scm,
+}:
+
+buildPythonPackage {
+  pname = "aiolibdatachannel";
+  version = "2026.5.22-unstable-2026-07-23";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "music-assistant";
+    repo = "aiolibdatachannel";
+    # feat/certpem-testdrive branch
+    rev = "950e7f0fef33000e701bae48e4872913cebbcc9a";
+    fetchSubmodules = true;
+    hash = "sha256-y9tnlAQK+BAfXxy7sdNpxA5jOukMw+XkYEwPBj0JZC4=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'setuptools-scm>=8,<9' 'setuptools-scm>=8' \
+      --replace-fail 'dynamic = ["version"]' 'version = "2026.5.22"'
+  '';
+
+  env.AIOLIB_REQUIRE_NATIVE = "1";
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  build-system = [
+    nanobind
+    scikit-build-core
+    setuptools-scm
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  preCheck = ''
+    rm -r aiolibdatachannel
+  '';
+
+  nativeCheckInputs = [
+    openssl
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # require local networking
+    "tests/test_async_iterators.py::test_ice_candidates_terminates_on_gathering_complete"
+    "tests/test_events.py::test_events_emits_expected_types_during_gathering"
+    "tests/test_loopback.py::test_loopback_datachannel"
+  ];
+
+  pythonImportsCheck = [ "aiolibdatachannel" ];
+
+  meta = {
+    description = "asyncio-friendly Python wrapper for libdatachannel (WebRTC Data Channels)";
+    homepage = "https://github.com/music-assistant/aiolibdatachannel/tree/feat/certpem-testdrive";
+    license = lib.licenses.mpl20;
+    inherit (music-assistant.meta) maintainers;
+  };
+}
diff --git a/pkgs/by-name/mu/music-assistant/builtin-snapcast-server.patch b/pkgs/by-name/mu/music-assistant/builtin-snapcast-server.patch
index 27da1d878827..e9a62bb3b5a2 100644
--- a/pkgs/by-name/mu/music-assistant/builtin-snapcast-server.patch
+++ b/pkgs/by-name/mu/music-assistant/builtin-snapcast-server.patch
@@ -1,8 +1,8 @@
 diff --git a/music_assistant/providers/snapcast/constants.py b/music_assistant/providers/snapcast/constants.py
-index 8c897c72..d89a0cd2 100644
+index 8a8a470fd..86d33f2f6 100644
 --- a/music_assistant/providers/snapcast/constants.py
 +++ b/music_assistant/providers/snapcast/constants.py
-@@ -46,7 +46,8 @@
+@@ -45,7 +45,8 @@
  MASS_STREAM_PREFIX = "Music Assistant - "
  MASS_ANNOUNCEMENT_POSTFIX = " (announcement)"
  SNAPWEB_DIR = pathlib.Path(__file__).parent.resolve().joinpath("snapweb")
@@ -10,32 +10,21 @@ index 8c897c72..d89a0cd2 100644
 +CONTROL_SCRIPT_DIR = pathlib.Path(__file__).parent.resolve()
 +CONTROL_SCRIPT = CONTROL_SCRIPT_DIR.joinpath("control.py")
  
- DEFAULT_SNAPCAST_FORMAT = AudioFormat(
-     content_type=ContentType.PCM_S16LE,
+ # Supported PCM formats for the Music Assistant -> Snapserver TCP source.
+ # 24-bit requires Snapserver packed_s24le ingest support (snapcast/snapcast#1532).
 diff --git a/music_assistant/providers/snapcast/provider.py b/music_assistant/providers/snapcast/provider.py
-index 049fb934..316b6cf8 100644
+index b1e7abc2f..2182f71a1 100644
 --- a/music_assistant/providers/snapcast/provider.py
 +++ b/music_assistant/providers/snapcast/provider.py
-@@ -35,6 +35,7 @@
-     CONF_STREAM_IDLE_THRESHOLD,
+@@ -41,6 +41,7 @@
+     CONF_STREAM_SAMPLE_RATE,
      CONF_USE_EXTERNAL_SERVER,
      CONTROL_SCRIPT,
 +    CONTROL_SCRIPT_DIR,
+     DEFAULT_SNAPCAST_FORMAT,
      DEFAULT_SNAPSERVER_CONFIG_FILE,
-     DEFAULT_SNAPSERVER_PLUGIN_DIR,
-     DEFAULT_SNAPSERVER_PORT,
-@@ -270,6 +271,10 @@ async def _builtin_server_runner(self) -> None:
- 
-         args = [
-             "snapserver",
-+            # defaults to /etc/snapcast.conf but needs
-+            # to exist in order for snapserver to start
-+            # https://github.com/badaix/snapcast/issues/1402
-+            "--config=/dev/null",
-             # config settings taken from
-             # https://raw.githubusercontent.com/badaix/snapcast/86cd4b2b63e750a72e0dfe6a46d47caf01426c8d/server/etc/snapserver.conf
-             f"--config={self._snapcast_server_config_file}",
-@@ -286,8 +291,7 @@ async def _builtin_server_runner(self) -> None:
+     DEFAULT_SNAPSERVER_IP,
+@@ -508,8 +509,7 @@ async def _builtin_server_runner(self) -> None:
              f"--stream.send_to_muted={str(self._snapcast_server_send_to_muted).lower()}",
              f"--streaming_client.initial_volume={self._snapcast_server_initial_volume}",
          ]
diff --git a/pkgs/by-name/mu/music-assistant/cliairplay.patch b/pkgs/by-name/mu/music-assistant/cliairplay.patch
new file mode 100644
index 000000000000..5b9797b5cb78
--- /dev/null
+++ b/pkgs/by-name/mu/music-assistant/cliairplay.patch
@@ -0,0 +1,45 @@
+diff --git a/music_assistant/providers/airplay/helpers.py b/music_assistant/providers/airplay/helpers.py
+index e7f38aae7..ec81fe539 100644
+--- a/music_assistant/providers/airplay/helpers.py
++++ b/music_assistant/providers/airplay/helpers.py
+@@ -8,6 +8,7 @@
+ import plistlib
+ import re
+ from fnmatch import fnmatchcase
++from shutil import which
+ from typing import TYPE_CHECKING, Any
+ 
+ from aiohttp import ClientError, ClientTimeout
+@@ -291,14 +292,7 @@ async def get_cli_binary() -> str:
+ 
+     :raises RuntimeError: If the binary cannot be found.
+     """
+-    system = platform.system()
+-    architecture = platform.machine()
+-    binary_name = _get_cli_binary_name(system, architecture)
+-    if binary_name is None:
+-        msg = f"Unsupported cliairplay platform: {system.lower()}/{architecture.lower()}"
+-        raise RuntimeError(msg)
+-    base_path = os.path.join(os.path.dirname(__file__), "bin")
+-    binary_path = os.path.join(base_path, binary_name)
++    binary_path = which("cliairplay")
+ 
+     try:
+         returncode, output = await check_output(
+@@ -309,14 +303,14 @@ async def get_cli_binary() -> str:
+             return binary_path
+     except TimeoutError:
+         msg = (
+-            f"{binary_name} did not respond to --check within "
++            f"cliairplay did not respond to --check within "
+             f"{_CLI_BINARY_CHECK_TIMEOUT:.0f}s (first-run verification or a wedged binary)"
+         )
+         raise RuntimeError(msg) from None
+     except OSError:
+         pass
+ 
+-    msg = f"Unable to locate {binary_name} for {system.lower()}/{architecture.lower()}"
++    msg = "Unable to locate cliairplay"
+     raise RuntimeError(msg)
+ 
+ 
diff --git a/pkgs/by-name/mu/music-assistant/cliraop-cliap2.patch b/pkgs/by-name/mu/music-assistant/cliraop-cliap2.patch
deleted file mode 100644
index 670de7d1bfe8..000000000000
--- a/pkgs/by-name/mu/music-assistant/cliraop-cliap2.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-diff --git a/music_assistant/providers/airplay/helpers.py b/music_assistant/providers/airplay/helpers.py
-index 0d03b2cd..9cd59cf0 100644
---- a/music_assistant/providers/airplay/helpers.py
-+++ b/music_assistant/providers/airplay/helpers.py
-@@ -9,6 +9,7 @@
- import socket
- import time
- from ipaddress import ip_address
-+from shutil import which
- from typing import TYPE_CHECKING
- 
- from music_assistant_models.enums import ContentType
-@@ -226,7 +227,6 @@ async def check_binary(cli_path: str) -> str | None:
-             pass
-         return None
- 
--    base_path = os.path.join(os.path.dirname(__file__), "bin")
-     system = platform.system().lower().replace("darwin", "macos")
-     architecture = platform.machine().lower()
- 
-@@ -238,7 +238,7 @@ async def check_binary(cli_path: str) -> str | None:
-         raise RuntimeError(f"Unsupported streaming protocol requested: {protocol}")
- 
-     if bridge_binary := await check_binary(
--        os.path.join(base_path, f"{package}-{system}-{architecture}")
-+        which(package)
-     ):
-         return bridge_binary
- 
diff --git a/pkgs/by-name/mu/music-assistant/disable-default-provider.diff b/pkgs/by-name/mu/music-assistant/disable-default-provider.diff
index a86aa4175cb7..60ea042b7c8a 100644
--- a/pkgs/by-name/mu/music-assistant/disable-default-provider.diff
+++ b/pkgs/by-name/mu/music-assistant/disable-default-provider.diff
@@ -1,8 +1,8 @@
 diff --git a/music_assistant/mass.py b/music_assistant/mass.py
-index 752f9e0af..9d7b3a521 100644
+index 87585937b..e36eae8b0 100644
 --- a/music_assistant/mass.py
 +++ b/music_assistant/mass.py
-@@ -923,6 +923,7 @@ async def _load_providers(self) -> None:
+@@ -1201,6 +1201,7 @@ async def _load_providers(self) -> None:
          changes_made = False
          newly_created_defaults: set[str] = set()
          for default_provider, require_mdns in DEFAULT_PROVIDERS:
diff --git a/pkgs/by-name/mu/music-assistant/dont-install-deps.patch b/pkgs/by-name/mu/music-assistant/dont-install-deps.patch
index 0df4cf58b369..cad96fb70b40 100644
--- a/pkgs/by-name/mu/music-assistant/dont-install-deps.patch
+++ b/pkgs/by-name/mu/music-assistant/dont-install-deps.patch
@@ -1,57 +1,80 @@
 diff --git a/music_assistant/helpers/util.py b/music_assistant/helpers/util.py
-index e91cd933..ed96d9b5 100644
+index 2eea3bcff..055f8f2e8 100644
 --- a/music_assistant/helpers/util.py
 +++ b/music_assistant/helpers/util.py
-@@ -602,30 +602,11 @@ def _get_provider_module(domain: str) -> ProviderModuleType:
-             "ProviderModuleType", importlib.import_module(f".{domain}", "music_assistant.providers")
-         )
+@@ -1413,35 +1413,11 @@ async def _get_provider_module() -> ProviderModuleType:
+         module = await import_module_in_thread(f".{domain}", "music_assistant.providers")
+         return cast("ProviderModuleType", module)
  
 -    # ensure module requirements are met
 -    for requirement in requirements:
+-        if requirement in _checked_requirements:
+-            continue
 -        if "==" not in requirement:
 -            # we should really get rid of unpinned requirements
 -            continue
 -        package_name, version = requirement.split("==", 1)
+-        # importlib.metadata can't resolve extras (e.g. aiosendspin[server]), so strip them
+-        package_name = package_name.split("[", 1)[0]
 -        installed_version = await get_package_version(package_name)
 -        if installed_version == "0.0.0":
 -            # ignore editable installs
+-            _checked_requirements.add(requirement)
 -            continue
 -        if installed_version != version:
 -            await install_package(requirement)
+-        _checked_requirements.add(requirement)
 -
      # try to load the module
      try:
-         return await asyncio.to_thread(_get_provider_module, domain)
+         return await _get_provider_module()
      except ImportError:
 -        # (re)install ALL requirements
 -        for requirement in requirements:
 -            await install_package(requirement)
 -    # try loading the provider again to be safe
 -    # this will fail if something else is wrong (as it should)
--    return await asyncio.to_thread(_get_provider_module, domain)
--
+-    return await _get_provider_module()
 +        raise RuntimeError(f"Configure {domain} in `services.music-assistant.providers` to install the required dependencies.")
  
+ 
  async def has_tmpfs_mount() -> bool:
-     """Check if we have a tmpfs mount."""
 diff --git a/music_assistant/providers/ytmusic/__init__.py b/music_assistant/providers/ytmusic/__init__.py
-index 0ac8a70f..5d74e25b 100644
+index 81d209910..40516d7be 100644
 --- a/music_assistant/providers/ytmusic/__init__.py
 +++ b/music_assistant/providers/ytmusic/__init__.py
-@@ -203,7 +203,6 @@ class YoutubeMusicProvider(MusicProvider):
+@@ -59,9 +59,7 @@
+ )
+ from music_assistant.controllers.cache import use_cache
+ from music_assistant.helpers.util import (
+-    import_module_in_thread,
+     infer_album_type,
+-    install_package,
+     parse_title_and_version,
+ )
+ from music_assistant.models.music_provider import MusicProvider
+@@ -181,7 +179,6 @@ async def get_config_entries(self) -> tuple[ConfigEntry, ...]:
      async def handle_async_init(self) -> None:
          """Set up the YTMusic provider."""
          logging.getLogger("yt_dlp").setLevel(self.logger.level + 10)
 -        await self._install_packages()
-         self._cookie = str(self.config.get_value(CONF_COOKIE))
+         self._cookie = str(self.get_setup_value(CONF_COOKIE))
          self._po_token_server_url = (
-             self.config.get_value(CONF_PO_TOKEN_SERVER_URL) or DEFAULT_PO_TOKEN_SERVER_URL
-@@ -1103,8 +1102,6 @@ async def _install_packages(self) -> None:
-         # NOTE: Google breaks things quite often which requires us to update
-         # some packages very frequently. Installing them dynamically prevents
-         # us from having to update MA to ensure this provider works.
+             self.get_setup_value(CONF_PO_TOKEN_SERVER_URL) or DEFAULT_PO_TOKEN_SERVER_URL
+@@ -1219,16 +1216,3 @@ def _parse_thumbnails(self, thumbnails_obj: list[dict[str, Any]]) -> UniqueList[
+                 )
+             )
+         return result
+-
+-    async def _install_packages(self) -> None:
+-        """Install frequently changing packages dynamically."""
+-        # NOTE: Google breaks things quite often which requires us to update
+-        # some packages very frequently. Installing them dynamically prevents
+-        # us from having to update MA to ensure this provider works.
 -        for package_name in PACKAGES_TO_INSTALL:
 -            await install_package(package_name)
-         # verify if the yt_dlp package is usable
-         try:
-             await asyncio.to_thread(importlib.import_module, "yt_dlp")
+-        # verify if the yt_dlp package is usable
+-        try:
+-            await import_module_in_thread("yt_dlp")
+-        except ImportError:
+-            raise SetupFailedError("Package yt_dlp failed to install")
diff --git a/pkgs/by-name/mu/music-assistant/ffmpeg.patch b/pkgs/by-name/mu/music-assistant/ffmpeg.patch
index a9af5333b828..cae694ba468e 100644
--- a/pkgs/by-name/mu/music-assistant/ffmpeg.patch
+++ b/pkgs/by-name/mu/music-assistant/ffmpeg.patch
@@ -1,21 +1,34 @@
+diff --git a/music_assistant/controllers/config/dsp.py b/music_assistant/controllers/config/dsp.py
+index a33c8eb73..5dca8813b 100644
+--- a/music_assistant/controllers/config/dsp.py
++++ b/music_assistant/controllers/config/dsp.py
+@@ -187,7 +187,7 @@ async def upload_dsp_ir(self, name: str, data: str) -> dict[str, Any]:
+             # transcoding to wav both validates the upload is decodable audio and
+             # gives afir a format it can always read back at playback time
+             returncode, output = await check_output(
+-                "ffmpeg",
++                "@ffmpeg@",
+                 "-hide_banner",
+                 "-loglevel",
+                 "error",
 diff --git a/music_assistant/controllers/streams/smart_fades/fades.py b/music_assistant/controllers/streams/smart_fades/fades.py
-index 59246cce..673c3a10 100644
+index 9a35a55dd..05f29df7a 100644
 --- a/music_assistant/controllers/streams/smart_fades/fades.py
 +++ b/music_assistant/controllers/streams/smart_fades/fades.py
-@@ -86,7 +86,7 @@ async def apply(
-             await outfile.write(fade_out_part)
- 
-         args = [
+@@ -242,7 +242,7 @@ def _mix_ffmpeg_args(self, pcm_format: AudioFormat, fadeout_read_fd: int) -> lis
+             pcm_format.content_type.value,
+         ]
+         return [
 -            "ffmpeg",
 +            "@ffmpeg@",
              "-hide_banner",
              "-loglevel",
              "error",
 diff --git a/music_assistant/helpers/audio.py b/music_assistant/helpers/audio.py
-index f7828a58..698751f9 100644
+index ce3b5e580..702722cc4 100644
 --- a/music_assistant/helpers/audio.py
 +++ b/music_assistant/helpers/audio.py
-@@ -114,7 +114,7 @@ async def strip_silence(
+@@ -157,7 +157,7 @@ async def strip_silence(
      :param pcm_format: AudioFormat of the audio data.
      :param reverse: If True, strip from end instead of beginning.
      """
@@ -24,7 +37,7 @@ index f7828a58..698751f9 100644
      args += [
          "-acodec",
          pcm_format.content_type.name.lower(),
-@@ -300,7 +300,7 @@ async def get_silence(
+@@ -511,7 +511,7 @@ async def get_silence(
          return
      # use ffmpeg for all other encodings
      args = [
@@ -34,20 +47,20 @@ index f7828a58..698751f9 100644
          "-loglevel",
          "quiet",
 diff --git a/music_assistant/helpers/ffmpeg.py b/music_assistant/helpers/ffmpeg.py
-index 9b7b1bbb..822424dc 100644
+index 71fffbb99..371549269 100644
 --- a/music_assistant/helpers/ffmpeg.py
 +++ b/music_assistant/helpers/ffmpeg.py
-@@ -267,7 +267,7 @@ def get_ffmpeg_args(  # noqa: PLR0915
+@@ -518,7 +518,7 @@ def get_ffmpeg_args(
          extra_output_args = []
-     # generic args
-     generic_args = [
+     # the binary plus the options that apply to the command as a whole
+     global_args = [
 -        "ffmpeg",
 +        "@ffmpeg@",
          "-hide_banner",
          "-loglevel",
          loglevel,
-@@ -434,7 +434,7 @@ async def check_ffmpeg_version() -> None:
-     """Check if ffmpeg is present (with libsoxr support)."""
+@@ -689,7 +689,7 @@ async def check_ffmpeg_version() -> None:
+     """Check that ffmpeg is present and usable, and cache the capabilities it reports."""
      # check for FFmpeg presence
      try:
 -        returncode, output = await check_output("ffmpeg", "-version")
@@ -55,11 +68,20 @@ index 9b7b1bbb..822424dc 100644
      except FileNotFoundError:
          raise AudioError(
              "FFmpeg binary is missing from system. "
+@@ -717,7 +717,7 @@ async def check_ffmpeg_version() -> None:
+     # which builds from git report as e.g. "N-121037-g1234567". A probe that fails reads as
+     # "not blocked", so the check stays in place. Drop this once every supported build
+     # whitelists CMAF.
+-    returncode, hls_options = await check_output("ffmpeg", "-hide_banner", "-h", "demuxer=hls")
++    returncode, hls_options = await check_output("@ffmpeg@", "-hide_banner", "-h", "demuxer=hls")
+     cmaf_blocked = (
+         returncode == 0 and b"extension_picky" in hls_options and b"cmfa" not in hls_options
+     )
 diff --git a/music_assistant/helpers/tags.py b/music_assistant/helpers/tags.py
-index b50633f0..51e8ec7b 100644
+index 87e37be5e..d1a17e742 100644
 --- a/music_assistant/helpers/tags.py
 +++ b/music_assistant/helpers/tags.py
-@@ -666,7 +666,7 @@ def parse_tags(
+@@ -697,7 +697,7 @@ def parse_tags(
      Input_file may be a (local) filename or URL accessible by ffmpeg.
      """
      args = (
@@ -67,8 +89,8 @@ index b50633f0..51e8ec7b 100644
 +        "@ffprobe@",
          "-hide_banner",
          "-loglevel",
-         "fatal",
-@@ -737,7 +737,7 @@ def get_file_duration(input_file: str) -> float:
+         "error",
+@@ -764,7 +764,7 @@ def get_file_duration(input_file: str) -> float:
      NOT Async friendly.
      """
      args = (
@@ -77,7 +99,7 @@ index b50633f0..51e8ec7b 100644
          "-hide_banner",
          "-loglevel",
          "info",
-@@ -1368,7 +1368,7 @@ async def get_embedded_image(input_file: str) -> bytes | None:
+@@ -1473,7 +1473,7 @@ async def get_embedded_image(input_file: str) -> bytes | None:
  
      # Use FFmpeg for all other cases (URLs, ID3 tags, Vorbis comments, etc.)
      args = [
@@ -86,3 +108,193 @@ index b50633f0..51e8ec7b 100644
          "-hide_banner",
          "-loglevel",
          "error",
+diff --git a/music_assistant/providers/ai_radio/rendering.py b/music_assistant/providers/ai_radio/rendering.py
+index 9f632931b..2b95433ad 100644
+--- a/music_assistant/providers/ai_radio/rendering.py
++++ b/music_assistant/providers/ai_radio/rendering.py
+@@ -408,7 +408,7 @@ async def _measure_loudness(self, path: str) -> float | None:
+         """Return the integrated loudness of the given audio in LUFS, or None when it fails."""
+         try:
+             returncode, output = await check_output(
+-                "ffmpeg",
++                "@ffmpeg@",
+                 "-hide_banner",
+                 "-nostats",
+                 "-i",
+diff --git a/music_assistant/providers/ambient_sounds/__init__.py b/music_assistant/providers/ambient_sounds/__init__.py
+index 2332005d4..84d13d84f 100644
+--- a/music_assistant/providers/ambient_sounds/__init__.py
++++ b/music_assistant/providers/ambient_sounds/__init__.py
+@@ -330,7 +330,7 @@ async def _ensure_rendered(self, preset_id: str, preset: AmbientPreset) -> str:
+             # leave a partial file behind at the final path
+             tmp_path = f"{file_path}.tmp"
+             returncode, output = await check_output(
+-                "ffmpeg",
++                "@ffmpeg@",
+                 "-hide_banner",
+                 "-loglevel",
+                 "error",
+diff --git a/scripts/perf/run_benchmark.py b/scripts/perf/run_benchmark.py
+index beb242c0a..b98329e31 100644
+--- a/scripts/perf/run_benchmark.py
++++ b/scripts/perf/run_benchmark.py
+@@ -883,7 +883,7 @@ def _git(*args: str) -> str:
+                     cpu = line.split(":", 1)[1].strip()
+                     break
+     ffmpeg = subprocess.run(
+-        ["ffmpeg", "-version"],  # noqa: S607
++        ["@ffmpeg@", "-version"],  # noqa: S607
+         capture_output=True,
+         text=True,
+         check=False,
+diff --git a/tests/controllers/config/test_dsp.py b/tests/controllers/config/test_dsp.py
+index d5bf3f38b..a9413c2cc 100644
+--- a/tests/controllers/config/test_dsp.py
++++ b/tests/controllers/config/test_dsp.py
+@@ -176,7 +176,7 @@ def _wav_bytes(tmp_path: Path, channels: int = 2, duration: float = 0.1) -> byte
+     wav_path = tmp_path / f"source_{channels}ch_{duration}s.wav"
+     subprocess.run(  # noqa: S603
+         [  # noqa: S607
+-            "ffmpeg",
++            "@ffmpeg@",
+             "-y",
+             "-f",
+             "lavfi",
+@@ -197,7 +197,7 @@ def _silent_flac_bytes(tmp_path: Path, duration: float) -> bytes:
+     flac_path = tmp_path / f"silence_{duration}s.flac"
+     subprocess.run(  # noqa: S603
+         [  # noqa: S607
+-            "ffmpeg",
++            "@ffmpeg@",
+             "-y",
+             "-f",
+             "lavfi",
+diff --git a/tests/helpers/test_ffmpeg.py b/tests/helpers/test_ffmpeg.py
+index fdf723028..a2f1b9aa8 100644
+--- a/tests/helpers/test_ffmpeg.py
++++ b/tests/helpers/test_ffmpeg.py
+@@ -127,7 +127,7 @@ def test_multichannel_pcm_folds_down_without_stretching(tmp_path: Path) -> None:
+     # only the rear channels carry a tone: a downmix that drops them yields silence
+     subprocess.run(  # noqa: S603
+         [  # noqa: S607
+-            "ffmpeg",
++            "@ffmpeg@",
+             "-y",
+             "-f",
+             "lavfi",
+@@ -163,7 +163,7 @@ def test_multichannel_pcm_folds_down_without_stretching(tmp_path: Path) -> None:
+ 
+     duration = subprocess.run(  # noqa: S603
+         [  # noqa: S607
+-            "ffprobe",
++            "@ffprobe@",
+             "-v",
+             "error",
+             "-show_entries",
+@@ -451,7 +451,7 @@ def overlay_file(tmp_path: Path) -> Path:
+     """Generate a 1 second mono sine-tone wav file to use as overlay source."""
+     overlay_path = tmp_path / "overlay.wav"
+     subprocess.run(  # noqa: S603
+-        ["ffmpeg", "-f", "lavfi", "-i", "sine=frequency=440:duration=1", str(overlay_path)],  # noqa: S607
++        ["@ffmpeg@", "-f", "lavfi", "-i", "sine=frequency=440:duration=1", str(overlay_path)],  # noqa: S607
+         check=True,
+         capture_output=True,
+     )
+@@ -464,7 +464,7 @@ def overlay_file_stereo(tmp_path: Path) -> Path:
+     overlay_path = tmp_path / "overlay_stereo.wav"
+     subprocess.run(  # noqa: S603
+         [  # noqa: S607
+-            "ffmpeg",
++            "@ffmpeg@",
+             "-f",
+             "lavfi",
+             "-i",
+@@ -485,7 +485,7 @@ def overlay_file_wide_stereo(tmp_path: Path) -> Path:
+     overlay_path = tmp_path / "overlay_wide.wav"
+     subprocess.run(  # noqa: S603
+         [  # noqa: S607
+-            "ffmpeg",
++            "@ffmpeg@",
+             "-f",
+             "lavfi",
+             "-i",
+@@ -506,7 +506,7 @@ def overlay_file_with_silent_intro(tmp_path: Path) -> Path:
+     overlay_path = tmp_path / "overlay_silent_intro.wav"
+     subprocess.run(  # noqa: S603
+         [  # noqa: S607
+-            "ffmpeg",
++            "@ffmpeg@",
+             "-f",
+             "lavfi",
+             "-i",
+@@ -1067,7 +1067,7 @@ def _rms_db(path: Path) -> float:
+     """Return the overall RMS level of an audio file in dB via ffmpeg astats."""
+     output = subprocess.run(  # noqa: S603
+         [  # noqa: S607
+-            "ffmpeg",
++            "@ffmpeg@",
+             "-hide_banner",
+             "-nostats",
+             "-i",
+@@ -1095,7 +1095,7 @@ def test_filtergraph_complex_runs_in_ffmpeg(tmp_path: Path) -> None:
+     out = tmp_path / "out.wav"
+     subprocess.run(  # noqa: S603
+         [  # noqa: S607
+-            "ffmpeg",
++            "@ffmpeg@",
+             "-y",
+             "-f",
+             "lavfi",
+@@ -1111,7 +1111,7 @@ def test_filtergraph_complex_runs_in_ffmpeg(tmp_path: Path) -> None:
+     # a single-sample impulse is the identity IR: convolving with it returns the input
+     subprocess.run(  # noqa: S603
+         [  # noqa: S607
+-            "ffmpeg",
++            "@ffmpeg@",
+             "-y",
+             "-f",
+             "lavfi",
+@@ -1127,7 +1127,7 @@ def test_filtergraph_complex_runs_in_ffmpeg(tmp_path: Path) -> None:
+     )
+     result = subprocess.run(  # noqa: S603
+         [  # noqa: S607
+-            "ffmpeg",
++            "@ffmpeg@",
+             "-hide_banner",
+             "-loglevel",
+             "error",
+@@ -1154,7 +1154,7 @@ def test_mono_source_keeps_its_level_when_widened_to_stereo(tmp_path: Path) -> N
+     out = tmp_path / "stereo.wav"
+     subprocess.run(  # noqa: S603
+         [  # noqa: S607
+-            "ffmpeg",
++            "@ffmpeg@",
+             "-y",
+             "-f",
+             "lavfi",
+diff --git a/tests/helpers/test_images.py b/tests/helpers/test_images.py
+index dfc436bdc..98d46e607 100644
+--- a/tests/helpers/test_images.py
++++ b/tests/helpers/test_images.py
+@@ -570,7 +570,7 @@ def _create_mp3_with_cover(track_path: str, cover_path: str) -> None:
+     """Create a short mp3 file with the given image embedded as cover art."""
+     subprocess.run(  # noqa: S603
+         [  # noqa: S607
+-            "ffmpeg",
++            "@ffmpeg@",
+             "-y",
+             "-hide_banner",
+             "-loglevel",
+diff --git a/tests/helpers/test_tags.py b/tests/helpers/test_tags.py
+index e21c760ea..ae3eb0493 100644
+--- a/tests/helpers/test_tags.py
++++ b/tests/helpers/test_tags.py
+@@ -50,7 +50,7 @@ def test_parse_tags_reports_actionable_ffprobe_error(
+     """Test that tag parsing reports a useful FFprobe failure."""
+     process_error = subprocess.CalledProcessError(
+         returncode=1,
+-        cmd=("ffprobe",),
++        cmd=("@ffprobe@",),
+         output=b'{"error":{"code":-1,"string":"Unknown error occurred"}}',
+         stderr=stderr,
+     )
diff --git a/pkgs/by-name/mu/music-assistant/fix-webserver-tests-in-sandbox.patch b/pkgs/by-name/mu/music-assistant/fix-webserver-tests-in-sandbox.patch
index abcc674c972c..276cbb6f973e 100644
--- a/pkgs/by-name/mu/music-assistant/fix-webserver-tests-in-sandbox.patch
+++ b/pkgs/by-name/mu/music-assistant/fix-webserver-tests-in-sandbox.patch
@@ -1,13 +1,13 @@
 diff --git a/music_assistant/helpers/util.py b/music_assistant/helpers/util.py
-index e91cd933..088e76b7 100644
+index 2eea3bcff..01974fddd 100644
 --- a/music_assistant/helpers/util.py
 +++ b/music_assistant/helpers/util.py
-@@ -365,7 +365,7 @@ def call() -> tuple[str, ...]:
-                     continue
-                 # ifaddr returns IPv6 addresses as (address, flowinfo, scope_id) tuples
-                 ip_str = ip.ip[0] if isinstance(ip.ip, tuple) else ip.ip
--                if ip_str.startswith(("127", "169.254")):
-+                if ip_str.startswith(("127", "169.254")) and "PYTEST_VERSION" not in os.environ:
-                     # filter out IPv4 loopback/APIPA address
-                     continue
-                 if ip_str.startswith(("::1", "::ffff:", "fe80")):
+@@ -1072,7 +1072,7 @@ def _enumerate_ip_addresses(include_ipv6: bool, publish_candidates_only: bool) -
+                 continue
+             # ifaddr returns IPv6 addresses as (address, flowinfo, scope_id) tuples
+             ip_str = ip.ip[0] if isinstance(ip.ip, tuple) else ip.ip
+-            if ip_str.startswith(("127", "169.254")):
++            if ip_str.startswith(("127", "169.254")) and "PYTEST_VERSION" not in os.environ:
+                 # filter out IPv4 loopback/APIPA address
+                 continue
+             if ip_str.startswith(("::1", "::ffff:", "fe80")):
diff --git a/pkgs/by-name/mu/music-assistant/frontend.nix b/pkgs/by-name/mu/music-assistant/frontend.nix
index 4f9ca804376c..e4bf3fe1271e 100644
--- a/pkgs/by-name/mu/music-assistant/frontend.nix
+++ b/pkgs/by-name/mu/music-assistant/frontend.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "music-assistant-frontend";
-  version = "2.17.186.post3";
+  version = "2.17.294";
   pyproject = true;
 
   src = fetchPypi {
     pname = "music_assistant_frontend";
     inherit version;
-    hash = "sha256-a+Z2HuUuvkZQragrRP6vlofk6x/xJHWmnZPBa2BHpso=";
+    hash = "sha256-/AUS6My2iZZ3iyF/s8TJjGU0OdMe1ME3SVlCKYtubKI=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/by-name/mu/music-assistant/librespot.patch b/pkgs/by-name/mu/music-assistant/librespot.patch
index 053d9df434c4..840a10e27df5 100644
--- a/pkgs/by-name/mu/music-assistant/librespot.patch
+++ b/pkgs/by-name/mu/music-assistant/librespot.patch
@@ -1,5 +1,5 @@
 diff --git a/music_assistant/providers/spotify/helpers.py b/music_assistant/providers/spotify/helpers.py
-index fe7af648..3f5121de 100644
+index d0f5512b0..b8ac0f329 100644
 --- a/music_assistant/providers/spotify/helpers.py
 +++ b/music_assistant/providers/spotify/helpers.py
 @@ -6,6 +6,7 @@
@@ -7,10 +7,11 @@ index fe7af648..3f5121de 100644
  import platform
  import time
 +from shutil import which
+ from contextlib import suppress
+ from pathlib import Path
  from typing import TYPE_CHECKING, Any
- from urllib.parse import urlencode
  
-@@ -35,12 +36,8 @@ async def check_librespot(librespot_path: str) -> str | None:
+@@ -28,16 +29,12 @@ async def check_librespot(librespot_path: str) -> str | None:
          except OSError:
              return None
  
@@ -24,3 +25,8 @@ index fe7af648..3f5121de 100644
      ):
          return librespot_binary
  
+-    msg = f"Unable to locate Librespot for {system}/{architecture}"
++    msg = f"Unable to locate Librespot"
+     raise RuntimeError(msg)
+ 
+ 
diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index f588e525b18f..45c6efd27e1f 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   ffmpeg_7-headless,
   nixosTests,
+  openssl,
   replaceVars,
   writableTmpDirAsHomeHook,
   providers ? [ ],
@@ -12,19 +13,57 @@
 
 let
   pythonPackages = python3Packages.overrideScope (
-    prev: final: {
-      music-assistant-frontend = prev.callPackage ./frontend.nix { };
+    final: prev: {
+      # TODO: package properly when no longer using a fork
+      aiolibdatachannel = final.callPackage ./aiolibdatachannel.nix { };
 
-      music-assistant-models = final.music-assistant-models.overridePythonAttrs (oldAttrs: {
-        version = "1.1.129.post1";
+      music-assistant-frontend = final.callPackage ./frontend.nix { };
+
+      music-assistant-models = prev.music-assistant-models.overridePythonAttrs (oldAttrs: {
+        version = "1.1.204";
 
         src = oldAttrs.src.override {
-          hash = "sha256-86BmUmduNcSbEHxK+/he78b5fAM/XBhnNEc28Uv74GI=";
+          hash = "sha256-nmIBjdKcgiRBJJSfPrd8lGt940/u9e3Uu//1A6Q68EY=";
         };
       });
     }
   );
 
+  # 6.0.0.post1 causes 10+ tests to fail with encoding errors
+  # Overwriting chardet for the package set causes many rebuilds and failures in other packages,
+  # but luckily nothing is propagating it, so we can get away with only overlaying it for music-assistant
+  chardet = pythonPackages.chardet.overridePythonAttrs (
+    { src, meta, ... }:
+    let
+      version = "7.6.0";
+    in
+    {
+      inherit version;
+      src = src.override {
+        hash = "sha256-7xloMYaoAB1uwj4/5KK8PFd/mjXTgMFjS0SGW7Rrynw=";
+      };
+
+      nativeCheckInputs = with pythonPackages; [
+        pytestCheckHook
+      ];
+
+      preCheck = ''
+        ln -s ${
+          fetchFromGitHub {
+            owner = "chardet";
+            repo = "test-data";
+            tag = version;
+            hash = "sha256-kgD/fCxVuxgn6x2JVf4ij8ptzRi7AfqswccQ0akWL0s=";
+          }
+        } tests/data
+      '';
+
+      meta = meta // {
+        license = lib.licenses.bsd0;
+      };
+    }
+  );
+
   providersMeta = import ./providers.nix;
   providerPackages = providersMeta.providers;
   providerNames = lib.attrNames providerPackages;
@@ -40,7 +79,7 @@ assert
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "music-assistant";
-  version = "2.9.13";
+  version = "2.10.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -48,7 +87,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     owner = "music-assistant";
     repo = "server";
     tag = finalAttrs.version;
-    hash = "sha256-HCqd8++PKdbuzyeztkcLUXhTivTLJEl749VD2oCsHZA=";
+    hash = "sha256-6Fyi2FZp7sFTXpgxX0yYpzai8TSPqR5YkCb8jJiRtlY=";
   };
 
   patches = [
@@ -63,8 +102,8 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     # Look up shairport-sync from PATH at runtime
     ./shairport-sync.patch
 
-    # Look up cliraop/cliap2 from PATH at runtime
-    ./cliraop-cliap2.patch
+    # Look up cliairplay from PATH at runtime
+    ./cliairplay.patch
 
     # Disable interactive dependency resolution, which clashes with the immutable Python environment
     ./dont-install-deps.patch
@@ -93,9 +132,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       --replace-fail "==" ">="
 
     rm -rv \
-      music_assistant/providers/airplay/bin/{cliap2-*,cliraop-*} \
       music_assistant/providers/airplay_receiver/bin/{build_binaries.sh,shairport-sync-*} \
-      music_assistant/providers/ariacast_receiver/bin/ariacast_* \
       music_assistant/providers/spotify/bin/librespot-*
 
     found_bins=$(find music_assistant/ -wholename '*/bin/*' -type f -executable -print0 | tr '\0' ' ')
@@ -110,13 +147,9 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   ];
 
   pythonRelaxDeps = [
-    "aiohttp"
     "aiosqlite"
     "cryptography"
-    "mashumaro"
-    "orjson"
-    "xmltodict"
-    "zeroconf"
+    "torch"
   ];
 
   pythonRemoveDeps = [
@@ -134,7 +167,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       aiohttp-asyncmdnsresolver
       aiohttp-fast-zlib
       aiohttp-socks
-      aiortc
+      aiolibdatachannel
       aiosqlite
       awesomeversion
       brotli
@@ -178,6 +211,8 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     test = [
       pytest-aiohttp
       pytest-cov-stub
+      pytest-timeout
+      pytest-xdist
       syrupy
     ];
   };
@@ -185,21 +220,34 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   nativeCheckInputs =
     with pythonPackages;
     [
+      openssl
       pytest9_0CheckHook
       writableTmpDirAsHomeHook
     ]
     ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies
     ++ (lib.concatMap (provider: providerPackages.${provider} pythonPackages) [
       "acoustid_lookup"
+      "airplay"
       "apple_music"
       "audible"
+      "audiobookshelf"
+      "bluesound"
+      "chromecast"
       "dlna"
       "fastmcp_server"
-      "jellyfin"
+      "filesystem_google_drive"
+      "filesystem_onedrive"
+      "fully_kiosk"
       "heos"
+      "jellyfin"
+      "local_audio"
       "mpd"
       "msx_bridge"
       "opensubsonic"
+      "plex"
+      "plex_connect"
+      "profiler"
+      "sendspin"
       "sendspin"
       "smart_fades"
       "snapcast"
@@ -207,8 +255,11 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       "sonic_similarity"
       "sonos"
       "sonos_s1"
+      "soundcloud"
+      "spotify"
+      "squeezelite"
       "tidal"
-      "wiim"
+      "vban_receiver"
       "ytmusic"
     ]);
 
@@ -221,21 +272,32 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   '';
 
   disabledTestPaths = [
-    # no multicast support in build sandbox:
-    # "OSError: [Errno 19] No such device"
-    "tests/core/test_genres.py"
     # provider is missing dependencies
+    "tests/providers/amplipi"
     "tests/providers/bandcamp"
+    "tests/providers/bbc_sounds"
+    "tests/providers/deezer"
     "tests/providers/hue_entertainment"
     "tests/providers/kion_music"
     "tests/providers/nicovideo"
     "tests/providers/qqmusic"
     "tests/providers/siriusxm"
+    "tests/providers/stream_limits"
+    "tests/providers/wiim"
     "tests/providers/yandex_music"
+    "tests/providers/yandex_smarthome"
+    "tests/providers/yandex_station"
     "tests/providers/yandex_ynison"
     "tests/providers/zvuk_music"
-    # mocking music_assistant.providers.airplay.pairing.AirPlayPairing does not work
-    "tests/providers/airplay/test_player.py::test_start_pairing__pin_decision"
+    # hue_entertainment is not packaged
+    "tests/controllers/config/test_setup_flows.py::test_hue_pairing_flow_retry_then_success"
+    # Our patches break this test
+    "tests/helpers/test_util.py::TestLoadProviderModule"
+    "tests/providers/airplay/test_helpers.py::test_get_cli_binary_uses_release_asset_name"
+    # We do not have a full git repo to work with
+    "tests/scripts/test_release_workflow.py"
+    # save compute
+    "tests/benchmarks/test_bench_helpers.py"
   ];
 
   disabledTests = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index 568d6cb699f4..0fe969186470 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -1,30 +1,37 @@
 # Do not edit manually, run ./update-providers.py
 
 {
-  version = "2.9.13";
+  version = "2.10.0";
   builtins = [
     "builtin"
     "coverartarchive"
     "fanarttv"
     "itunes_artwork"
-    "local_audio"
     "loudness_analysis"
     "lrclib"
     "musicbrainz"
+    "playlist_metadata"
+    "radio_playlist"
+    "recommendations"
     "sendspin"
+    "sendspin_source"
     "sync_group"
     "theaudiodb"
     "universal_player"
     "wikipedia"
   ];
   providers = {
+    abc_radio_network = ps: [
+    ];
     acoustid_lookup =
       ps: with ps; [
         pyacoustid
       ];
+    ai_radio = ps: [
+    ];
     airplay =
       ps: with ps; [
-        srptools
+        pyatv
       ];
     airplay_receiver = ps: [
     ];
@@ -32,6 +39,10 @@
       ps: with ps; [
         alexapy
       ];
+    ambient_sounds = ps: [
+    ];
+    amplipi = ps: [
+    ]; # missing pyamplipi
     apple_music =
       ps: with ps; [
         pywidevine
@@ -40,8 +51,10 @@
       ps: with ps; [
         gql
       ];
-    ariacast_receiver = ps: [
-    ];
+    ariacast_receiver =
+      ps: with ps; [
+        aiohttp
+      ];
     audible =
       ps: with ps; [
         audible
@@ -62,6 +75,10 @@
       ps: with ps; [
         pyblu
       ];
+    bose_soundtouch =
+      ps: with ps; [
+        defusedxml
+      ];
     builtin = ps: [
     ];
     chromecast =
@@ -70,13 +87,10 @@
       ];
     coverartarchive = ps: [
     ];
-    dashie_kiosk = ps: [
-    ];
     deezer =
       ps: with ps; [
-        deezer-python-async
         pycryptodome
-      ];
+      ]; # missing deezer-python-gql
     digitally_incorporated = ps: [
     ];
     dlna =
@@ -92,10 +106,18 @@
       ps: with ps; [
         fastmcp
       ];
+    filesystem_google_drive =
+      ps: with ps; [
+        python-google-drive-api
+      ];
     filesystem_local = ps: [
     ];
     filesystem_nfs = ps: [
     ];
+    filesystem_onedrive =
+      ps: with ps; [
+        onedrive-personal-sdk
+      ];
     filesystem_smb = ps: [
     ];
     fully_kiosk =
@@ -142,14 +164,16 @@
       ps: with ps; [
         liblistenbrainz
       ];
-    local_audio =
-      ps: with ps; [
-        sounddevice
-      ];
+    local_audio = ps: [
+    ];
     loudness_analysis = ps: [
     ];
     lrclib = ps: [
     ];
+    mammamiradio = ps: [
+    ];
+    milkdrop_visualizer = ps: [
+    ];
     mpd =
       ps: with ps; [
         python-mpd2
@@ -157,7 +181,10 @@
     msx_bridge =
       ps: with ps; [
         pydantic
+        segno
       ];
+    music_quiz = ps: [
+    ];
     musicbrainz = ps: [
     ];
     musiccast =
@@ -176,18 +203,26 @@
     ];
     nugs = ps: [
     ];
+    openai_compatible = ps: [
+    ];
+    openai_tts = ps: [
+    ];
     opensubsonic =
       ps: with ps; [
         py-opensonic
       ];
     orf_radiothek = ps: [
     ];
+    overcast = ps: [
+    ];
     pandora = ps: [
     ];
     party = ps: [
     ];
     phishin = ps: [
     ];
+    playlist_metadata = ps: [
+    ];
     plex =
       ps: with ps; [
         plexapi
@@ -196,20 +231,33 @@
       ps: with ps; [
         plexapi
       ];
+    pocketcasts = ps: [
+    ];
     podcast_index = ps: [
     ];
     podcastfeed = ps: [
     ];
+    profiler =
+      ps: with ps; [
+        psutil
+        yappi
+      ];
     qobuz = ps: [
     ];
     qqmusic = ps: [
     ]; # missing qqmusic-api-python
+    radio_playlist = ps: [
+    ];
     radiobrowser =
       ps: with ps; [
         radios
       ];
     radioparadise = ps: [
     ];
+    rain_mood = ps: [
+    ];
+    recommendations = ps: [
+    ];
     roku_media_assistant =
       ps: with ps; [
         async-upnp-client
@@ -225,13 +273,17 @@
         av
       ]
       ++ aiosendspin.optional-dependencies.server;
+    sendspin_source =
+      ps: with ps; [
+        soxr
+      ];
     siriusxm = ps: [
     ]; # missing sxm
     smart_fades =
       ps: with ps; [
         beat-this
+        kaldi-native-fbank
         nnaudio
-        threadpoolctl
       ];
     smart_playlist = ps: [
     ];
@@ -247,13 +299,13 @@
       ps: with ps; [
         huggingface-hub
         pyyaml
-        threadpoolctl
         torchlibrosa
         transformers
       ];
     sonic_similarity =
       ps: with ps; [
         huggingface-hub
+        numkong
         transformers
         usearch
       ];
@@ -280,18 +332,24 @@
       ps: with ps; [
         aioslimproto
       ];
+    storytel =
+      ps: with ps; [
+        pycryptodome
+      ];
     subsonic_scrobble = ps: [
     ];
+    sverigesradio = ps: [
+    ];
     sync_group = ps: [
     ];
+    teddycloud = ps: [
+    ];
     test = ps: [
     ];
     theaudiodb = ps: [
     ];
-    tidal =
-      ps: with ps; [
-        pkce
-      ];
+    tidal = ps: [
+    ];
     tunein = ps: [
     ];
     universal_group = ps: [
@@ -307,15 +365,23 @@
     wiim =
       ps: with ps; [
         wiim
-      ];
+      ]; # missing pywiim
     wikipedia = ps: [
     ];
-    yandex_music = ps: [
-    ]; # missing yandex-music, ya-passport-auth
+    yandex_music =
+      ps: with ps; [
+        segno
+      ]; # missing yandex-music, ya-passport-auth
     yandex_smarthome = ps: [
-    ]; # missing ya-passport-auth
-    yandex_ynison = ps: [
-    ]; # missing ya-passport-auth
+    ]; # missing ya-passport-auth, ya-dialogs-api
+    yandex_station =
+      ps: with ps; [
+        segno
+      ]; # missing ya-passport-auth
+    yandex_ynison =
+      ps: with ps; [
+        segno
+      ]; # missing ya-passport-auth
     yousee = ps: [
     ];
     ytmusic =
diff --git a/pkgs/by-name/mu/music-assistant/shairport-sync.patch b/pkgs/by-name/mu/music-assistant/shairport-sync.patch
index a1bbf8176b67..cb9db0365a6a 100644
--- a/pkgs/by-name/mu/music-assistant/shairport-sync.patch
+++ b/pkgs/by-name/mu/music-assistant/shairport-sync.patch
@@ -1,5 +1,5 @@
 diff --git a/music_assistant/providers/airplay_receiver/helpers.py b/music_assistant/providers/airplay_receiver/helpers.py
-index 6f2b35df..d80dd112 100644
+index 6f2b35df7..d80dd1128 100644
 --- a/music_assistant/providers/airplay_receiver/helpers.py
 +++ b/music_assistant/providers/airplay_receiver/helpers.py
 @@ -22,15 +22,9 @@ async def check_shairport_sync(shairport_path: str) -> str | None:
