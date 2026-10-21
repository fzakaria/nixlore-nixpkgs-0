From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] music-assistant: 2.10.6 -> 2.10.8
Date: Wed, 21 Oct 2026 20:41:10 +0000
Message-ID: <576995.patch.285aab291808@nixpkgs.nixlore.dev>
In-Reply-To: <576995@nixpkgs.nixlore.dev>
References: <576995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576995/commits/285aab291808221ee7e6abdbfb609efcfe1f3af0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/music-assistant/server/releases/tag/2.10.7
Changelog: https://github.com/music-assistant/server/releases/tag/2.10.8
Diff: https://github.com/music-assistant/server/compare/2.10.6...2.10.8
---
 .../mu/music-assistant/cliairplay.patch       |  6 ++---
 .../music-assistant/dont-install-deps.patch   | 24 ++++++++++++++++++-
 .../fix-sendspin-tests-parallel.patch         | 11 +++++++++
 pkgs/by-name/mu/music-assistant/frontend.nix  |  4 ++--
 pkgs/by-name/mu/music-assistant/package.nix   |  9 ++++---
 pkgs/by-name/mu/music-assistant/providers.nix |  2 +-
 6 files changed, 46 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/mu/music-assistant/fix-sendspin-tests-parallel.patch

diff --git a/pkgs/by-name/mu/music-assistant/cliairplay.patch b/pkgs/by-name/mu/music-assistant/cliairplay.patch
index 5b9797b5cb78..ba3b0c7e01d0 100644
--- a/pkgs/by-name/mu/music-assistant/cliairplay.patch
+++ b/pkgs/by-name/mu/music-assistant/cliairplay.patch
@@ -2,12 +2,12 @@ diff --git a/music_assistant/providers/airplay/helpers.py b/music_assistant/prov
 index e7f38aae7..ec81fe539 100644
 --- a/music_assistant/providers/airplay/helpers.py
 +++ b/music_assistant/providers/airplay/helpers.py
-@@ -8,6 +8,7 @@
- import plistlib
+@@ -9,6 +9,7 @@
  import re
+ import time
  from fnmatch import fnmatchcase
 +from shutil import which
- from typing import TYPE_CHECKING, Any
+ from typing import TYPE_CHECKING, Any, Final
  
  from aiohttp import ClientError, ClientTimeout
 @@ -291,14 +292,7 @@ async def get_cli_binary() -> str:
