From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rstudio{,-server}: 2026.09.0+174 -> 2026.10.1+239
Date: Wed, 28 Oct 2026 22:34:20 +0000
Message-ID: <580261.patch.2074cbb44b0a@nixpkgs.nixlore.dev>
In-Reply-To: <580261@nixpkgs.nixlore.dev>
References: <580261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580261/commits/2074cbb44b0aad6bec94440d204755038f52ddec
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rstudio/fix-darwin.patch | 59 ++++++++++++------------
 pkgs/by-name/rs/rstudio/package.nix      | 30 +++++++-----
 2 files changed, 48 insertions(+), 41 deletions(-)

diff --git a/pkgs/by-name/rs/rstudio/fix-darwin.patch b/pkgs/by-name/rs/rstudio/fix-darwin.patch
index 511b1d83d0f1..1a1bfbc841be 100644
--- a/pkgs/by-name/rs/rstudio/fix-darwin.patch
+++ b/pkgs/by-name/rs/rstudio/fix-darwin.patch
@@ -1,5 +1,5 @@
 diff --git a/cmake/globals.cmake b/cmake/globals.cmake
-index 9c0a29a7b0..ef90865461 100644
+index c3a908b..16c6493 100644
 --- a/cmake/globals.cmake
 +++ b/cmake/globals.cmake
 @@ -504,6 +504,7 @@ if (APPLE)
@@ -39,12 +39,12 @@ index 9c0a29a7b0..ef90865461 100644
 -      link_directories(${HOMEBREW_PREFIX}/opt/icu4c/lib)
 -   endif()
 -
--   # set OPENSSL_ROOT_DIR if unset
+-   # set OPENSSL_ROOT_DIR if unset; prefer openssl@3 because Homebrew's
+-   # unversioned 'openssl' tracks the newest major release
 -   if(NOT DEFINED OPENSSL_ROOT_DIR)
 -
--      file(GLOB OPENSSL_ROOT_CANDIDATE "${HOMEBREW_PREFIX}/Cellar/openssl/*")
--      if(EXISTS "${OPENSSL_ROOT_CANDIDATE}")
--         set(OPENSSL_ROOT_DIR "${OPENSSL_ROOT_CANDIDATE}" CACHE INTERNAL "")
+-      if(EXISTS "${HOMEBREW_PREFIX}/opt/openssl@3")
+-         set(OPENSSL_ROOT_DIR "${HOMEBREW_PREFIX}/opt/openssl@3" CACHE INTERNAL "")
 -      elseif(EXISTS "${HOMEBREW_PREFIX}/opt/openssl")
 -         set(OPENSSL_ROOT_DIR "${HOMEBREW_PREFIX}/opt/openssl" CACHE INTERNAL "")
 -      endif()
@@ -56,10 +56,10 @@ index 9c0a29a7b0..ef90865461 100644
  # If enabled, use caching for the build.
  # Accept both -DSCCACHE_ENABLED=1 (CMake variable) and the SCCACHE_ENABLED
 diff --git a/src/cpp/CMakeLists.txt b/src/cpp/CMakeLists.txt
-index 3f8eb50dd8..754f58a6aa 100644
+index 1c77171..53f5585 100644
 --- a/src/cpp/CMakeLists.txt
 +++ b/src/cpp/CMakeLists.txt
-@@ -173,7 +173,7 @@ endif()
+@@ -186,7 +186,7 @@ endif()
  # determine whether we should statically link boost. we always do this
  # unless we are building a non-packaged build on linux (in which case
  # boost dynamic libraries are presumed to be installed on the system ldpath)
@@ -68,7 +68,7 @@ index 3f8eb50dd8..754f58a6aa 100644
     set(Boost_USE_STATIC_LIBS ON)
  endif()
  
-@@ -326,7 +326,7 @@ endif()
+@@ -374,7 +374,7 @@ endif()
  
  # find SOCI libraries
  if(UNIX)
@@ -78,19 +78,23 @@ index 3f8eb50dd8..754f58a6aa 100644
        find_library(SOCI_SQLITE_LIB NAMES "libsoci_sqlite3.a" "soci_sqlite3" REQUIRED)
        if(RSTUDIO_PRO_BUILD)
 diff --git a/src/cpp/session/postback/CMakeLists.txt b/src/cpp/session/postback/CMakeLists.txt
-index 276020929c..dc441d95b8 100644
+index 67a462e..ba0d132 100644
 --- a/src/cpp/session/postback/CMakeLists.txt
 +++ b/src/cpp/session/postback/CMakeLists.txt
