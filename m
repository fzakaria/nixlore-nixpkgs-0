From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libretro.pcsx2: fix build
Date: Tue, 07 Oct 2025 10:11:28 +0000
Message-ID: <449450.patch.d68e2d795c84@nixpkgs.nixlore.dev>
In-Reply-To: <449450@nixpkgs.nixlore.dev>
References: <449450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449450/commits/d68e2d795c847d9c8d5aaf5f91a6f52add111488
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/pcsx2.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/applications/emulators/libretro/cores/pcsx2.nix b/pkgs/applications/emulators/libretro/cores/pcsx2.nix
index e518f9049e51..b5640a856e04 100644
--- a/pkgs/applications/emulators/libretro/cores/pcsx2.nix
+++ b/pkgs/applications/emulators/libretro/cores/pcsx2.nix
@@ -33,6 +33,18 @@ mkLibretroCore {
     xz
   ];
 
+  # CMake Error at 3rdparty/libzip/libzip/CMakeLists.txt:1 (cmake_minimum_required):
+  # Compatibility with CMake < 3.5 has been removed from CMake.
+  #
+  # Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
+  # to tell CMake that the project requires at least <min> but has been updated
+  # to work with policies introduced by <max> or earlier.
+  #
+  # Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
+  cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
+
   # libretro/ps2 needs at least those flags to compile, and probably doesn't
   # work on x86_64-v1
   # https://github.com/libretro/ps2/blob/397b8f54b92aeffd2dd502c2c9b601305fb1de9d/cmake/BuildParameters.cmake#L101