diff --git a/pkgs/by-name/mu/music-assistant/dont-install-deps.patch b/pkgs/by-name/mu/music-assistant/dont-install-deps.patch
index cad96fb70b40..f4534bab6615 100644
--- a/pkgs/by-name/mu/music-assistant/dont-install-deps.patch
+++ b/pkgs/by-name/mu/music-assistant/dont-install-deps.patch
@@ -61,7 +61,7 @@ index 81d209910..40516d7be 100644
          self._cookie = str(self.get_setup_value(CONF_COOKIE))
          self._po_token_server_url = (
              self.get_setup_value(CONF_PO_TOKEN_SERVER_URL) or DEFAULT_PO_TOKEN_SERVER_URL
-@@ -1219,16 +1216,3 @@ def _parse_thumbnails(self, thumbnails_obj: list[dict[str, Any]]) -> UniqueList[
+@@ -1285,19 +1282,6 @@ def _parse_thumbnails(self, thumbnails_obj: list[dict[str, Any]]) -> UniqueList[
                  )
              )
          return result
@@ -78,3 +78,25 @@ index 81d209910..40516d7be 100644
 -            await import_module_in_thread("yt_dlp")
 -        except ImportError:
 -            raise SetupFailedError("Package yt_dlp failed to install")
+ 
+ 
+ def _has_login_cookie(cookiejar: Iterable[Any]) -> bool:
+diff --git a/tests/providers/ytmusic/test_ytmusic.py b/tests/providers/ytmusic/test_ytmusic.py
+--- a/tests/providers/ytmusic/test_ytmusic.py
++++ b/tests/providers/ytmusic/test_ytmusic.py
+@@ -91,7 +91,6 @@
+         return_value=_ping_context_manager(exc=ClientError("connection refused"))
+     )
+     with (
+-        patch.object(provider, "_install_packages", AsyncMock()),
+         patch.object(provider, "get_setup_value", return_value=""),
+         pytest.raises(SetupFailedError) as exc_info,
+     ):
+@@ -148,7 +147,6 @@
+         CONF_PO_TOKEN_SERVER_URL: "",
+     }
+     with (
+-        patch.object(provider, "_install_packages", AsyncMock()),
+         patch.object(provider, "_verify_po_token_url", AsyncMock(return_value=True)),
+         patch.object(provider, "get_setup_value", side_effect=setup_values.get),
+         pytest.raises(LoginFailed) as exc_info,
diff --git a/pkgs/by-name/mu/music-assistant/fix-sendspin-tests-parallel.patch b/pkgs/by-name/mu/music-assistant/fix-sendspin-tests-parallel.patch
new file mode 100644
index 000000000000..98a628e08c8e
--- /dev/null
+++ b/pkgs/by-name/mu/music-assistant/fix-sendspin-tests-parallel.patch
@@ -0,0 +1,11 @@
+diff --git a/tests/common.py b/tests/common.py
+--- a/tests/common.py
++++ b/tests/common.py
+@@ -121,6 +121,7 @@ def use_ephemeral_server_ports() -> Iterator[None]:
+     with (
+         patch("music_assistant.controllers.webserver.controller.DEFAULT_SERVER_PORT", 0),
+         patch("music_assistant.controllers.streams.controller.DEFAULT_PORT", 0),
++        patch("music_assistant.providers.sendspin.provider.SENDSPIN_SERVER_PORT", 0),
+         patch("music_assistant.controllers.webserver.controller.DEFAULT_HOST", LOOPBACK_IP),
+         patch("music_assistant.controllers.streams.controller.DEFAULT_HOST", LOOPBACK_IP),
+         # keep address detection off the host's real interfaces
diff --git a/pkgs/by-name/mu/music-assistant/frontend.nix b/pkgs/by-name/mu/music-assistant/frontend.nix
index 3c7bf6bd476c..4c02909a61c2 100644
--- a/pkgs/by-name/mu/music-assistant/frontend.nix
+++ b/pkgs/by-name/mu/music-assistant/frontend.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "music-assistant-frontend";
-  version = "2.17.297";
+  version = "2.17.297.post1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "music_assistant_frontend";
     inherit version;
-    hash = "sha256-8HRtB4+PCgp7WxABQt6DuVq15FQzVBNsrWTRoEfjAxg=";
+    hash = "sha256-52iGo3vB23xz9oMSRgkAgPHIeiGzrWHYDbnTiyAYuzU=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index e281f4d1ed75..b988b59e6a00 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -79,7 +79,7 @@ assert
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "music-assistant";
-  version = "2.10.6";
+  version = "2.10.8";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -87,7 +87,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     owner = "music-assistant";
     repo = "server";
     tag = finalAttrs.version;
-    hash = "sha256-LnHxdaTVz0GHouPGDjQFEp7JOWOoiT4+B1NFWSL9Pys=";
+    hash = "sha256-czoI/RdZ/hUQQbw7NmS//7DSujawwMahTWaDV+jchsw=";
   };
 
   patches = [
@@ -128,6 +128,9 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     # E   IndexError: tuple index out of range
     ./fix-webserver-tests-in-sandbox.patch
 
+    # Avoid Sendspin port collisions in parallel test run.
+    ./fix-sendspin-tests-parallel.patch
+
     # As providers must be configured through the nixos module, there is no gain
     # if Music Assistant tries to enable some of them without the proper dependencies.
     ./disable-default-provider.diff
@@ -291,6 +294,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "tests/providers/bandcamp"
     "tests/providers/bbc_sounds"
     "tests/providers/deezer"
+    "tests/providers/genius_lyrics"
     "tests/providers/hue_entertainment"
     "tests/providers/ibroadcast"
     "tests/providers/kion_music"
@@ -308,7 +312,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     # Our patches break this test
     "tests/helpers/test_util.py::TestLoadProviderModule"
     "tests/providers/airplay/test_helpers.py::test_get_cli_binary_uses_release_asset_name"
-    "tests/providers/ytmusic/test_ytmusic.py::test_init_unreachable_po_token_server_is_a_retried_setup_failure"
     # We do not have a full git repo to work with
     "tests/scripts/test_release_workflow.py"
     # save compute
diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index 327ac5c6fd8d..5b114be0e2f0 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -1,7 +1,7 @@
 # Do not edit manually, run ./update-providers.py
 
 {
-  version = "2.10.6";
+  version = "2.10.8";
   builtins = [
     "builtin"
     "coverartarchive"
