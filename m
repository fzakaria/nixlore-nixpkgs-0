From: "Noa Virellia" <i@nvirellia.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] letos: rename from sqlitestudio at 4.0.3
Date: Mon, 24 Aug 2026 11:06:16 +0000
Message-ID: <556040.patch.a38f0fad2171@nixpkgs.nixlore.dev>
In-Reply-To: <556040@nixpkgs.nixlore.dev>
References: <556040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556040/commits/a38f0fad21715c7b5472c5bd15eef454b38bcc9c
X-GitHub-Login: pelikanade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-5.6-sol)
---
 doc/release-notes/rl-2611.section.md          |  2 +
 pkgs/by-name/le/letos-plugins/package.nix     | 38 ++++++++
 pkgs/by-name/le/letos/package.nix             | 86 +++++++++++++++++++
 .../sq/sqlitestudio-plugins/package.nix       | 35 --------
 pkgs/by-name/sq/sqlitestudio/package.nix      | 80 -----------------
 pkgs/top-level/aliases.nix                    |  2 +
 6 files changed, 128 insertions(+), 115 deletions(-)
 create mode 100644 pkgs/by-name/le/letos-plugins/package.nix
 create mode 100644 pkgs/by-name/le/letos/package.nix
 delete mode 100644 pkgs/by-name/sq/sqlitestudio-plugins/package.nix
 delete mode 100644 pkgs/by-name/sq/sqlitestudio/package.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 962a303c1a83..33fd71d0cd23 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -66,6 +66,8 @@
 - `services.mysql` now sets `root@localhost` authentication to `auth_socket` when used with `mysql` or `percona-server`.
   Existing deployments will also be adjusted if possible. See the [security advisory GHSA-6qxx-6rg8-c4p8](https://github.com/NixOS/nixpkgs/security/advisories/GHSA-6qxx-6rg8-c4p8) for more information.
 
+- `sqlitestudio` has been renamed to `letos` to reflect upstream changes. See [Letos: Name rebranding](https://github.com/pawelsalawa/letos/issues/5441) for more information.
+
 - `zerofs` has been updated from `1.x` to `2.x` which is a breaking change. Volumes created by earlier releases are refused at open with a clear error. There is no migration tool; older volumes remain readable and writable by the release that created them.
 
 - `keycloak.plugins.keycloak-metrics-spi` has been removed. Keycloak exposes Prometheus metrics natively on its management interface; enable them with the `metrics-enabled` setting (and `event-metrics-user-enabled` for login and event counters). See [Gaining insights with metrics](https://www.keycloak.org/observability/configuration-metrics).
diff --git a/pkgs/by-name/le/letos-plugins/package.nix b/pkgs/by-name/le/letos-plugins/package.nix
new file mode 100644
index 000000000000..2ab6e9e70be6
--- /dev/null
+++ b/pkgs/by-name/le/letos-plugins/package.nix
@@ -0,0 +1,38 @@
+{
+  stdenv,
+  lib,
+  python3,
+  tcl,
+
+  letos,
+}:
+
+stdenv.mkDerivation {
+  pname = "letos-plugins";
+
+  inherit (letos)
+    version
+    src
+    nativeBuildInputs
+    ;
+
+  buildInputs = letos.buildInputs ++ [
+    python3
+    tcl
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  cmakeDir = "../Plugins";
+
+  cmakeFlags = [
+    (lib.cmakeBool "WITH_ALL_PLUGINS" true)
+    (lib.cmakeBool "WITH_DYNAMIC_PYTHON" true)
+  ];
+
+  meta = builtins.removeAttrs letos.meta [ "mainProgram" ] // {
+    description = "Official plugins for Letos (formerly SQLiteStudio)";
+    badPlatforms = [ lib.systems.inspect.platformPatterns.isStatic ];
+  };
+}
diff --git a/pkgs/by-name/le/letos/package.nix b/pkgs/by-name/le/letos/package.nix
new file mode 100644
index 000000000000..ba61415b2174
--- /dev/null
+++ b/pkgs/by-name/le/letos/package.nix
@@ -0,0 +1,86 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  sqlite,
+
+  letos-plugins,
+  includeOfficialPlugins ? lib.meta.availableOn stdenv.hostPlatform letos-plugins,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "letos";
+  version = "4.0.3";
+
+  src = fetchFromGitHub {
+    owner = "pawelsalawa";
+    repo = "letos";
+    tag = finalAttrs.version;
+    hash = "sha256-//04MG1uLxNzbU3MEccVLp7L1pfZGC0pj3/Dw3+/SSE=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.qttools
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtsvg
+    qt6.qtwayland
+    sqlite
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  postPatch = ''
+    substituteInPlace Letos/letos/main.cpp \
+      --replace-fail \
+        'qunsetenv("QT_PLUGIN_PATH");' \
+        'qputenv("QT_PLUGIN_PATH", qgetenv("NIXPKGS_LETOS_QT_PLUGIN_PATH"));'
+  '';
+
+  cmakeDir = "../Letos";
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_TESTING" false)
+  ]
+  ++ lib.optionals includeOfficialPlugins [
+    (lib.cmakeFeature "SYS_PLUGINS_DIR" "${letos-plugins}/lib/letos")
+  ];
+
+  qtWrapperArgs = [
+    "--set"
+    "NIXPKGS_LETOS_QT_PLUGIN_PATH"
+    (lib.makeSearchPath "lib/qt-6/plugins" [
+      qt6.qtbase
+      qt6.qtsvg
+      qt6.qtwayland
+    ])
+  ];
+
+  postInstall = ''
+    for size in 16 48 256; do
+      mv \
+        "$out/share/icons/hicolor/''${size}x''${size}/apps/letos_''${size}.png" \
+        "$out/share/icons/hicolor/''${size}x''${size}/apps/letos.png"
+    done
+
+    install -Dm644 ../LICENSE -t "$out/share/licenses/letos"
+    install -Dm644 ../README.md ../ChangeLog.md -t "$out/share/doc/letos"
+  '';
+
+  meta = {
+    description = "Database manager for SQLite (formerly SQLiteStudio)";
+    homepage = "https://letos.org";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "letos";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ asterismono ];
+  };
+})
diff --git a/pkgs/by-name/sq/sqlitestudio-plugins/package.nix b/pkgs/by-name/sq/sqlitestudio-plugins/package.nix
deleted file mode 100644
index 71ba50a2c3e8..000000000000
--- a/pkgs/by-name/sq/sqlitestudio-plugins/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  stdenv,
-  lib,
-  python3,
-
-  sqlitestudio,
-}:
-stdenv.mkDerivation {
-  pname = "sqlitestudio-plugins";
-
-  inherit (sqlitestudio)
-    version
-    src
-    nativeBuildInputs
-    buildInputs
-    ;
-
-  postConfigure = ''
-    uic ./SQLiteStudio3/guiSQLiteStudio/mainwindow.ui -o ./SQLiteStudio3/guiSQLiteStudio/ui_mainwindow.h
-  '';
-
-  qmakeFlags = [
-    "./Plugins"
-    "PYTHON_VERSION=${python3.pythonVersion}"
-    "INCLUDEPATH+=${python3}/include/python${python3.pythonVersion}"
-  ];
-
-  # bin/ld: final link failed: bad value
-  enableParallelBuilding = false;
-
-  meta = sqlitestudio.meta // {
-    description = "Official plugins for SQLiteStudio, a free, open source, multi-platform SQLite database manager";
-    badPlatforms = [ lib.systems.inspect.platformPatterns.isStatic ];
-  };
-}
diff --git a/pkgs/by-name/sq/sqlitestudio/package.nix b/pkgs/by-name/sq/sqlitestudio/package.nix
deleted file mode 100644
index 6e2299a36579..000000000000
--- a/pkgs/by-name/sq/sqlitestudio/package.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  qt5,
-  readline,
-  tcl,
-  python3,
-  copyDesktopItems,
-  makeDesktopItem,
-
-  sqlitestudio-plugins,
-  includeOfficialPlugins ? lib.meta.availableOn stdenv.hostPlatform sqlitestudio-plugins,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "sqlitestudio";
-  version = "3.4.21";
-
-  src = fetchFromGitHub {
-    owner = "pawelsalawa";
-    repo = "letos";
-    rev = finalAttrs.version;
-    hash = "sha256-xs0+bB0gPoDkIldaTA/nFofx9KPvIcyxe6kzcHuboxA=";
-  };
-
-  nativeBuildInputs = [
-    copyDesktopItems
-    qt5.qmake
-    qt5.qttools
-    qt5.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    readline
-    tcl
-    python3
-    qt5.qtbase
-    qt5.qtsvg
-    qt5.qtdeclarative
-    qt5.qtscript
-  ];
-
-  qmakeFlags = [
-    "./SQLiteStudio3"
-    "DEFINES+=NO_AUTO_UPDATES"
-  ]
-  ++ lib.optionals includeOfficialPlugins [
-    "DEFINES+=PLUGINS_DIR=${sqlitestudio-plugins}/lib/sqlitestudio"
-  ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "sqlitestudio";
-      desktopName = "SQLiteStudio";
-      exec = "sqlitestudio";
-      icon = "sqlitestudio";
-      comment = "Database manager for SQLite";
-      terminal = false;
-      startupNotify = false;
-      categories = [ "Development" ];
-    })
-  ];
-
-  postInstall = ''
-    install -Dm755 \
-      ./SQLiteStudio3/guiSQLiteStudio/img/sqlitestudio.svg \
-      $out/share/pixmaps/sqlitestudio.svg
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = {
-    description = "Free, open source, multi-platform SQLite database manager";
-    homepage = "https://sqlitestudio.pl/";
-    license = lib.licenses.gpl3Only;
-    mainProgram = "sqlitestudio";
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ asterismono ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1ff3f5e68e80..2cca318a3f8e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2319,6 +2319,8 @@ mapAliases {
   springLobby = throw "springLobby has been removed, as it had been broken since 2023"; # Added 2025-09-16
   sqlar = throw "'sqlar' has been removed, as it is umaintained upstream, and depends on fuse2. Consider using the sqlite builtin VACUUM";
   sqlbag = throw "sqlbag has been removed because it has been marked as broken since May 2024."; # Added 2025-10-11
+  sqlitestudio = warnAlias "`sqlitestudio` has been renamed to `letos` by upstream in v4.0.0. See https://github.com/pawelsalawa/letos/issues/5441 for more." letos; # Added 2026-09-01
+  sqlitestudio-plugins = warnAlias "`sqlitestudio-plugins` has been renamed to `letos-plugins` by upstream in v4.0.0. See https://github.com/pawelsalawa/letos/issues/5441 for more." letos-plugins; # Added 2026-09-01
   squashfsTools = squashfs-tools; # Added 2026-07-05
   squirreldisk = throw "'squirreldisk' has been removed as it depended on webkitgtk 4.0"; # Added 2026-06-07
   src = throw "The \"src\" package has been renamed to \"simple-revision-control\". If you encounter this error and did not intend to use that package you may have a falsely constructed overlay."; # Added 2025-11-19
