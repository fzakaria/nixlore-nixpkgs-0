From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] supercollider: 3.13.1 -> 3.14.0
Date: Sun, 17 Aug 2025 10:36:08 +0000
Message-ID: <434444.patch.fb086f4e07e7@nixpkgs.nixlore.dev>
In-Reply-To: <434444@nixpkgs.nixlore.dev>
References: <434444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434444/commits/fb086f4e07e7c58883b559084004b68934e1f901
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/supercollider/default.nix    | 17 +++--
 .../supercollider-3.12.0-env-dirs.patch       | 65 -------------------
 .../supercollider-3.14.0-env-dirs.patch       | 65 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 4 files changed, 77 insertions(+), 72 deletions(-)
 delete mode 100644 pkgs/development/interpreters/supercollider/supercollider-3.12.0-env-dirs.patch
 create mode 100644 pkgs/development/interpreters/supercollider/supercollider-3.14.0-env-dirs.patch

diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
index cd00191a821b..f67e40685363 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -11,13 +11,13 @@
   fftw,
   curl,
   gcc,
-  libsForQt5,
   libXt,
   qtbase,
   qttools,
   qtwebengine,
   readline,
   qtwebsockets,
+  wrapQtAppsHook,
   useSCEL ? false,
   emacs,
   gitUpdater,
@@ -29,20 +29,24 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "supercollider";
-  version = "3.13.1";
+  version = "3.14.0";
 
   src = fetchurl {
     url = "https://github.com/supercollider/supercollider/releases/download/Version-${finalAttrs.version}/SuperCollider-${finalAttrs.version}-Source.tar.bz2";
-    sha256 = "sha256-aXnAFdqs/bVZMovoDV1P4mv2PtdFD2QuXHjnsnEyMSs=";
+    hash = "sha256-q3EOhDdvXAgskvzqdGW4XTdZNPPafe7Vg0V6CkiwqRg=";
   };
 
   patches = [
     # add support for SC_DATA_DIR and SC_PLUGIN_DIR env vars to override compile-time values
-    ./supercollider-3.12.0-env-dirs.patch
+    ./supercollider-3.14.0-env-dirs.patch
   ];
 
   postPatch = ''
-    substituteInPlace common/sc_popen.cpp --replace '/bin/sh' '${runtimeShell}'
+    substituteInPlace common/sc_popen.cpp --replace-fail '/bin/sh' '${runtimeShell}'
+  '';
+
+  preFixup = ''
+    qtWrapperArgs+=(--prefix PATH : $out/bin)
   '';
 
   strictDeps = true;
@@ -51,7 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     pkg-config
     qttools
-    libsForQt5.wrapQtAppsHook
+    qtwebengine
+    wrapQtAppsHook
   ]
   ++ lib.optionals useSCEL [ emacs ];
 
