From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.garth: remove
Date: Mon, 09 Nov 2026 11:49:10 +0000
Message-ID: <585408.patch.705421c517b3@nixpkgs.nixlore.dev>
In-Reply-To: <585408@nixpkgs.nixlore.dev>
References: <585408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585408/commits/705421c517b351dbfef54bdeb1bae5d04725cfa1
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Garmin changed its authentication flow, breaking new logins, and Garth is no longer maintained. Existing sessions may work until their tokens expire.

https://github.com/matin/garth#readme

Remove the stale garminconnect dependency: its packaged version no longer requires Garth.

Assisted-by: OpenCode (GPT-6.1 Terra)
---
 .../manual/release-notes/rl-2611.section.md   |  4 ++
 .../python-modules/garminconnect/default.nix  |  4 --
 .../python-modules/garth/default.nix          | 71 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 5 files changed, 5 insertions(+), 77 deletions(-)
 delete mode 100644 pkgs/development/python-modules/garth/default.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index de00adf22235..7cb4ead96cad 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -227,6 +227,10 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- Nixpkgs no longer includes the Python package `garth`.
+  Garmin changed its authentication flow, breaking new logins, and [upstream no longer maintains Garth](https://github.com/matin/garth#readme).
+  Existing sessions can continue to work until their tokens expire.
+
 - `easytier` has been updated to 2.7.0 and is stricter about its configuration:
 
   - [`services.easytier.instances.<name>.configServer`](#opt-services.easytier.instances._name_.configServer)
diff --git a/pkgs/development/python-modules/garminconnect/default.nix b/pkgs/development/python-modules/garminconnect/default.nix
index 603391f09a17..c4cc9519746a 100644
--- a/pkgs/development/python-modules/garminconnect/default.nix
+++ b/pkgs/development/python-modules/garminconnect/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   curl-cffi,
   fetchFromGitHub,
-  garth,
   pdm-backend,
   requests,
   ua-generator,
@@ -21,13 +20,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-3gVJTOIIGjIYqo5NvaIV/OHt0DxY16KCyokyJ9/bHiw=";
   };
 
-  pythonRelaxDeps = [ "garth" ];
-
   build-system = [ pdm-backend ];
 
   dependencies = [
     curl-cffi
-    garth
     requests
     ua-generator
   ];
diff --git a/pkgs/development/python-modules/garth/default.nix b/pkgs/development/python-modules/garth/default.nix
deleted file mode 100644
index d31003362640..000000000000
--- a/pkgs/development/python-modules/garth/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  freezegun,
-  hatchling,
-  logfire,
-  pydantic-settings,
-  pydantic,
-  pytest-vcr,
-  pytestCheckHook,
-  requests-oauthlib,
-  requests,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "garth";
-  version = "0.8.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-9y7fvv4YwQgeWJjKj8FlSKc6CfyrQ2S4SSIXzjP3SeM=";
-  };
-
-  pythonRelaxDeps = [ "requests-oauthlib" ];
-
-  build-system = [ hatchling ];
-
-  dependencies = [
-    logfire
-    pydantic
-    pydantic-settings
-    requests
-    requests-oauthlib
-  ];
-
-  nativeCheckInputs = [
-    freezegun
-    pytest-vcr
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "garth" ];
-
-  disabledTests = [
-    # Tests require network access
-    "test_client_request"
-    "test_connectapi"
-    "test_daily"
-    "test_download"
-    "test_exchange"
-    "test_hrv_data_get"
-    "test_login"
-    "test_refresh_oauth2_token"
-    "test_sleep_data"
-    "test_username"
-    "test_weekly"
-    # Telemetry mock not working out, no idea
-    "test_telemetry_env_enabled_with_mock"
-    "test_default_callback_calls_logfire"
-  ];
-
-  meta = {
-    description = "Garmin SSO auth and connect client";
-    homepage = "https://github.com/matin/garth";
-    changelog = "https://github.com/matin/garth/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index c4f9549feaa6..b4629cfaf247 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -299,6 +299,7 @@ mapAliases {
   fuse = throw "'fuse-python' was removed, because it is stuck on the old, unmaintained fuse 2.x"; # Added 2026-05-30
   fvs = throw "'fvs' has been removed due to being unused"; # Added 2026-05-23
   garminconnect-ha = throw "'garminconnect-ha' has been renamed to/replaced by 'garminconnect'"; # Converted to throw 2025-10-29
+  garth = throw "'garth' was removed because Garmin changed its authentication flow, breaking new logins, and upstream is no longer maintained. See https://github.com/matin/garth#readme"; # Added 2026-11-09
   GeoIP = throw "'GeoIP' has been renamed to/replaced by 'geoip'"; # Converted to throw 2025-10-29
   gepetto-gui = throw "'gepetto-gui' has been removed, as authors and most users moved to viser"; # Added 2026-03-24
   gepetto-viewer = throw "'gepetto-viewer' has been removed, as authors and most users moved to viser"; # Added 2026-03-24
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c7cbc8a3dd18..e25af285044c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6709,8 +6709,6 @@ self: super: with self; {
 
   garminconnect-aio = callPackage ../development/python-modules/garminconnect-aio { };
 
-  garth = callPackage ../development/python-modules/garth { };
-
   gassist-text = callPackage ../development/python-modules/gassist-text { };
 
   gast = callPackage ../development/python-modules/gast { };
