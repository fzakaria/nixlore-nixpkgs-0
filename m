From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] music-assistant: 2.10.3 -> 2.10.5
Date: Sun, 04 Oct 2026 20:55:23 +0000
Message-ID: <570284.patch.2e3086e1f74a@nixpkgs.nixlore.dev>
In-Reply-To: <570284@nixpkgs.nixlore.dev>
References: <570284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570284/commits/2e3086e1f74a7541650ddda4dd50321740989756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/server/compare/2.10.3...2.10.5

Changelog: https://github.com/music-assistant/server/releases/tag/2.10.4
Changelog: https://github.com/music-assistant/server/releases/tag/2.10.5
---
 pkgs/by-name/mu/music-assistant/package.nix   | 8 +++++---
 pkgs/by-name/mu/music-assistant/providers.nix | 2 +-
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 9d1957a107de..3b4f35f40b89 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -78,7 +78,7 @@ assert
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "music-assistant";
-  version = "2.10.3";
+  version = "2.10.5";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -86,7 +86,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     owner = "music-assistant";
     repo = "server";
     tag = finalAttrs.version;
-    hash = "sha256-5YfXmk4GE1BNdWLFbAvBo1s6SlD3Mo38Oa6zgehTJTs=";
+    hash = "sha256-zTXe3v3TqQ1NyzuUm1g3xTUGK/BJPRUjIxrIWolfET0=";
   };
 
   patches = [
@@ -270,6 +270,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       "squeezelite"
       "tidal"
       "vban_receiver"
+      "wiim"
       "ytmusic"
     ]);
 
@@ -288,12 +289,12 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "tests/providers/bbc_sounds"
     "tests/providers/deezer"
     "tests/providers/hue_entertainment"
+    "tests/providers/ibroadcast"
     "tests/providers/kion_music"
     "tests/providers/nicovideo"
     "tests/providers/qqmusic"
     "tests/providers/siriusxm"
     "tests/providers/stream_limits"
-    "tests/providers/wiim"
     "tests/providers/yandex_music"
     "tests/providers/yandex_smarthome"
     "tests/providers/yandex_station"
@@ -304,6 +305,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     # Our patches break this test
     "tests/helpers/test_util.py::TestLoadProviderModule"
     "tests/providers/airplay/test_helpers.py::test_get_cli_binary_uses_release_asset_name"
+    "tests/providers/ytmusic/test_ytmusic.py::test_init_unreachable_po_token_server_is_a_retried_setup_failure"
     # We do not have a full git repo to work with
     "tests/scripts/test_release_workflow.py"
     # save compute
diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index 2af4a09dc4da..476bd19c09db 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -1,7 +1,7 @@
 # Do not edit manually, run ./update-providers.py
 
 {
-  version = "2.10.3";
+  version = "2.10.5";
   builtins = [
     "builtin"
     "coverartarchive"
