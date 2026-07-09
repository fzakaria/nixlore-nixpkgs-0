From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jasp-desktop: 0.97.1 -> 0.98.1
Date: Thu, 09 Jul 2026 19:33:51 +0000
Message-ID: <540095.patch.8fba2eea1e88@nixpkgs.nixlore.dev>
In-Reply-To: <540095@nixpkgs.nixlore.dev>
References: <540095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540095/commits/8fba2eea1e8852b72b0e10bd49c0e97518449170
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ja/jasp-desktop/disable-module-install-logic.patch    | 8 ++++----
 pkgs/by-name/ja/jasp-desktop/module-info.json             | 6 +++---
 pkgs/by-name/ja/jasp-desktop/package.nix                  | 7 +++----
 3 files changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ja/jasp-desktop/disable-module-install-logic.patch b/pkgs/by-name/ja/jasp-desktop/disable-module-install-logic.patch
index 327e6b49f158..9980b9c74aef 100644
--- a/pkgs/by-name/ja/jasp-desktop/disable-module-install-logic.patch
+++ b/pkgs/by-name/ja/jasp-desktop/disable-module-install-logic.patch
@@ -1,5 +1,5 @@
 diff --git a/Tools/CMake/Install.cmake b/Tools/CMake/Install.cmake
-index edd96b0..1fbdb3c 100644
+index a3ed1f3..a564046 100644
 --- a/Tools/CMake/Install.cmake
 +++ b/Tools/CMake/Install.cmake
 @@ -229,24 +229,10 @@ if(LINUX)
@@ -20,10 +20,10 @@ index edd96b0..1fbdb3c 100644
 -  #install(DIRECTORY ${MODULES_RENV_ROOT_PATH}/
 -  #        DESTINATION ${JASP_INSTALL_PREFIX}/lib64/renv-root)
 -
--if(NOT FLATPAK_USED) #because flatpak already puts renv-cache in /app/lib64 anyway
--  install(DIRECTORY ${MODULES_RENV_CACHE_PATH}/
+-  if(NOT FLATPAK_USED) #because flatpak already puts renv-cache in /app/lib64 anyway
+-    install(DIRECTORY ${MODULES_RENV_CACHE_PATH}/
 -          DESTINATION ${JASP_INSTALL_PREFIX}/lib64/renv-cache)
--endif()
+-  endif()
  
    #Flatpak wrapper that sets some environment variables that JASP needs
    install(PROGRAMS ${CMAKE_SOURCE_DIR}/Tools/flatpak/org.jaspstats.JASP
diff --git a/pkgs/by-name/ja/jasp-desktop/module-info.json b/pkgs/by-name/ja/jasp-desktop/module-info.json
index 345fe5ed49f0..aa541e0e8cb9 100644
--- a/pkgs/by-name/ja/jasp-desktop/module-info.json
+++ b/pkgs/by-name/ja/jasp-desktop/module-info.json
@@ -97,9 +97,9 @@
   },
   "jaspLearnBayes": {
     "pname": "jaspLearnBayes",
-    "version": "0.95.5-release.12",
-    "tag": "0.95.5-release.12_R-4-5-2_Release",
-    "hash": "sha256-zqMcWFML/iexmegMtGWCe/OCGqwmWW98/XZfKVs6N8w="
+    "version": "0.96.5-release.0",
+    "tag": "0.96.5-release.0_R-4-5-2_Release",
+    "hash": "sha256-TdlwB2TV+YNj4Uwf4rNSIw/OtKQHEbrFKv1t2RioTmI="
   },
   "jaspLearnStats": {
     "pname": "jaspLearnStats",
diff --git a/pkgs/by-name/ja/jasp-desktop/package.nix b/pkgs/by-name/ja/jasp-desktop/package.nix
index 788de539ffd8..bff37a1d5bd9 100644
--- a/pkgs/by-name/ja/jasp-desktop/package.nix
+++ b/pkgs/by-name/ja/jasp-desktop/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jasp-desktop";
-  version = "0.97.1";
+  version = "0.98.1";
   src = fetchFromGitHub {
     owner = "jasp-stats";
     repo = "jasp-desktop";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-4K6ReOJJF8Pt/RdNSp2ZVH/d64ZMCFlX1RIXDAWWWBE=";
+    hash = "sha256-73RxbWVa03V6MdcW9k4Hv8EBsSNw0Feg91SioWLgC5U=";
   };
 
   patches = [
@@ -68,8 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtbase
     qt6.qtdeclarative
     qt6.qtwebengine
-    qt6.qtsvg
-    qt6.qt5compat
+    qt6.qthttpserver
   ];
 
   # needed so that the linker can find libRInside.so
