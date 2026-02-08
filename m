From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/24] lastools: rename from LAStools
Date: Sun, 08 Feb 2026 11:06:44 +0000
Message-ID: <488280.patch.a16f07613a0d@nixpkgs.nixlore.dev>
In-Reply-To: <488280@nixpkgs.nixlore.dev>
References: <488280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488280/commits/a16f07613a0de7c41e3a7cd73926003d57fb1f79
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename to lowercase to fit package naming conventions
---
 pkgs/by-name/la/LAStools/drop-64-suffix.patch | 10 -----
 pkgs/by-name/la/LAStools/package.nix          | 41 -------------------
 pkgs/by-name/la/lastools/drop-64-suffix.patch | 10 +++++
 pkgs/by-name/la/lastools/package.nix          | 41 +++++++++++++++++++
 .../python-modules/cgal/default.nix           |  4 +-
 pkgs/top-level/aliases.nix                    |  1 +
 6 files changed, 54 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/by-name/la/LAStools/drop-64-suffix.patch
 delete mode 100644 pkgs/by-name/la/LAStools/package.nix
 create mode 100644 pkgs/by-name/la/lastools/drop-64-suffix.patch
 create mode 100644 pkgs/by-name/la/lastools/package.nix

diff --git a/pkgs/by-name/la/LAStools/drop-64-suffix.patch b/pkgs/by-name/la/LAStools/drop-64-suffix.patch
deleted file mode 100644
index ef065fc61be2..000000000000
--- a/pkgs/by-name/la/LAStools/drop-64-suffix.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/src/CMakeLists.txt
-+++ b/src/CMakeLists.txt
-@@ -40,6 +41,6 @@
-   set_property(TARGET ${TARGET} PROPERTY CXX_STANDARD 17)
-   target_link_libraries(${TARGET} LASlib ${CMAKE_DL_LIBS})
-   set_target_properties(${TARGET} PROPERTIES RUNTIME_OUTPUT_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/../bin64)
--  set_target_properties(${TARGET} PROPERTIES OUTPUT_NAME ${TARGET}64)
-+  set_target_properties(${TARGET} PROPERTIES OUTPUT_NAME ${TARGET})
-   install(TARGETS ${TARGET} RUNTIME DESTINATION bin)
- endforeach(TARGET)
diff --git a/pkgs/by-name/la/LAStools/package.nix b/pkgs/by-name/la/LAStools/package.nix
deleted file mode 100644
index 35da3703adb5..000000000000
--- a/pkgs/by-name/la/LAStools/package.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "LAStools";
-  version = "2.0.4";
-
-  src = fetchFromGitHub {
-    owner = "LAStools";
-    repo = "LAStools";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-ow7zcvkenJ2j+tj2TxuEtK0dQEwzUtJ9f0wzt5/qimM=";
-  };
-
-  patches = [
-    ./drop-64-suffix.patch # necessary to prevent '64' from being appended to the names of the executables
-  ];
-
-  hardeningDisable = [
-    "format"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isAarch64 "-Wno-narrowing";
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  meta = {
-    description = "Software for rapid LiDAR processing";
-    homepage = "http://lastools.org/";
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ stephenwithph ];
-    teams = [ lib.teams.geospatial ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/la/lastools/drop-64-suffix.patch b/pkgs/by-name/la/lastools/drop-64-suffix.patch
new file mode 100644
index 000000000000..ef065fc61be2
--- /dev/null
+++ b/pkgs/by-name/la/lastools/drop-64-suffix.patch
@@ -0,0 +1,10 @@
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -40,6 +41,6 @@
+   set_property(TARGET ${TARGET} PROPERTY CXX_STANDARD 17)
+   target_link_libraries(${TARGET} LASlib ${CMAKE_DL_LIBS})
+   set_target_properties(${TARGET} PROPERTIES RUNTIME_OUTPUT_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/../bin64)
+-  set_target_properties(${TARGET} PROPERTIES OUTPUT_NAME ${TARGET}64)
++  set_target_properties(${TARGET} PROPERTIES OUTPUT_NAME ${TARGET})
+   install(TARGETS ${TARGET} RUNTIME DESTINATION bin)
+ endforeach(TARGET)
diff --git a/pkgs/by-name/la/lastools/package.nix b/pkgs/by-name/la/lastools/package.nix
new file mode 100644
index 000000000000..e66f3144d4e2
--- /dev/null
+++ b/pkgs/by-name/la/lastools/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lastools";
+  version = "2.0.4";
+
+  src = fetchFromGitHub {
+    owner = "LAStools";
+    repo = "LAStools";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ow7zcvkenJ2j+tj2TxuEtK0dQEwzUtJ9f0wzt5/qimM=";
+  };
+
+  patches = [
+    ./drop-64-suffix.patch # necessary to prevent '64' from being appended to the names of the executables
+  ];
+
+  hardeningDisable = [
+    "format"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isAarch64 "-Wno-narrowing";
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    description = "Software for rapid LiDAR processing";
+    homepage = "http://lastools.org/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ stephenwithph ];
+    teams = [ lib.teams.geospatial ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/python-modules/cgal/default.nix b/pkgs/development/python-modules/cgal/default.nix
index cc34575d0018..127651984f31 100644
--- a/pkgs/development/python-modules/cgal/default.nix
+++ b/pkgs/development/python-modules/cgal/default.nix
@@ -11,7 +11,7 @@
   cmake,
   gmp,
   onetbb,
-  LAStools,
+  lastools,
   eigen,
   mpfr,
   numpy,
@@ -60,7 +60,7 @@ buildPythonPackage rec {
     eigen
   ]
   ++ lib.optionals withLAS [
-    LAStools
+    lastools
   ];
 
   dependencies = [
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5055fc9d8640..e0d0acc82221 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -986,6 +986,7 @@ mapAliases {
   lanzaboote-tool = throw "lanzaboote-tool has been removed due to lack of integration maintenance with nixpkgs. Consider using the Nix expressions provided by https://github.com/nix-community/lanzaboote"; # Added 2025-07-23
   larynx = throw "'larynx' has been renamed to/replaced by 'piper-tts'"; # Converted to throw 2025-10-27
   lash = throw "'lash' has been removed, as it is unmaintained upstream"; # Added 2026-01-02
+  LAStools = lastools; # Added 2026-02-08
   LASzip2 = throw "'LASzip2' has been renamed to/replaced by 'laszip_2'"; # Converted to throw 2025-10-27
   LASzip = throw "'LASzip' has been renamed to/replaced by 'laszip'"; # Converted to throw 2025-10-27
   latinmodern-math = throw "'latinmodern-math' has been renamed to/replaced by 'lmmath'"; # Converted to throw 2025-10-27
