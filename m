From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waifu2x-converter-cpp: drop
Date: Sun, 20 Sep 2026 20:15:59 +0000
Message-ID: <565330.patch.49d72811b3ba@nixpkgs.nixlore.dev>
In-Reply-To: <565330@nixpkgs.nixlore.dev>
References: <565330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565330/commits/49d72811b3ba8a925eb06d788cb9aeb573ae300d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unmaintained upstream and archived since 2022

Uses `cudatoolkit` as well

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../wa/waifu2x-converter-cpp/package.nix      | 62 -------------------
 .../waifu2x_darwin_build.diff                 | 15 -----
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 77 deletions(-)
 delete mode 100644 pkgs/by-name/wa/waifu2x-converter-cpp/package.nix
 delete mode 100644 pkgs/by-name/wa/waifu2x-converter-cpp/waifu2x_darwin_build.diff

diff --git a/pkgs/by-name/wa/waifu2x-converter-cpp/package.nix b/pkgs/by-name/wa/waifu2x-converter-cpp/package.nix
deleted file mode 100644
index 223a6a343e36..000000000000
--- a/pkgs/by-name/wa/waifu2x-converter-cpp/package.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  cmake,
-  fetchFromGitHub,
-  makeWrapper,
-  opencv4,
-  lib,
-  stdenv,
-  ocl-icd,
-  opencl-headers,
-  config,
-  cudaSupport ? config.cudaSupport,
-  cudatoolkit ? null,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "waifu2x-converter-cpp";
-  version = "5.3.4";
-
-  src = fetchFromGitHub {
-    owner = "DeadSix27";
-    repo = "waifu2x-converter-cpp";
-    rev = "v${finalAttrs.version}";
-    sha256 = "0rv8bnyxz89za6gwk9gmdbaf3j7c1j52mip7h81rir288j35m84x";
-  };
-
-  patches = [
-    # Remove the hard-coded compiler on Darwin and use the one in stdenv.
-    ./waifu2x_darwin_build.diff
-  ];
-
-  buildInputs = [
-    opencv4
-  ]
-  ++ lib.optional cudaSupport cudatoolkit
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    ocl-icd
-    opencl-headers
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    makeWrapper
-  ];
-
-  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    wrapProgram $out/bin/waifu2x-converter-cpp --prefix LD_LIBRARY_PATH : "${ocl-icd}/lib"
-  '';
-
-  cmakeFlags = [
-    # file RPATH_CHANGE could not write new RPATH
-    "-DCMAKE_SKIP_BUILD_RPATH=ON"
-  ];
-
-  meta = {
-    description = "Improved fork of Waifu2X C++ using OpenCL and OpenCV";
-    homepage = "https://github.com/DeadSix27/waifu2x-converter-cpp";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.xzfc ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    mainProgram = "waifu2x-converter-cpp";
-  };
-})
diff --git a/pkgs/by-name/wa/waifu2x-converter-cpp/waifu2x_darwin_build.diff b/pkgs/by-name/wa/waifu2x-converter-cpp/waifu2x_darwin_build.diff
deleted file mode 100644
index 2a6a83c5ee80..000000000000
--- a/pkgs/by-name/wa/waifu2x-converter-cpp/waifu2x_darwin_build.diff
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 8b728b5..dedf8b6 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -71,10 +71,6 @@ message(STATUS "System is: ${CMAKE_SYSTEM_NAME} (${LOCAL_SYS_TYPE})")
- 
- ### Get binary paths for APPLE users
- if(APPLE AND CMAKE_CXX_COMPILER_ID MATCHES "^(Apple)?Clang$")
--	set(CMAKE_C_COMPILER "/usr/local/opt/llvm/bin/clang")
--	set(CMAKE_CXX_COMPILER "/usr/local/opt/llvm/bin/clang++")
--	set(CMAKE_EXE_LINKER_FLAGS "-L/usr/local/opt/llvm/lib -Wl,-rpath,/usr/local/opt/llvm/lib")
--	set(CMAKE_SHARED_LINKER_FLAGS "-L/usr/local/opt/llvm/lib -Wl,-rpath,/usr/local/opt/llvm/lib")
- 	if (CMAKE_CXX_COMPILER_VERSION VERSION_LESS 9.0)
- 		set(FILE_SYSTEM_LIB "c++fs")
- 	endif()
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0883a7a1f769..dd7ebfa8047d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2669,6 +2669,7 @@ mapAliases {
   vtkWithQt5 = throw "'vtkWithQt5' has been removed. Consider using 'vtkWithQt6' instead."; # Added 2025-09-06
   vwm = throw "'vwm' was removed as it is broken and not maintained upstream"; # Added 2025-05-17
   w_scan = throw "'w_scan' has been removed due to lack of upstream maintenance"; # Added 2025-08-29
+  waifu2x-converter-cpp = throw "'waifu2x-converter-cpp' has been removed as it is unmaintained upstream"; # Added 2026-09-20
   waitron = throw "'waitron' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
   wakatime = throw "'wakatime' has been renamed to/replaced by 'wakatime-cli'"; # Converted to throw 2025-10-27
   waon = throw "'waon' has been removed as it was unmaintained upstream and depended on the deprecated GTK 2 engine"; # Added 2026-08-13
