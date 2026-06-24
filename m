From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] music-assistant-desktop: 0.3.9 -> 0.4.0
Date: Wed, 24 Jun 2026 11:20:16 +0000
Message-ID: <534901.patch.b3240cc6fcd1@nixpkgs.nixlore.dev>
In-Reply-To: <534901@nixpkgs.nixlore.dev>
References: <534901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534901/commits/b3240cc6fcd1f51c8ba266e53869a2aa4dd8d6d4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/desktop-app/compare/0.3.9...0.4.0
Changelog: https://github.com/music-assistant/desktop-app/releases/tag/0.4.0
---
 .../mu/music-assistant-desktop/package.nix    | 20 ++++--------
 .../remove-updater.diff                       | 32 +++++++++++++++++++
 2 files changed, 39 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/by-name/mu/music-assistant-desktop/remove-updater.diff

diff --git a/pkgs/by-name/mu/music-assistant-desktop/package.nix b/pkgs/by-name/mu/music-assistant-desktop/package.nix
index 77733a10003b..ef4eaff433f0 100644
--- a/pkgs/by-name/mu/music-assistant-desktop/package.nix
+++ b/pkgs/by-name/mu/music-assistant-desktop/package.nix
@@ -30,30 +30,23 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "music-assistant-desktop";
-  version = "0.3.9";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "desktop-app";
     tag = finalAttrs.version;
-    hash = "sha256-fogNPPdbU8ikTxxaGDYsqR6GCcAsc2fS4qapVDkesAQ=";
+    hash = "sha256-Gx6bmipNRT5V5EHSCP6KjZ8Lgt7BcNV8zo0nrhaVmOs=";
   };
 
-  # hide update feature
-  postPatch = ''
-    substituteInPlace src-tauri/src/lib.rs \
-      --replace-fail \
-        "let update =" \
-        "// let update =" \
-      --replace-fail \
-        "&update," \
-        "// &update," \
-  '';
+  patches = [
+    ./remove-updater.diff
+  ];
 
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  cargoHash = "sha256-xi6Clo8iHg3YFVcWNMFrN2422MZm2BhB9m/etFlyb/4=";
+  cargoHash = "sha256-PevHpvDIlah0jQw/mZkDxQ5xY3t6KicGLlDYbtPco5A=";
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
@@ -100,6 +93,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Official companion desktop app for Music Assistant";
+    changelog = "https://github.com/music-assistant/desktop-app/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://github.com/music-assistant/desktop-app";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ nim65s ];
diff --git a/pkgs/by-name/mu/music-assistant-desktop/remove-updater.diff b/pkgs/by-name/mu/music-assistant-desktop/remove-updater.diff
new file mode 100644
index 000000000000..3847b3da1066
--- /dev/null
+++ b/pkgs/by-name/mu/music-assistant-desktop/remove-updater.diff
@@ -0,0 +1,32 @@
+diff --git a/src-tauri/src/lib.rs b/src-tauri/src/lib.rs
+index 03cac7d..fc69f93 100644
+--- a/src-tauri/src/lib.rs
++++ b/src-tauri/src/lib.rs
+@@ -623,7 +623,6 @@ pub fn run() {
+             MacosLauncher::AppleScript,
+             None,))
+         .plugin(tauri_plugin_clipboard_manager::init())
+-        .plugin(tauri_plugin_updater::Builder::new().build())
+         .invoke_handler(tauri::generate_handler![
+             is_companion_app,
+             is_desktop_app,
+@@ -733,11 +732,6 @@ pub fn run() {
+             let separator3 = PredefinedMenuItem::separator(app)?;
+             let settings =
+                 MenuItemBuilder::with_id("settings", i18n::tr("desktop.tray.settings")).build(app)?;
+-            let update = MenuItemBuilder::with_id(
+-                "update",
+-                i18n::tr("desktop.tray.check_for_updates"),
+-            )
+-            .build(app)?;
+             let relaunch =
+                 MenuItemBuilder::with_id("relaunch", i18n::tr("desktop.tray.relaunch")).build(app)?;
+             let open_log = MenuItemBuilder::with_id(
+@@ -777,7 +771,6 @@ pub fn run() {
+                     &discord_rpc_item,
+                     &separator3,
+                     &settings,
+-                    &update,
+                     &relaunch,
+                     &open_log,
+                     &separator4,