-@@ -52,6 +52,7 @@ add_stripped_executable(rpostback ${POSTBACK_SOURCE_FILES} ${POSTBACK_HEADER_FIL
- # set link dependencies
- target_link_libraries(rpostback
-    rstudio-core
-+   ${FOUNDATION_LIBRARY}
- )
+@@ -51,9 +51,9 @@ add_stripped_executable(rpostback ${POSTBACK_SOURCE_FILES} ${POSTBACK_HEADER_FIL
  
+ # set link dependencies
  if (RSTUDIO_SERVER)
+-   target_link_libraries(rpostback rstudio-server-core)
++   target_link_libraries(rpostback rstudio-server-core ${FOUNDATION_LIBRARY})
+ else()
+-   target_link_libraries(rpostback rstudio-core)
++   target_link_libraries(rpostback rstudio-core ${FOUNDATION_LIBRARY})
+ endif()
+ 
+ # configure postback scripts
 diff --git a/src/node/CMakeNodeTools.txt b/src/node/CMakeNodeTools.txt
-index 54b39d454b..09d27b3024 100644
+index 54b39d4..09d27b3 100644
 --- a/src/node/CMakeNodeTools.txt
 +++ b/src/node/CMakeNodeTools.txt
 @@ -35,23 +35,7 @@ if(RSTUDIO_GIT_MAIN_WORKTREE)
@@ -119,7 +123,7 @@ index 54b39d454b..09d27b3024 100644
     # Detect node.js, npm, and npx; use versions supplied by the dependency scripts
     find_program(NODEJS
 diff --git a/src/node/desktop/CMakeLists.txt b/src/node/desktop/CMakeLists.txt
-index 7917f0b59e..4a7388af9c 100644
+index 0cd6827..391bd4b 100644
 --- a/src/node/desktop/CMakeLists.txt
 +++ b/src/node/desktop/CMakeLists.txt
 @@ -320,16 +320,21 @@ if(WIN32)
@@ -148,10 +152,10 @@ index 7917f0b59e..4a7388af9c 100644
        OWNER_READ OWNER_WRITE OWNER_EXECUTE
        GROUP_READ GROUP_EXECUTE
 diff --git a/src/node/desktop/src/main/session-launcher.ts b/src/node/desktop/src/main/session-launcher.ts
-index 2555f39bb6..d4c1b9dd2c 100644
+index 97ba616..895fe73 100644
 --- a/src/node/desktop/src/main/session-launcher.ts
 +++ b/src/node/desktop/src/main/session-launcher.ts
-@@ -96,29 +96,9 @@ function launchProcess(absPath: FilePath, argList: string[]): ChildProcess {
+@@ -107,29 +107,9 @@ function launchProcess(absPath: FilePath, argList: string[]): ChildProcess {
      // DYLD_INSERT_LIBRARIES to inject the library we wish to use
      const rHome = new FilePath(getenv('R_HOME'));
      const rLib = rHome.completePath('lib/libR.dylib');
@@ -166,8 +170,8 @@ index 2555f39bb6..d4c1b9dd2c 100644
 -    // x86 or arm64 versions of the libraries in the launched rsession
 -    const path = absPath.getAbsolutePath();
 -    if (process.arch === 'arm64') {
--      const fileInfo = execSync(`/usr/bin/file "${rLib}"`, { encoding: 'utf-8' });
--      if (fileInfo.indexOf('arm64') === -1 && fileInfo.indexOf('x86_64') !== -1) {
+-      const architectures = libRArchitectures(rLib);
+-      if (!architectures.includes('arm64') && architectures.includes('x86_64')) {
 -        argList = ['-x86_64', ...dyldArgs, path, ...argList];
 -        absPath = new FilePath('/usr/bin/arch');
 -      } else {
@@ -181,10 +185,10 @@ index 2555f39bb6..d4c1b9dd2c 100644
 +
 +    env['DYLD_INSERT_LIBRARIES'] = rLib.getAbsolutePath();
 +    env['DYLD_FALLBACK_LIBRARY_PATH'] = dyldFallbackLibraryPath;
-   }
  
-   const rsessionOptions = new LogOptions('rsession');
-@@ -664,21 +644,6 @@ export class SessionLauncher {
+     // settle the PATH the session starts with (see login-shell-path.ts).
+     // a terminal launch already carries a shell's PATH -- keep it, along
+@@ -767,18 +747,6 @@ export class SessionLauncher {
        }
      }
  
@@ -192,11 +196,8 @@ index 2555f39bb6..d4c1b9dd2c 100644
 -    // with the arm64 session binary (rsession-arm64) or with the x64 session binary (rsession)
 -    if (app.isPackaged && process.platform === 'darwin' && process.arch === 'arm64') {
 -      const rHome = getenv('R_HOME');
--      const rLibPath = `${rHome}/lib/libR.dylib`;
--      logger().logDebug(`$ /usr/bin/file "${rLibPath}"`);
--      const fileInfo = execSync(`/usr/bin/file "${rLibPath}"`, { encoding: 'utf-8' });
--      logger().logDebug(fileInfo);
--      if (fileInfo.indexOf('arm64') !== -1) {
+-      const rLib = new FilePath(rHome).completePath('lib/libR.dylib');
+-      if (libRArchitectures(rLib).includes('arm64')) {
 -        this.sessionPath = this.sessionPath.getParent().completeChildPath('rsession-arm64');
 -        logger().logDebug(`R is arm64; using ${this.sessionPath}`);
 -      } else {
diff --git a/pkgs/by-name/rs/rstudio/package.nix b/pkgs/by-name/rs/rstudio/package.nix
index 27d7cb9e3c78..94b1be2cc4ca 100644
--- a/pkgs/by-name/rs/rstudio/package.nix
+++ b/pkgs/by-name/rs/rstudio/package.nix
@@ -17,7 +17,7 @@
   git,
   jdk,
   makeWrapper,
-  nodejs,
+  nodejs_22,
   npmHooks,
   python3,
   xcbuild,
@@ -25,8 +25,9 @@
   yarnConfigHook,
   zip,
 
+  acl,
   boost191,
-  electron_42,
+  electron_43,
   fontconfig,
   gnumake,
   hunspellDicts,
@@ -45,7 +46,8 @@
 }:
 
 let
-  electron = electron_42;
+  nodejs = nodejs_22; # the lockfile doesn't work with nodejs_24 for some reason
+  electron = electron_43;
   boost = boost191;
 
   mathJax27Src = fetchzip {
@@ -69,9 +71,9 @@ let
     owner = "quarto-dev";
     repo = "quarto";
     # Note: rev should ideally be the last commit of the release/rstudio-[codename] branch
-    # Last updated: 2026-09-11 to release/rstudio-autumn-hawkbit branch
-    rev = "828ae28e53b796fb95a33bd7f3c7c109e0709649";
-    hash = "sha256-xkNCbGrMUSkPBSkMqjOz2jljw71TyPThUfd79XYM+WE=";
+    # Last updated: 2026-10-28 to release/rstudio-blue-mistflower branch
+    rev = "2d5a23d918079ce38f584a31b4639aa769379d64";
+    hash = "sha256-lN1QzCSM/KNBUIK4wJpOXJzpoUVJo1hVQMA4UUacPRY=";
   };
 
   hunspellDictionaries = lib.filter lib.isDerivation (lib.unique (lib.attrValues hunspellDicts));
@@ -99,13 +101,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rstudio";
-  version = "2026.09.0+174";
+  version = "2026.10.1+239";
 
   src = fetchFromGitHub {
     owner = "rstudio";
     repo = "rstudio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-67HT2JT0kPXqzCfcgtfRZZ/zM35ZWULb0ooCjagzr3w=";
+    hash = "sha256-uUqDvlBid7zbcXeNMHk9ARWJM3u3qbrXhwci/Z5e280=";
   };
 
   # sources fetched into _deps via cmake's FetchContent
@@ -171,6 +173,9 @@ stdenv.mkDerivation (finalAttrs: {
     soci
     sqlite.dev
   ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    acl
+  ]
   ++ lib.optionals (!server) [
     fontconfig
   ]
@@ -250,14 +255,15 @@ stdenv.mkDerivation (finalAttrs: {
     # Prevent Boost.URL linker error
     substituteInPlace src/cpp/CMakeLists.txt \
       --replace-fail 'C++17' 'C++20' \
-      --replace-fail 'c++17' 'c++20'
+      --replace-fail 'c++17' 'c++20' \
+      --replace-fail 'gnu++17' 'gnu++20'
     substituteInPlace cmake/compiler.cmake \
       --replace-fail 'CMAKE_CXX_STANDARD 17' 'CMAKE_CXX_STANDARD 20'
   '';
 
   yarnOfflineCache = fetchYarnDeps {
     src = quartoSrc;
-    hash = "sha256-4mPc2gNlXTvAWLdWViceTPk5lizKST7iBMZ42ZcrEZA=";
+    hash = "sha256-aBo6kh/+pzkKeg147ZsGC7BR9UQP36UwGPHS9LGW/wg=";
   };
 
   dontYarnInstallDeps = true; # will call manually in preConfigure
@@ -273,7 +279,7 @@ stdenv.mkDerivation (finalAttrs: {
     name = "rstudio-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src patches;
     postPatch = "cd ${finalAttrs.npmRoot}";
-    hash = "sha256-8tPmNqcte0Pxhxp/PSx6vaZihXMZvPHRBX4428H3N/Q=";
+    hash = "sha256-nH7hPnVePybM8kG0SJKfwHVZcMEM8CWf3dX+xlgz3b8=";
   };
 
   preConfigure = ''
@@ -311,7 +317,7 @@ stdenv.mkDerivation (finalAttrs: {
     # node used by cmake and node used for distribution
     # version in cmake/globals.cmake
     RSTUDIO_NODE_VERSION="22.22.2"
-    RSTUDIO_INSTALLED_NODE_VERSION="22.23.2"
+    RSTUDIO_INSTALLED_NODE_VERSION="24.21.0"
 
     mkdir -p dependencies/common/node
     ln -s ${nodejs} dependencies/common/node/$RSTUDIO_NODE_VERSION
