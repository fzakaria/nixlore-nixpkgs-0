From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] activitywatch: 0.13.2 -> 0.14.2
Date: Sat, 24 Oct 2026 21:53:31 +0000
Message-ID: <578526.patch.027d71b00894@nixpkgs.nixlore.dev>
In-Reply-To: <578526@nixpkgs.nixlore.dev>
References: <578526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578526/commits/027d71b008944dba44197910e4155dccb380351f
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ActivityWatch/activitywatch/releases/tag/v0.14.2

Co-authored-by: L.Kamadadze <lasha@kamadadze.com>
---
 .../aw-notify-desktop-notifier-6.patch        | 72 -------------------
 .../office/activitywatch/commit-hash.patch    | 13 ----
 .../office/activitywatch/default.nix          | 70 +++++++++---------
 .../activitywatch/override-version.patch      | 17 -----
 4 files changed, 35 insertions(+), 137 deletions(-)
 delete mode 100644 pkgs/applications/office/activitywatch/aw-notify-desktop-notifier-6.patch
 delete mode 100644 pkgs/applications/office/activitywatch/commit-hash.patch
 delete mode 100644 pkgs/applications/office/activitywatch/override-version.patch

diff --git a/pkgs/applications/office/activitywatch/aw-notify-desktop-notifier-6.patch b/pkgs/applications/office/activitywatch/aw-notify-desktop-notifier-6.patch
deleted file mode 100644
index 3d1f7d8a7ac4..000000000000
--- a/pkgs/applications/office/activitywatch/aw-notify-desktop-notifier-6.patch
+++ /dev/null
@@ -1,72 +0,0 @@
-diff --git a/aw_notify/main.py b/aw_notify/main.py
-index c749725..44dce5a 100644
---- a/aw_notify/main.py
-+++ b/aw_notify/main.py
-@@ -3,6 +3,7 @@
- and send notifications to the user on predefined conditions.
- """
- 
-+import asyncio
- import logging
- import sys
- import threading
-@@ -23,7 +24,7 @@
- import aw_client.queries
- import click
- from aw_core.log import setup_logging
--from desktop_notifier import DesktopNotifier
-+from desktop_notifier import DesktopNotifier, Icon
- from typing_extensions import TypeAlias
- 
- logger = logging.getLogger(__name__)
-@@ -149,11 +150,20 @@ def notify(title: str, msg: str):
-     if notifier is None:
-         notifier = DesktopNotifier(
-             app_name="AW",
--            app_icon=f"file://{icon_path}",
-+            app_icon=Icon(uri=f"file://{icon_path}"),
-             notification_limit=10,
-         )
- 
-     logger.info(f'Showing: "{title} - {msg}"')
--    notifier.send_sync(title=title, message=msg)
-+
-+    # Get or create event loop
-+    try:
-+        loop = asyncio.get_running_loop()
-+    except RuntimeError:
-+        loop = asyncio.new_event_loop()
-+        asyncio.set_event_loop(loop)
-+
-+    # Send notification
-+    loop.run_until_complete(notifier.send(title=title, message=msg))
- 
- 
- class CategoryAlert:
-diff --git a/pyproject.toml b/pyproject.toml
-index 314fe2f..0d6d5a9 100644
---- a/pyproject.toml
-+++ b/pyproject.toml
-@@ -13,15 +13,15 @@ packages = [{include = "aw_notify"}]
- aw-notify = "aw_notify.main:main"
- 
- [tool.poetry.dependencies]
--python = "^3.9,<3.12"
--aw-client = "^0.5.13"
--desktop-notifier = "^3.4.2"
--rubicon-objc = { version = "^0.4.0", platform = "darwin" }
-+python = ">=3.9,<3.14"
-+aw-client = "^0.5.15"
-+desktop-notifier = "^6.0.0"
-+rubicon-objc = { version = "^0.5.0", platform = "darwin" }
- 
- [tool.poetry.group.dev.dependencies]
- black = "*"
- mypy = "*"
--pyinstaller = "^6.6"
--pytest = "^7.4"
-+pyinstaller = "^6.12.0"
-+pytest = "*"
- 
- [build-system]
- requires = ["poetry-core"]
diff --git a/pkgs/applications/office/activitywatch/commit-hash.patch b/pkgs/applications/office/activitywatch/commit-hash.patch
deleted file mode 100644
index 083d333230b5..000000000000
--- a/pkgs/applications/office/activitywatch/commit-hash.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/vue.config.js b/vue.config.js
-index d6fdd46..141d28f 100644
---- a/vue.config.js
-+++ b/vue.config.js
-@@ -9,7 +9,7 @@ const __filename = fileURLToPath(import.meta.url); // get the resolved path to t
- const __dirname = path.dirname(__filename); // get the name of the directory
- 
- // get git info from command line
--const _COMMIT_HASH = child_process.execSync('git rev-parse --short HEAD').toString().trim();
-+const _COMMIT_HASH = "@commit_hash@";
- console.info('Commit hash:', _COMMIT_HASH);
- 
- export default {
diff --git a/pkgs/applications/office/activitywatch/default.nix b/pkgs/applications/office/activitywatch/default.nix
index dde62850267b..4335838e8981 100644
--- a/pkgs/applications/office/activitywatch/default.nix
+++ b/pkgs/applications/office/activitywatch/default.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   makeWrapper,
   pkg-config,
+  tzdata,
   perl,
   openssl,
   rust-jemalloc-sys,
@@ -12,18 +13,17 @@
   python3Packages,
   qt6,
   xdg-utils,
-  replaceVars,
   nodejs_22,
   buildNpmPackage,
 }:
 
 let
-  version = "0.13.2";
+  version = "0.14.2";
   sources = fetchFromGitHub {
     owner = "ActivityWatch";
     repo = "activitywatch";
     rev = "v${version}";
-    sha256 = "sha256-Z3WAg3b1zN0nS00u0zIose55JXRzQ7X7qy39XMY7Snk=";
+    hash = "sha256-lAE9pTC9tGB0mIuYOPcsWyv66aOov/5uA8QblvmlrOw=";
     fetchSubmodules = true;
   };
 in
@@ -102,12 +102,15 @@ rec {
 
     dependencies = with python3Packages; [
       aw-core
-      qt6.qtbase
-      qt6.qtsvg # Rendering icons in the trayicon menu
       pyqt6
       click
     ];
 
+    buildInputs = [
+      qt6.qtbase
+      qt6.qtsvg # Rendering icons in the trayicon menu
+    ];
+
     nativeBuildInputs = [
       qt6.wrapQtAppsHook
     ];
@@ -153,31 +156,25 @@ rec {
     };
   };
 
-  aw-notify = python3Packages.buildPythonApplication {
+  aw-notify = rustPlatform.buildRustPackage {
     pname = "aw-notify";
     inherit version;
+    __structuredAttrs = true;
 
     src = "${sources}/aw-notify";
 
-    pyproject = true;
-    build-system = [ python3Packages.poetry-core ];
-
-    patches = [
-      # Backport desktop-notifier 6 / rubicon-objc 0.5 support.
-      # https://github.com/ActivityWatch/aw-notify/pull/10
-      ./aw-notify-desktop-notifier-6.patch
-    ];
+    cargoHash = "sha256-Mep7ppAQ/nCwHKSsokjY7HKFwDtakmqK8oFoM6HtTT0=";
 
-    dependencies = with python3Packages; [
-      aw-client
-      desktop-notifier
+    nativeBuildInputs = [
+      pkg-config
     ];
 
-    pythonRelaxDeps = [
-      "desktop-notifier"
+    buildInputs = [
+      openssl
     ];
 
-    pythonImportsCheck = [ "aw_notify" ];
+    # Scheduling tests need a time zone database
+    nativeCheckInputs = [ tzdata ];
 
     meta = {
       description = "Desktop notification service for ActivityWatch";
@@ -194,14 +191,13 @@ rec {
 
     src = "${sources}/aw-server-rust";
 
-    cargoHash = "sha256-E89E/LWBPHtb6vX94swodmE+UrWMrzQnm8AO5GeyuoA=";
+    cargoHash = "sha256-8qbH7jlduLQhfrGMbpvZYs/BMojzaGOIa3+Prv0tlO0=";
 
-    patches = [
-      # Override version string with hardcoded value as it may be outdated upstream.
-      (replaceVars ./override-version.patch {
-        version = sources.rev;
-      })
-    ];
+    # Override version string with hardcoded value as it may be outdated upstream.
+    postPatch = ''
+      substituteInPlace aw-server/src/version.rs \
+        --replace-fail 'option_env!("CARGO_PKG_VERSION")' 'Some("${version}")'
+    '';
 
     nativeBuildInputs = [
       makeWrapper
@@ -215,10 +211,14 @@ rec {
       sqlite
     ];
 
+    # Build only aw-server package to bypass broken aw-sync features
+    cargoTestFlags = [ "--package aw-server" ];
+    cargoBuildFlags = [ "--package aw-server" ];
+
     env.AW_WEBUI_DIR = aw-webui;
 
+    # Fake home folder for tests that use ~/.cache and ~/.local/share
     preCheck = ''
-      # Fake home folder for tests that use ~/.cache and ~/.local/share
       export HOME="$TMPDIR"
     '';
 
@@ -239,17 +239,16 @@ rec {
     src = "${sources}/aw-server-rust/aw-webui";
 
     nodejs = nodejs_22;
-    npmDepsHash = "sha256-fPk7UpKuO3nEN1w+cf9DIZIG1+XRUk6PJfVmtpC30XE=";
+    npmDepsHash = "sha256-XJuIBFNdm8he7OF3X6Szxo74/usfIcwtrLPPY3HYnlU=";
 
     makeCacheWritable = true;
     npmFlags = [ "--legacy-peer-deps" ];
 
-    patches = [
-      # Hardcode version to avoid the need to have the Git repo available at build time.
-      (replaceVars ./commit-hash.patch {
-        commit_hash = sources.rev;
-      })
-    ];
+    # The fetched source has no .git, so hardcode the `commit hash` shown in the developer settings
+    postPatch = ''
+      substituteInPlace vue.config.js \
+        --replace-fail "child_process.execSync('git rev-parse --short HEAD').toString().trim()" '"${sources.rev}"'
+    '';
 
     installPhase = ''
       runHook preInstall
@@ -259,6 +258,7 @@ rec {
     '';
 
     doCheck = true;
+
     checkPhase = ''
       runHook preCheck
       npm test
diff --git a/pkgs/applications/office/activitywatch/override-version.patch b/pkgs/applications/office/activitywatch/override-version.patch
deleted file mode 100644
index e668ee5720fc..000000000000
--- a/pkgs/applications/office/activitywatch/override-version.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/aw-server/src/endpoints/mod.rs b/aw-server/src/endpoints/mod.rs
-index a080d2a..0411d1e 100644
---- a/aw-server/src/endpoints/mod.rs
-+++ b/aw-server/src/endpoints/mod.rs
-@@ -76,11 +76,10 @@ async fn root_favicon(state: &State<ServerState>) -> Option<NamedFile> {
- fn server_info(config: &State<AWConfig>, state: &State<ServerState>) -> Json<Info> {
-     #[allow(clippy::or_fun_call)]
-     let hostname = gethostname().into_string().unwrap_or("unknown".to_string());
--    const VERSION: Option<&'static str> = option_env!("CARGO_PKG_VERSION");
-
-     Json(Info {
-         hostname,
--        version: format!("v{} (rust)", VERSION.unwrap_or("(unknown)")),
-+        version: String::from("@version@ (rust)"),
-         testing: config.testing,
-         device_id: state.device_id.clone(),
-     })
