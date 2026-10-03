From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shadps4-qtlauncher: 0-unstable-2026-08-18 -> 0-unstable-2026-10-05
Date: Sat, 03 Oct 2026 05:41:59 +0000
Message-ID: <569675.patch.9c0ac0785d7d@nixpkgs.nixlore.dev>
In-Reply-To: <569675@nixpkgs.nixlore.dev>
References: <569675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569675/commits/9c0ac0785d7d603494c5175151b386f6acd8516e
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/shadps4-emu/shadps4-qtlauncher/compare/a30486c3e0a17460c44cf1caf15559c6f3331e57...29de8facf2348a1ffd461aa52b25cc23a488e255
---
 .../by-name/sh/shadps4-qtlauncher/package.nix | 12 ++----
 .../version-directory.patch                   | 37 -------------------
 2 files changed, 4 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/by-name/sh/shadps4-qtlauncher/version-directory.patch

diff --git a/pkgs/by-name/sh/shadps4-qtlauncher/package.nix b/pkgs/by-name/sh/shadps4-qtlauncher/package.nix
index 1e85e03905de..1a8fd2221841 100644
--- a/pkgs/by-name/sh/shadps4-qtlauncher/package.nix
+++ b/pkgs/by-name/sh/shadps4-qtlauncher/package.nix
@@ -17,13 +17,13 @@
 }:
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "shadps4-qtlauncher";
-  version = "0-unstable-2026-08-18";
+  version = "0-unstable-2026-10-05";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadps4-qtlauncher";
-    rev = "a30486c3e0a17460c44cf1caf15559c6f3331e57";
-    hash = "sha256-uVTy+0JvJUREY0qt+hkggSjyN1swGdG9aAYQvWNiNs4=";
+    rev = "29de8facf2348a1ffd461aa52b25cc23a488e255";
+    hash = "sha256-my3nLALEDIDNVu9qahxI+9E6aVBsAufAp4m+Uv8HNb0=";
 
     postCheckout = ''
       git -C "$out" rev-parse --short=8 HEAD > $out/COMMIT
@@ -40,11 +40,7 @@ clangStdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
-  patches = [
-    ./qt-paths.patch
-    # https://github.com/shadps4-emu/shadps4-qtlauncher/pull/335
-    ./version-directory.patch
-  ];
+  patches = [ ./qt-paths.patch ];
 
   postPatch = ''
     substituteInPlace src/common/scm_rev.cpp.in \
diff --git a/pkgs/by-name/sh/shadps4-qtlauncher/version-directory.patch b/pkgs/by-name/sh/shadps4-qtlauncher/version-directory.patch
deleted file mode 100644
index d3976b585f97..000000000000
--- a/pkgs/by-name/sh/shadps4-qtlauncher/version-directory.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-diff --git a/src/qt_gui/game_install_dialog.cpp b/src/qt_gui/game_install_dialog.cpp
-index 8a9b94d..919d4a5 100644
---- a/src/qt_gui/game_install_dialog.cpp
-+++ b/src/qt_gui/game_install_dialog.cpp
-@@ -148,7 +148,9 @@ void GameInstallDialog::Save() {
-     // Check games directory.
-     auto gamesDirectory = m_gamesDirectory->text();
-     auto addonsDirectory = m_addonsDirectory->text();
-+#ifndef HIDE_VERSION_MANAGER
-     auto versionDirectory = m_versionDirectory->text();
-+#endif
- 
-     if (gamesDirectory.isEmpty() || !QDir(gamesDirectory).exists() ||
-         !QDir::isAbsolutePath(gamesDirectory)) {
-@@ -171,6 +171,7 @@ void GameInstallDialog::Save() {
-         }
-     }
- 
-+#ifndef HIDE_VERSION_MANAGER
-     if (versionDirectory.isEmpty() || !QDir::isAbsolutePath(versionDirectory)) {
-         QMessageBox::critical(this, tr("Error"),
-                               "The value for location to install emulator versions is not valid.");
-@@ -185,11 +188,14 @@ void GameInstallDialog::Save() {
-             return;
-         }
-     }
-+#endif
- 
-     // Save the directories
-     EmulatorSettings.AddGameInstallDir(Common::FS::PathFromQString(gamesDirectory));
-     EmulatorSettings.SetAddonInstallDir(Common::FS::PathFromQString(addonsDirectory));
-+#ifndef HIDE_VERSION_MANAGER
-     m_gui_settings->SetValue(gui::vm_versionPath, versionDirectory);
-+#endif
- 
-     const auto config_dir = Common::FS::GetUserPath(Common::FS::PathType::UserDir);
-     Config::save(config_dir / "config.toml");
