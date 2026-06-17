From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] digikam: 9.0.0 -> 9.1.0
Date: Wed, 17 Jun 2026 02:20:21 +0000
Message-ID: <532521.patch.761b67dd869d@nixpkgs.nixlore.dev>
In-Reply-To: <532521@nixpkgs.nixlore.dev>
References: <532521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532521/commits/761b67dd869d9828daf622756d24f9d1c050f14e
X-GitHub-Login: lebensterben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://invent.kde.org/graphics/digikam/-/blob/v9.1.0/NEWS

Incorporate the new `BUILD_TESTING` option such that tests are build
when doCheck is enabled.

(cherry picked from commit 3bf742ccb0336447c15e1bb6fddf882ff89afff9)
---
 pkgs/by-name/di/digikam/disable-tests-download.patch | 9 +++++----
 pkgs/by-name/di/digikam/package.nix                  | 5 +++--
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/di/digikam/disable-tests-download.patch b/pkgs/by-name/di/digikam/disable-tests-download.patch
index 7ec21b52eb4e..0b6b04f656cc 100644
--- a/pkgs/by-name/di/digikam/disable-tests-download.patch
+++ b/pkgs/by-name/di/digikam/disable-tests-download.patch
@@ -1,15 +1,16 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 43636fa9b9...e8da76c480 100644
+index f0dbdd9aa5..368d481fd8 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -208,10 +208,6 @@
+@@ -237,11 +237,6 @@ if(BUILD_TESTING)
      # For CI runners to run tests, the following custom target serves to perform the download automatically.
      # If the directory "test-data" has already been created, the target becomes a "no-op".
      #
--    add_custom_command(OUTPUT ${CMAKE_SOURCE_DIR}/test-data 
+-    add_custom_command(OUTPUT  ${CMAKE_SOURCE_DIR}/test-data
 -                       COMMENT "Checkout unit-test data repository. Please wait..."
 -                       COMMAND git
--                       ARGS clone https://invent.kde.org/graphics/digikam-test-data.git ${CMAKE_SOURCE_DIR}/test-data)
+-                       ARGS    clone https://invent.kde.org/graphics/digikam-test-data.git ${CMAKE_SOURCE_DIR}/test-data
+-    )
      add_custom_target(test-data ALL DEPENDS ${CMAKE_SOURCE_DIR}/test-data)
  
  endif()
diff --git a/pkgs/by-name/di/digikam/package.nix b/pkgs/by-name/di/digikam/package.nix
index 0f7c3f08fb19..afd443d51184 100644
--- a/pkgs/by-name/di/digikam/package.nix
+++ b/pkgs/by-name/di/digikam/package.nix
@@ -63,14 +63,14 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "digikam";
-  version = "9.0.0";
+  version = "9.1.0";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "graphics";
     repo = "digikam";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zYOtTL4qEjXa/ZYlDIvneziYBXq4tIiVjRsrSJMaS0k=";
+    hash = "sha256-rrAqHSG7AsyG8DM0zYfyuGyu6jI/ZDmSYco91nhdmhQ=";
   };
 
   patches = [
@@ -169,6 +169,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_WITH_QT6" true)
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
     (lib.cmakeBool "ENABLE_KFILEMETADATASUPPORT" true)
     #(lib.cmakeBool "ENABLE_AKONADICONTACTSUPPORT" true)
     (lib.cmakeBool "ENABLE_MEDIAPLAYER" true)
