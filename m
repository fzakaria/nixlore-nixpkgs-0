From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libretro.pcsx2: refactor by using cmakeFlags
Date: Tue, 07 Oct 2025 10:11:30 +0000
Message-ID: <449450.patch.3df179fbb0a0@nixpkgs.nixlore.dev>
In-Reply-To: <449450@nixpkgs.nixlore.dev>
References: <449450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449450/commits/3df179fbb0a037618b91566790b29c9abc0159e5
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/libretro/cores/pcsx2.nix        | 34 ++++++++-----------
 1 file changed, 14 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/pcsx2.nix b/pkgs/applications/emulators/libretro/cores/pcsx2.nix
index 10505a7f4207..ad08ff019a4e 100644
--- a/pkgs/applications/emulators/libretro/cores/pcsx2.nix
+++ b/pkgs/applications/emulators/libretro/cores/pcsx2.nix
@@ -33,26 +33,20 @@ mkLibretroCore {
     xz
   ];
 
-  # CMake Error at 3rdparty/libzip/libzip/CMakeLists.txt:1 (cmake_minimum_required):
-  # Compatibility with CMake < 3.5 has been removed from CMake.
-  #
-  # Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
-  # to tell CMake that the project requires at least <min> but has been updated
-  # to work with policies introduced by <max> or earlier.
-  #
-  # Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
-  cmakeFlags = [
-    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
-  ];
-
-  # libretro/ps2 needs at least those flags to compile, and probably doesn't
-  # work on x86_64-v1
-  # https://github.com/libretro/ps2/blob/397b8f54b92aeffd2dd502c2c9b601305fb1de9d/cmake/BuildParameters.cmake#L101
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-msse"
-    "-msse2"
-    "-msse4.1"
-    "-mfxsr"
+  cmakeFlags = with lib.strings; [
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
+    # Explicitly set ARCH_FLAG to avoid -march=native
+    # https://github.com/libretro/ps2/blob/9485a53fa5aa2bff17e04518116107f81a8c82e3/cmake/BuildParameters.cmake#L106-L117
+    (cmakeFeature "ARCH_FLAG" "-msse4.1")
   ];
 
   makefile = "Makefile";
