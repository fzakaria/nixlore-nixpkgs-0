From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rstudio: try to fix build on darwin
Date: Wed, 28 Oct 2026 22:34:22 +0000
Message-ID: <580261.patch.fdaa1552bcee@nixpkgs.nixlore.dev>
In-Reply-To: <580261@nixpkgs.nixlore.dev>
References: <580261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580261/commits/fdaa1552bceef126dd596a092c560651963f8bfa
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rstudio/add-missing-header.patch | 12 ++++++++++++
 pkgs/by-name/rs/rstudio/fix-darwin.patch         | 16 ----------------
 pkgs/by-name/rs/rstudio/package.nix              | 13 +++++++++++--
 3 files changed, 23 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/by-name/rs/rstudio/add-missing-header.patch

diff --git a/pkgs/by-name/rs/rstudio/add-missing-header.patch b/pkgs/by-name/rs/rstudio/add-missing-header.patch
new file mode 100644
index 000000000000..990416be9eac
--- /dev/null
+++ b/pkgs/by-name/rs/rstudio/add-missing-header.patch
@@ -0,0 +1,12 @@
+diff --git a/src/cpp/session/include/session/SessionPackageProvidedExtension.hpp b/src/cpp/session/include/session/SessionPackageProvidedExtension.hpp
+index 204aafa..05122cf 100644
+--- a/src/cpp/session/include/session/SessionPackageProvidedExtension.hpp
++++ b/src/cpp/session/include/session/SessionPackageProvidedExtension.hpp
+@@ -20,6 +20,7 @@
+ #include <vector>
+ 
+ #include <shared_core/json/Json.hpp>
++#include <shared_core/FilePath.hpp>
+ 
+ #include <boost/function.hpp>
+ #include <boost/noncopyable.hpp>
diff --git a/pkgs/by-name/rs/rstudio/fix-darwin.patch b/pkgs/by-name/rs/rstudio/fix-darwin.patch
index 1a1bfbc841be..fef8bcc60c17 100644
--- a/pkgs/by-name/rs/rstudio/fix-darwin.patch
+++ b/pkgs/by-name/rs/rstudio/fix-darwin.patch
@@ -77,22 +77,6 @@ index 1c77171..53f5585 100644
        find_library(SOCI_CORE_LIB NAMES "libsoci_core.a" "soci_core" REQUIRED)
        find_library(SOCI_SQLITE_LIB NAMES "libsoci_sqlite3.a" "soci_sqlite3" REQUIRED)
        if(RSTUDIO_PRO_BUILD)
-diff --git a/src/cpp/session/postback/CMakeLists.txt b/src/cpp/session/postback/CMakeLists.txt
-index 67a462e..ba0d132 100644
---- a/src/cpp/session/postback/CMakeLists.txt
-+++ b/src/cpp/session/postback/CMakeLists.txt
-@@ -51,9 +51,9 @@ add_stripped_executable(rpostback ${POSTBACK_SOURCE_FILES} ${POSTBACK_HEADER_FIL
- 
- # set link dependencies
- if (RSTUDIO_SERVER)
--   target_link_libraries(rpostback rstudio-server-core)
-+   target_link_libraries(rpostback rstudio-server-core ${FOUNDATION_LIBRARY})
- else()
--   target_link_libraries(rpostback rstudio-core)
-+   target_link_libraries(rpostback rstudio-core ${FOUNDATION_LIBRARY})
- endif()
- 
- # configure postback scripts
 diff --git a/src/node/CMakeNodeTools.txt b/src/node/CMakeNodeTools.txt
 index 54b39d4..09d27b3 100644
 --- a/src/node/CMakeNodeTools.txt
diff --git a/pkgs/by-name/rs/rstudio/package.nix b/pkgs/by-name/rs/rstudio/package.nix
index fe2def50faf0..b25fb99f8fb3 100644
--- a/pkgs/by-name/rs/rstudio/package.nix
+++ b/pkgs/by-name/rs/rstudio/package.nix
@@ -211,8 +211,14 @@ stdenv.mkDerivation (finalAttrs: {
     # electron-forge's console output is squeezed into one narrow column if unset
     CI = "1";
 
-    # on Darwin, cmake uses find_library to locate R instead of using the PATH
-    NIX_LDFLAGS = "-L${R}/lib/R/lib";
+    NIX_LDFLAGS = toString (
+      lib.optionals stdenv.hostPlatform.isDarwin [
+        # on Darwin, cmake uses find_library to locate R instead of using the PATH
+        "-L${R}/lib/R/lib"
+        # The build fails without this due to undefined symbol "_OBJC_CLASS_$_NSNumber"
+        "-framework Foundation"
+      ]
+    );
 
     RSTUDIO_VERSION_MAJOR = lib.versions.major finalAttrs.version;
     RSTUDIO_VERSION_MINOR = lib.versions.minor finalAttrs.version;
@@ -233,6 +239,9 @@ stdenv.mkDerivation (finalAttrs: {
     ./dont-yarn-install.patch
     ./dont-npm-ci.patch
     ./fix-darwin.patch
+
+    # seems to only cause an issue on Darwin (maybe clang-only issue?)
+    ./add-missing-header.patch
   ];
 
   postPatch = ''
