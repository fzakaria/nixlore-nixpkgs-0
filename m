From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.blueprints-updater: 2.4.0 -> 2.7.2
Date: Thu, 04 Jun 2026 18:58:40 +0000
Message-ID: <528072.patch.108255da7812@nixpkgs.nixlore.dev>
In-Reply-To: <528072@nixpkgs.nixlore.dev>
References: <528072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528072/commits/108255da78127a5b8fb46b081cb889201d8b60ff
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/luuquangvu/blueprints-updater/compare/2.4.0...2.7.2

Changelog: https://github.com/luuquangvu/blueprints-updater/releases/tag/2.7.2
---
 .../allow-symlinked-blueprints.diff             | 10 ++++------
 .../blueprints-updater/package.nix              | 17 +++++++++--------
 2 files changed, 13 insertions(+), 14 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/blueprints-updater/allow-symlinked-blueprints.diff b/pkgs/servers/home-assistant/custom-components/blueprints-updater/allow-symlinked-blueprints.diff
index 95705df6e413..39fc706c1957 100644
--- a/pkgs/servers/home-assistant/custom-components/blueprints-updater/allow-symlinked-blueprints.diff
+++ b/pkgs/servers/home-assistant/custom-components/blueprints-updater/allow-symlinked-blueprints.diff
@@ -1,12 +1,11 @@
 diff --git a/custom_components/blueprints_updater/coordinator.py b/custom_components/blueprints_updater/coordinator.py
-index 9cbbe32..92a5ab5 100644
+index 441b870..54551d1 100644
 --- a/custom_components/blueprints_updater/coordinator.py
 +++ b/custom_components/blueprints_updater/coordinator.py
-@@ -3234,21 +3234,6 @@ def scan_blueprints(
-                         continue
+@@ -3731,19 +3731,6 @@ def scan_blueprints(
  
                      full_path = os.path.join(root, file)
--                    real_full_path = os.path.realpath(full_path)
+                     real_full_path = os.path.realpath(full_path)
 -                    try:
 -                        if (
 -                            os.path.commonpath([real_full_path, real_blueprint_path])
@@ -20,7 +19,6 @@ index 9cbbe32..92a5ab5 100644
 -                    except (ValueError, OSError):
 -                        _LOGGER.warning("Skipping blueprint with invalid path: %s", full_path)
 -                        continue
--
+ 
                      if relative_path := get_blueprint_relative_path(hass, full_path):
                          try:
-                             with open(full_path, encoding="utf-8") as f:
diff --git a/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix b/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix
index f003f9aec3ee..e061bb578741 100644
--- a/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix
@@ -13,13 +13,13 @@
 buildHomeAssistantComponent rec {
   owner = "luuquangvu";
   domain = "blueprints_updater";
-  version = "2.4.0";
+  version = "2.7.2";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "blueprints-updater";
     tag = version;
-    hash = "sha256-O5HGjnj9fz+RrCq6sgdYlU1r9qFJhmUdfYWdFrwFngw=";
+    hash = "sha256-qWWb4n20wFiunvjYUFWXnze3kqYF4n2GCNy5Q34+7ao=";
   };
 
   patches = [
@@ -31,10 +31,12 @@ buildHomeAssistantComponent rec {
   postPatch = ''
     # avoid dependency on rather big pytest-timeout
     substituteInPlace pyproject.toml \
-      --replace-fail '"--timeout=60"' ""
+      --replace-fail '"--timeout=60",' ""
   '';
 
   dependencies = [
+    # Uncodumented, but otherwise the home-assistant helpers/httpx_client.py fails like:
+    # ImportError: Using http2=True, but the 'h2' package is not installed. Make sure to install httpx using `pip install httpx[http2]`.
     h2
   ];
 
@@ -46,12 +48,11 @@ buildHomeAssistantComponent rec {
     pytestCheckHook
   ];
 
-  disabledTests = [
+  disabledTestPaths = [
     # pytest-homeassistant-custom-component tries to create temporary directories inside the nix store
-    "test_async_fetch_content_forum_invalid_json_sets_fetch_error"
-    "test_full_update_lifecycle"
-    "test_restore_blueprint_service"
-    "test_update_all_service"
+    "tests/integration/test_init.py::test_full_update_lifecycle"
+    "tests/integration/test_services.py::test_restore_blueprint_service"
+    "tests/integration/test_services.py::test_update_all_service"
   ];
 
   meta = {
