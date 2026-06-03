From: "Ian Mitchell" <mitchell.ian.2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] supercollider: remove 3.12.0-env-dirs patch
Date: Wed, 03 Jun 2026 18:30:21 +0000
Message-ID: <527684.patch.69f282cf8591@nixpkgs.nixlore.dev>
In-Reply-To: <527684@nixpkgs.nixlore.dev>
References: <527684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527684/commits/69f282cf85916a65036581d8d81a5e570ac8c974
X-GitHub-Login: pretentiousUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove supercollider-3.12.0-env-dirs.patch, since it is no longer needed
to change `SC_DATA_DIR` and `SC_PLUGIN_DIR`.
---
 .../interpreters/supercollider/default.nix    | 15 -----
 .../supercollider-3.12.0-env-dirs.patch       | 65 -------------------
 2 files changed, 80 deletions(-)
 delete mode 100644 pkgs/development/interpreters/supercollider/supercollider-3.12.0-env-dirs.patch

diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
index 877cf34ccb2b..078b6782a3d0 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -34,26 +34,11 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
-    # add support for SC_DATA_DIR and SC_PLUGIN_DIR env vars to override compile-time values
-    # ./supercollider-3.12.0-env-dirs.patch
-
     # add support for Qt 6.11 in SuperCollider 3.14.1
     (fetchpatch {
       url = "https://github.com/supercollider/supercollider/commit/e997e47890a9cee137756dede664811a58dbf85a.patch";
       hash = "sha256-Koh5CwkedDEXwvSFyZSrdKyVIKpX7nPrIcsr2FXaejo=";
     })
-
-    # # Fixes the build with CMake 4
-    # (fetchpatch {
-    #   url = "https://github.com/supercollider/supercollider/commit/7d1f3fbe54e122889489a2f60bbc6cd6bb3bce28.patch";
-    #   hash = "sha256-gyE0B2qTbj0ppbLlYTMa2ooY3FHzzIrdrpWYr81Hy1Y=";
-    # })
-
-    # # Fixes the build with GCC 15
-    # (fetchpatch {
-    #   url = "https://github.com/supercollider/supercollider/commit/edfac5e24959b12286938a9402326e521c2d2b63.patch";
-    #   hash = "sha256-8DNCO5VEX6V0Q29A/v5tFC7u835bwNHvcNlZzmS0ADg=";
-    # })
   ];
 
   postPatch = ''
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
