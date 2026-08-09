From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/40] qt6.qtwebengine: move towards fixing cross-compilation
Date: Sun, 09 Aug 2026 12:12:48 +0000
Message-ID: <550761.patch.41534360368a@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/41534360368a81178bed998795953719f3a533d1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/modules/qtwebengine/default.nix          | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 5a639b0c72fe..fafb76d87973 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -69,6 +69,7 @@
   bootstrap_cmds,
   cctools,
   xcbuild,
+  pkgsBuildBuild,
 }:
 
 qtModule {
@@ -86,7 +87,7 @@ qtModule {
     flex
     gperf
     ninja
-    (python3.withPackages (ps: with ps; [ html5lib ]))
+    (pkgsBuildBuild.python3.withPackages (ps: with ps; [ html5lib ]))
     which
     gn
     nodejs
@@ -165,6 +166,9 @@ qtModule {
     # android only. https://bugreports.qt.io/browse/QTBUG-100293
     # "-DQT_FEATURE_webengine_native_spellchecker=ON"
     "-DQT_FEATURE_webengine_kerberos=ON"
+    # Cross build still fails: Could NOT find Gn
+    "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
+    "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     "-DQT_FEATURE_webengine_system_libxml=ON"
