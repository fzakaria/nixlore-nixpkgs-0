From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] libretro.citra: fix build
Date: Thu, 09 Oct 2025 11:41:56 +0000
Message-ID: <450251.patch.c21b6787afc3@nixpkgs.nixlore.dev>
In-Reply-To: <450251@nixpkgs.nixlore.dev>
References: <450251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450251/commits/c21b6787afc3ea50b041b9b11f14c83d8bcbd060
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/libretro/cores/citra.nix        | 32 ++++++++++++-------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/citra.nix b/pkgs/applications/emulators/libretro/cores/citra.nix
index 2b65552f8e2a..4bde590895c9 100644
--- a/pkgs/applications/emulators/libretro/cores/citra.nix
+++ b/pkgs/applications/emulators/libretro/cores/citra.nix
@@ -30,17 +30,27 @@ mkLibretroCore {
   extraNativeBuildInputs = [ cmake ];
 
   # https://github.com/libretro/citra/blob/a31aff7e1a3a66f525b9ea61633d2c5e5b0c8b31/.gitlab-ci.yml#L6
-  cmakeFlags = [
-    (lib.cmakeBool "ENABLE_TESTS" false)
-    (lib.cmakeBool "ENABLE_DEDICATED_ROOM" false)
-    (lib.cmakeBool "ENABLE_SDL2" false)
-    (lib.cmakeBool "ENABLE_QT" false)
-    (lib.cmakeBool "ENABLE_WEB_SERVICE" false)
-    (lib.cmakeBool "ENABLE_SCRIPTING" false)
-    (lib.cmakeBool "ENABLE_OPENAL" false)
-    (lib.cmakeBool "ENABLE_LIBUSB" false)
-    (lib.cmakeBool "CITRA_ENABLE_BUNDLE_TARGET" false)
-    (lib.cmakeBool "CITRA_WARNINGS_AS_ERRORS" false)
+  cmakeFlags = with lib.strings; [
+    (cmakeBool "ENABLE_TESTS" false)
+    (cmakeBool "ENABLE_DEDICATED_ROOM" false)
+    (cmakeBool "ENABLE_SDL2" false)
+    (cmakeBool "ENABLE_QT" false)
+    (cmakeBool "ENABLE_WEB_SERVICE" false)
+    (cmakeBool "ENABLE_SCRIPTING" false)
+    (cmakeBool "ENABLE_OPENAL" false)
+    (cmakeBool "ENABLE_LIBUSB" false)
+    (cmakeBool "CITRA_ENABLE_BUNDLE_TARGET" false)
+    (cmakeBool "CITRA_WARNINGS_AS_ERRORS" false)
+    # Workaround the following error:
+    # > CMake Error at 3rdparty/libzip/libzip/CMakeLists.txt:1 (cmake_minimum_required):
+    # > Compatibility with CMake < 3.5 has been removed from CMake.
+    #
+    # > Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
+    # > to tell CMake that the project requires at least <min> but has been updated
+    # > to work with policies introduced by <max> or earlier.
+    #
+    # > Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
+    (cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
   ];
 
   meta = {