diff --git a/pkgs/development/interpreters/supercollider/supercollider-3.12.0-env-dirs.patch b/pkgs/development/interpreters/supercollider/supercollider-3.12.0-env-dirs.patch
deleted file mode 100644
index dd92028b5225..000000000000
--- a/pkgs/development/interpreters/supercollider/supercollider-3.12.0-env-dirs.patch
+++ /dev/null
@@ -1,65 +0,0 @@
-diff --git a/common/SC_Filesystem_unix.cpp b/common/SC_Filesystem_unix.cpp
-index 52dc1fd2d..aae09ed9c 100644
---- a/common/SC_Filesystem_unix.cpp
-+++ b/common/SC_Filesystem_unix.cpp
-@@ -94,6 +94,10 @@ bool SC_Filesystem::isNonHostPlatformDirectoryName(const std::string& s) {
- }
- 
- Path SC_Filesystem::defaultSystemAppSupportDirectory() {
-+    const char* sc_data_dir = getenv("SC_DATA_DIR");
-+    if (sc_data_dir)
-+        return Path(sc_data_dir);
-+
- #    ifdef SC_DATA_DIR
-     return Path(SC_DATA_DIR);
- #    else
-@@ -125,6 +129,10 @@ Path SC_Filesystem::defaultUserConfigDirectory() {
- }
- 
- Path SC_Filesystem::defaultResourceDirectory() {
-+    const char* sc_data_dir = getenv("SC_DATA_DIR");
-+    if (sc_data_dir)
-+        return Path(sc_data_dir);
-+
- #    ifdef SC_DATA_DIR
-     return Path(SC_DATA_DIR);
- #    else
-diff --git a/server/scsynth/SC_Lib_Cintf.cpp b/server/scsynth/SC_Lib_Cintf.cpp
-index f6219307e..28e13eb98 100644
---- a/server/scsynth/SC_Lib_Cintf.cpp
-+++ b/server/scsynth/SC_Lib_Cintf.cpp
-@@ -178,9 +178,13 @@ void initialize_library(const char* uGensPluginPath) {
-     using DirName = SC_Filesystem::DirName;
- 
-     if (loadUGensExtDirs) {
-+        const char* sc_plugin_dir = getenv("SC_PLUGIN_DIR");
-+        if (sc_plugin_dir) {
-+            PlugIn_LoadDir(sc_plugin_dir, true);
-+        }
- #ifdef SC_PLUGIN_DIR
-         // load globally installed plugins
--        if (bfs::is_directory(SC_PLUGIN_DIR)) {
-+        else if (bfs::is_directory(SC_PLUGIN_DIR)) {
-             PlugIn_LoadDir(SC_PLUGIN_DIR, true);
-         }
- #endif // SC_PLUGIN_DIR
-diff --git a/server/supernova/server/main.cpp b/server/supernova/server/main.cpp
-index b2b5adf4e..6cb8c411c 100644
---- a/server/supernova/server/main.cpp
-+++ b/server/supernova/server/main.cpp
-@@ -224,8 +224,14 @@ void set_plugin_paths(server_arguments const& args, nova::sc_ugen_factory* facto
-             }
-         }
-     } else {
-+        const char* sc_plugin_dir = getenv("SC_PLUGIN_DIR");
-+        if (sc_plugin_dir) {
-+            factory->load_plugin_folder(sc_plugin_dir);
-+        }
- #ifdef SC_PLUGIN_DIR
--        factory->load_plugin_folder(SC_PLUGIN_DIR);
-+        else {
-+            factory->load_plugin_folder(SC_PLUGIN_DIR);
-+        }
- #endif
-         factory->load_plugin_folder(SC_Filesystem::instance().getDirectory(DirName::Resource) / SC_PLUGIN_DIR_NAME);
-         factory->load_plugin_folder(SC_Filesystem::instance().getDirectory(DirName::SystemExtension));
diff --git a/pkgs/development/interpreters/supercollider/supercollider-3.14.0-env-dirs.patch b/pkgs/development/interpreters/supercollider/supercollider-3.14.0-env-dirs.patch
new file mode 100644
index 000000000000..4efc0ceb3847
--- /dev/null
+++ b/pkgs/development/interpreters/supercollider/supercollider-3.14.0-env-dirs.patch
@@ -0,0 +1,65 @@
+diff --git a/common/SC_Filesystem_unix.cpp b/common/SC_Filesystem_unix.cpp
+index 52dc1fd2d..aae09ed9c 100644
+--- a/common/SC_Filesystem_unix.cpp
++++ b/common/SC_Filesystem_unix.cpp
+@@ -94,6 +94,10 @@ bool SC_Filesystem::isNonHostPlatformDirectoryName(const std::string& s) {
+ }
+ 
+ Path SC_Filesystem::defaultSystemAppSupportDirectory() {
++    const char* sc_data_dir = getenv("SC_DATA_DIR");
++    if (sc_data_dir)
++        return Path(sc_data_dir);
++
+ #    ifdef SC_DATA_DIR
+     return Path(SC_DATA_DIR);
+ #    else
+@@ -125,6 +129,10 @@ Path SC_Filesystem::defaultUserConfigDirectory() {
+ }
+ 
+ Path SC_Filesystem::defaultResourceDirectory() {
++    const char* sc_data_dir = getenv("SC_DATA_DIR");
++    if (sc_data_dir)
++        return Path(sc_data_dir);
++
+ #    ifdef SC_DATA_DIR
+     return Path(SC_DATA_DIR);
+ #    else
+diff --git a/server/scsynth/SC_Lib_Cintf.cpp b/server/scsynth/SC_Lib_Cintf.cpp
+index 9866c4503..35410b4a7 100644
+--- a/server/scsynth/SC_Lib_Cintf.cpp
++++ b/server/scsynth/SC_Lib_Cintf.cpp
+@@ -189,9 +189,13 @@ void initialize_library(const char* uGensPluginPath) {
+     using DirName = SC_Filesystem::DirName;
+ 
+     if (loadUGensExtDirs) {
++        const char* sc_plugin_dir = getenv("SC_PLUGIN_DIR");
++        if (sc_plugin_dir) {
++            PlugIn_LoadDir(sc_plugin_dir, true);
++        }
+ #ifdef SC_PLUGIN_DIR
+         // load globally installed plugins
+-        if (fs::is_directory(SC_PLUGIN_DIR)) {
++        else if (fs::is_directory(SC_PLUGIN_DIR)) {
+             PlugIn_LoadDir(SC_PLUGIN_DIR, true);
+         }
+ #endif // SC_PLUGIN_DIR
+diff --git a/server/supernova/server/main.cpp b/server/supernova/server/main.cpp
+index cdd1fe2f5..e57233ddc 100644
+--- a/server/supernova/server/main.cpp
++++ b/server/supernova/server/main.cpp
+@@ -228,8 +228,14 @@ void set_plugin_paths(server_arguments const& args, nova::sc_ugen_factory* facto
+             }
+         }
+     } else {
++        const char* sc_plugin_dir = getenv("SC_PLUGIN_DIR");
++        if (sc_plugin_dir) {
++            factory->load_plugin_folder(sc_plugin_dir);
++        }
+ #ifdef SC_PLUGIN_DIR
+-        factory->load_plugin_folder(SC_PLUGIN_DIR);
++        else {
++            factory->load_plugin_folder(SC_PLUGIN_DIR);
++        }
+ #endif
+         factory->load_plugin_folder(SC_Filesystem::instance().getDirectory(DirName::Resource) / SC_PLUGIN_DIR_NAME);
+         factory->load_plugin_folder(SC_Filesystem::instance().getDirectory(DirName::SystemExtension));
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 413c9d330f41..2d9dac28c895 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6578,7 +6578,7 @@ with pkgs;
     spidermonkey_128
     ;
 
-  supercollider = libsForQt5.callPackage ../development/interpreters/supercollider {
+  supercollider = qt6Packages.callPackage ../development/interpreters/supercollider {
     fftw = fftwSinglePrec;
   };
 
