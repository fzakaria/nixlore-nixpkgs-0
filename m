From: "Gravydigger" <mail@gravydigger.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] hailort_4: init at 4.24.0
Date: Sat, 21 Nov 2026 04:46:17 +0000
Message-ID: <591153.patch.3089fe5c0194@nixpkgs.nixlore.dev>
In-Reply-To: <591153@nixpkgs.nixlore.dev>
References: <591153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591153/commits/3089fe5c0194da1697dcefbfd87f7461fabe0917
X-GitHub-Login: Gravydigger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ha/hailort_4/drop-cli11-completions.patch       | 10 +++++++++-
 pkgs/by-name/ha/hailort_4/package.nix               | 13 ++++++++-----
 pkgs/by-name/ha/hailort_4/system-deps.patch         | 11 +++++------
 3 files changed, 22 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ha/hailort_4/drop-cli11-completions.patch b/pkgs/by-name/ha/hailort_4/drop-cli11-completions.patch
index ac7206c79997..6f5bdb7ae0c8 100644
--- a/pkgs/by-name/ha/hailort_4/drop-cli11-completions.patch
+++ b/pkgs/by-name/ha/hailort_4/drop-cli11-completions.patch
@@ -2,7 +2,15 @@ diff --git a/hailort/hailortcli/CMakeLists.txt b/hailort/hailortcli/CMakeLists.t
 index 59b2f89..5eedd3e 100644
 --- a/hailort/hailortcli/CMakeLists.txt
 +++ b/hailort/hailortcli/CMakeLists.txt
-@@ -93,4 +93,3 @@ install(TARGETS hailortcli
+@@ -4,6 +4,7 @@ include(GNUInstallDirs)
+ include(${HAILO_EXTERNALS_CMAKE_SCRIPTS}/cli11.cmake)
+ include(${HAILO_EXTERNALS_CMAKE_SCRIPTS}/json.cmake)
+ include(${HAILO_EXTERNALS_CMAKE_SCRIPTS}/dotwriter.cmake)
++include(${HAILO_EXTERNALS_CMAKE_SCRIPTS}/eigen.cmake)
+ 
+ set(HAILORTCLI_CPP_FILES
+     hailortcli.cpp
+@@ -93,4 +94,3 @@ install(TARGETS hailortcli
     RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
     CONFIGURATIONS Release
  )
diff --git a/pkgs/by-name/ha/hailort_4/package.nix b/pkgs/by-name/ha/hailort_4/package.nix
index e41d2cd0b91e..71e585954eb4 100644
--- a/pkgs/by-name/ha/hailort_4/package.nix
+++ b/pkgs/by-name/ha/hailort_4/package.nix
@@ -20,8 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "4.24.0";
   strictDeps = true;
 
-  src = /tmp/hailort;
-  asrc = fetchFromGitHub {
+  src = fetchFromGitHub {
     owner = "hailo-ai";
     repo = "hailort";
     tag = "v${finalAttrs.version}";
@@ -71,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru.updateScript = nix-update-script {
-    extraArgs = ["--version-regex '^4\\..*$'"];
+    extraArgs = [ "--version-regex '^4\\..*$'" ];
   };
 
   __structuredAttrs = true;
@@ -79,12 +78,16 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "An open source light-weight and high performance inference framework for Hailo devices";
     homepage = "https://github.com/hailo-ai/hailort";
-    license = with lib.licenses;
+    license =
+      with lib.licenses;
       AND [
         mit # libhailort, pyhailort, hailortcli
         lgpl21Plus # hailonet gstreamer plugin
       ];
-    maintainers = with lib.maintainers; [hexa];
+    maintainers = with lib.maintainers; [
+      hexa
+      gravydigger
+    ];
     mainProgram = "hailort";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/ha/hailort_4/system-deps.patch b/pkgs/by-name/ha/hailort_4/system-deps.patch
index 76b1c359f41f..9b1241b30690 100644
--- a/pkgs/by-name/ha/hailort_4/system-deps.patch
+++ b/pkgs/by-name/ha/hailort_4/system-deps.patch
@@ -56,16 +56,15 @@ index 5ee8da9..10ee202 100644
 -    if (NOT HAILO_EXTERNALS_EXCLUDE_TARGETS)
 -        add_subdirectory(${dotwriter_SOURCE_DIR} ${dotwriter_BINARY_DIR} EXCLUDE_FROM_ALL)
 -    endif()
--endif()
-\ No newline at end of file
-+if(NOT TARGET dotwriter)
-+    add_library(dotwriter STATIC IMPORTED GLOBAL)
++if(NOT TARGET DotWriter)
++    add_library(DotWriter STATIC IMPORTED GLOBAL)
 +
-+    set_target_properties(dotwriter PROPERTIES
++    set_target_properties(DotWriter PROPERTIES
 +        IMPORTED_LOCATION "${DOTWRITER_LIBRARY}"
 +        INTERFACE_INCLUDE_DIRECTORIES "${DOTWRITER_INCLUDE_DIR}"
 +    )
-+endif()
+ endif()
+\ No newline at end of file
 diff --git a/hailort/cmake/external/eigen.cmake b/hailort/cmake/external/eigen.cmake
 index 1bb1f66..773a5c2 100644
 --- a/hailort/cmake/external/eigen.cmake
