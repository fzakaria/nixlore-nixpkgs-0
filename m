From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] libretro.tic80: fix build
Date: Thu, 09 Oct 2025 11:41:55 +0000
Message-ID: <450251.patch.0f15b71d9710@nixpkgs.nixlore.dev>
In-Reply-To: <450251@nixpkgs.nixlore.dev>
References: <450251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450251/commits/0f15b71d9710b09348ffcb2b5ad9766325b918ec
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/libretro/cores/tic80.nix        | 28 ++++++++++++++-----
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/tic80.nix b/pkgs/applications/emulators/libretro/cores/tic80.nix
index 8799649b6653..08bf0bd95696 100644
--- a/pkgs/applications/emulators/libretro/cores/tic80.nix
+++ b/pkgs/applications/emulators/libretro/cores/tic80.nix
@@ -21,16 +21,30 @@ mkLibretroCore {
     cmake
     pkg-config
   ];
+
   makefile = "Makefile";
-  cmakeFlags = [
-    "-DBUILD_LIBRETRO=ON"
-    "-DBUILD_DEMO_CARTS=OFF"
-    "-DBUILD_PRO=OFF"
-    "-DBUILD_PLAYER=OFF"
-    "-DBUILD_SDL=OFF"
-    "-DBUILD_SOKOL=OFF"
+
+  cmakeFlags = with lib.strings; [
+    (cmakeBool "BUILD_LIBRETRO" true)
+    (cmakeBool "BUILD_DEMO_CARTS" false)
+    (cmakeBool "BUILD_PRO" false)
+    (cmakeBool "BUILD_PLAYER" false)
+    (cmakeBool "BUILD_SDL" false)
+    (cmakeBool "BUILD_SOKOL" false)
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
+
   preConfigure = "cd core";
+
   postBuild = "cd lib";
 
   meta = {
