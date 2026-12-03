From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] music-assistant: 2.10.13 -> 2.10.15
Date: Thu, 03 Dec 2026 01:20:44 +0000
Message-ID: <596876.patch.97e6c5625ead@nixpkgs.nixlore.dev>
In-Reply-To: <596876@nixpkgs.nixlore.dev>
References: <596876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596876/commits/97e6c5625ead627fd7f4d084ccceb72c9c2a3a33
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/music-assistant/server/releases/tag/2.10.14
Changelog: https://github.com/music-assistant/server/releases/tag/2.10.15
Diff: https://github.com/music-assistant/server/compare/2.10.13...2.10.15
(cherry picked from commit 4de3ace05efac94892c525f51d64e83aae0e8f37)
---
 .../music-assistant/dont-install-deps.patch   | 24 +++++++++++--------
 pkgs/by-name/mu/music-assistant/package.nix   |  7 +++---
 pkgs/by-name/mu/music-assistant/providers.nix |  2 +-
 3 files changed, 18 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/dont-install-deps.patch b/pkgs/by-name/mu/music-assistant/dont-install-deps.patch
index f4534bab6615..31d716379c2f 100644
--- a/pkgs/by-name/mu/music-assistant/dont-install-deps.patch
+++ b/pkgs/by-name/mu/music-assistant/dont-install-deps.patch
@@ -43,10 +43,11 @@ diff --git a/music_assistant/providers/ytmusic/__init__.py b/music_assistant/pro
 index 81d209910..40516d7be 100644
 --- a/music_assistant/providers/ytmusic/__init__.py
 +++ b/music_assistant/providers/ytmusic/__init__.py
-@@ -59,9 +59,7 @@
+@@ -59,10 +59,7 @@
  )
  from music_assistant.controllers.cache import use_cache
  from music_assistant.helpers.util import (
+-    get_package_version,
 -    import_module_in_thread,
      infer_album_type,
 -    install_package,
@@ -61,26 +62,29 @@ index 81d209910..40516d7be 100644
          self._cookie = str(self.get_setup_value(CONF_COOKIE))
          self._po_token_server_url = (
              self.get_setup_value(CONF_PO_TOKEN_SERVER_URL) or DEFAULT_PO_TOKEN_SERVER_URL
-@@ -1285,19 +1282,6 @@ def _parse_thumbnails(self, thumbnails_obj: list[dict[str, Any]]) -> UniqueList[
-                 )
-             )
-         return result
--
+@@ -1318,22 +1318,0 @@
 -    async def _install_packages(self) -> None:
 -        """Install frequently changing packages dynamically."""
 -        # NOTE: Google breaks things quite often which requires us to update
 -        # some packages very frequently. Installing them dynamically prevents
 -        # us from having to update MA to ensure this provider works.
 -        for package_name in PACKAGES_TO_INSTALL:
--            await install_package(package_name)
+-            try:
+-                await install_package(package_name, upgrade=True)
+-            except RuntimeError as err:
+-                # e.g. PyPI unreachable, an already installed version is still usable
+-                if await get_package_version(package_name.split("[", 1)[0]) is None:
+-                    raise
+-                self.logger.warning(
+-                    "Failed to upgrade %s, using the installed version: %s", package_name, err
+-                )
 -        # verify if the yt_dlp package is usable
 -        try:
 -            await import_module_in_thread("yt_dlp")
 -        except ImportError:
 -            raise SetupFailedError("Package yt_dlp failed to install")
- 
- 
- def _has_login_cookie(cookiejar: Iterable[Any]) -> bool:
+-        await self._warn_if_ytdlp_outdated_in_process()
+-
 diff --git a/tests/providers/ytmusic/test_ytmusic.py b/tests/providers/ytmusic/test_ytmusic.py
 --- a/tests/providers/ytmusic/test_ytmusic.py
 +++ b/tests/providers/ytmusic/test_ytmusic.py
diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 2a0161b46524..2ce787ae70be 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -82,14 +82,14 @@ assert
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "music-assistant";
-  version = "2.10.13";
+  version = "2.10.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "server";
     tag = finalAttrs.version;
-    hash = "sha256-OGAn3uDek22Scq8IFDH7ylceHoIGXHRD6GtKPpdgIVE=";
+    hash = "sha256-qbF/zTb3GYAMmGb9jQ6EAvT4zbgVQsnR3qvh7ngIaaA=";
   };
 
   patches = [
@@ -312,10 +312,9 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     # Our patches break this test
     "tests/helpers/test_util.py::TestLoadProviderModule"
     "tests/providers/airplay/test_helpers.py::test_get_cli_binary_uses_release_asset_name"
+    "tests/providers/ytmusic/test_ytmusic.py::test_install_packages"
     # We do not have a full git repo to work with
     "tests/scripts/test_release_workflow.py"
-    # save compute
-    "tests/benchmarks/test_bench_helpers.py"
     # timing sensitive
     "tests/controllers/music/test_music_migrations.py::test_migrate_database_backfills_external_id_lookup"
     # AssertionError: playback loop stalled (appears to be a race)
diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index 0545da170d15..218a5d90ff61 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -1,7 +1,7 @@
 # Do not edit manually, run ./update-providers.py
 
 {
-  version = "2.10.13";
+  version = "2.10.15";
   builtins = [
     "builtin"
     "coverartarchive"
