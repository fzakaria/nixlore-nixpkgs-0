From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] etterna: 0.74.4 -> 0.75.1
Date: Thu, 10 Dec 2026 17:36:04 +0000
Message-ID: <600436.patch.51189acfec50@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/51189acfec502c011a642a6e999f445c7fc3ca0d
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../0001-Add-aarch64-linux-support.patch      | 61 -------------------
 .../et/etterna/0002-replays-dir-fix.patch     | 31 +++++-----
 pkgs/by-name/et/etterna/package.nix           | 42 ++++++++++---
 3 files changed, 49 insertions(+), 85 deletions(-)
 delete mode 100644 pkgs/by-name/et/etterna/0001-Add-aarch64-linux-support.patch

diff --git a/pkgs/by-name/et/etterna/0001-Add-aarch64-linux-support.patch b/pkgs/by-name/et/etterna/0001-Add-aarch64-linux-support.patch
deleted file mode 100644
index 33b94e5a6977..000000000000
--- a/pkgs/by-name/et/etterna/0001-Add-aarch64-linux-support.patch
+++ /dev/null
@@ -1,61 +0,0 @@
-From 778cb2ed0d56614fd06d2129398799e46ff51720 Mon Sep 17 00:00:00 2001
-From: Marcin Serwin <marcin@serwin.dev>
-Date: Mon, 3 Nov 2025 22:25:10 +0100
-Subject: [PATCH] Add aarch64-linux support
-
-Signed-off-by: Marcin Serwin <marcin@serwin.dev>
----
- src/Etterna/Models/Misc/StageStats.cpp | 23 +++++++++++++++++++++--
- 1 file changed, 21 insertions(+), 2 deletions(-)
-
-diff --git a/src/Etterna/Models/Misc/StageStats.cpp b/src/Etterna/Models/Misc/StageStats.cpp
-index 0c70cf25ae..671717505d 100644
---- a/src/Etterna/Models/Misc/StageStats.cpp
-+++ b/src/Etterna/Models/Misc/StageStats.cpp
-@@ -19,8 +19,9 @@
- #include "Etterna/Singletons/GameManager.h"
- #include "Etterna/Models/NoteData/NoteDataUtil.h"
- 
--#if !( defined(_WIN32) || defined(__APPLE__))
--	#include <cpuid.h> //We only use cpuid.h on Linux :)
-+#if !( defined(_WIN32) || defined(__APPLE__)) \
-+    && (defined(__x86_64__) || defined(__i386__))
-+	#include <cpuid.h> //We only use cpuid.h on x86 Linux :)
- #endif
- 
- #ifdef _WIN32
-@@ -236,6 +237,8 @@ getCpuHash()
- 
- #else  // !DARWIN
- 
-+#if defined(__x86_64__) || defined(__i386__)
-+
- uint16_t
- getCpuHash()
- {
-@@ -248,6 +251,22 @@ getCpuHash()
- 
- 	return hash;
- }
-+
-+#else // !x86
-+
-+uint16_t
-+getCpuHash()
-+{
-+	// https://www.kernel.org/doc/html/v6.17/arch/arm64/cpu-feature-registers.html
-+	uint64_t midr = 0;
-+	asm("mrs %0, MIDR_EL1" : "=r"(midr));
-+
-+	// Only leave implementer, variant, and architecture bits.
-+	// See https://developer.arm.com/documentation/ddi0601/2025-09/AArch64-Registers/MIDR-EL1--Main-ID-Register?lang=en
-+	return midr >> 16;
-+}
-+
-+#endif // !x86
- #endif // !DARWIN
- 
- std::string
--- 
-2.51.0
-
diff --git a/pkgs/by-name/et/etterna/0002-replays-dir-fix.patch b/pkgs/by-name/et/etterna/0002-replays-dir-fix.patch
index a82fde9476bb..16726d826ce6 100644
--- a/pkgs/by-name/et/etterna/0002-replays-dir-fix.patch
+++ b/pkgs/by-name/et/etterna/0002-replays-dir-fix.patch
@@ -1,17 +1,16 @@
 diff --git a/src/Etterna/Models/HighScore/Replay.cpp b/src/Etterna/Models/HighScore/Replay.cpp
-index 77e85b7ca0..1375e59142 100644
 --- a/src/Etterna/Models/HighScore/Replay.cpp
 +++ b/src/Etterna/Models/HighScore/Replay.cpp
-@@ -344,7 +344,7 @@ Replay::WriteReplayData() -> bool
+@@ -369,7 +369,7 @@
  		return false;
  	}
  
 -	const auto path = FULL_REPLAY_DIR + scoreKey;
 +	const auto path = FILEMAN->ResolvePath(FULL_REPLAY_DIR + scoreKey);
  
- 	std::ofstream fileStream(path, std::ios::binary);
- 	if (!fileStream) {
-@@ -412,7 +412,7 @@ Replay::WriteInputData() -> bool
+ 	RageFile fileStream;
+ 	if (!fileStream.Open(path, RageFile::WRITE)) {
+@@ -438,7 +438,7 @@
  		SetHighScoreMods();
  	}
  
@@ -19,8 +18,8 @@ index 77e85b7ca0..1375e59142 100644
 +	const auto path = FILEMAN->ResolvePath(INPUT_DATA_DIR + scoreKey);
  	const auto path_z = path + "z";
  
- 	std::ofstream fileStream(path, std::ios::binary);
-@@ -566,7 +566,7 @@ Replay::LoadInputData(const std::string& replayDir) -> bool
+ 	RageFile fileStream;
+@@ -596,7 +596,7 @@
  		return loadResultInputData;
  	}
  
@@ -29,30 +28,30 @@ index 77e85b7ca0..1375e59142 100644
  	const auto path_z = path + "z";
  	std::vector<InputDataEvent> readInputs;
  	std::vector<HoldReplayResult> vHoldReplayDataVector;
-@@ -827,7 +827,7 @@ Replay::LoadReplayDataBasic(const std::string& replayDir) -> bool
+@@ -860,7 +860,7 @@
  	std::string profiledir;
  	std::vector<int> vNoteRowVector;
  	std::vector<float> vOffsetVector;
 -	const auto path = replayDir + scoreKey;
 +	const auto path = FILEMAN->ResolvePath(replayDir + scoreKey);
+ 	const auto real_fs_path = getRealFSPath(path);
  
- 	std::ifstream fileStream(path, std::ios::binary);
- 	std::string line;
-@@ -917,7 +917,7 @@ Replay::LoadReplayDataFull(const std::string& replayDir) -> bool
+ 	std::ifstream fileStream(real_fs_path, std::ios::binary);
+@@ -951,7 +951,7 @@
  	std::vector<int> vTrackVector;
  	std::vector<TapNoteType> vTapNoteTypeVector;
  	std::vector<HoldReplayResult> vHoldReplayDataVector;
 -	const auto path = replayDir + scoreKey;
 +	const auto path = FILEMAN->ResolvePath(replayDir + scoreKey);
+ 	const auto real_fs_path = getRealFSPath(path);
  
- 	std::ifstream fileStream(path, std::ios::binary);
- 	std::string line;
-@@ -1050,7 +1050,7 @@ Replay::LoadOnlineDataFromDisk(const std::string& replayDir) -> bool
+ 	std::ifstream fileStream(real_fs_path, std::ios::binary);
+@@ -1085,7 +1085,7 @@
  	std::vector<int> tracks;
  	std::vector<int> rows;
  	std::vector<TapNoteType> types;
 -	const auto path = replayDir + scoreKey;
 +	const auto path = FILEMAN->ResolvePath(replayDir + scoreKey);
+ 	const auto real_fs_path = getRealFSPath(path);
  
- 	std::ifstream fileStream(path, std::ios::binary);
- 
+ 	std::ifstream fileStream(real_fs_path, std::ios::binary);
diff --git a/pkgs/by-name/et/etterna/package.nix b/pkgs/by-name/et/etterna/package.nix
index 63b841835ea5..5807c06b5347 100644
--- a/pkgs/by-name/et/etterna/package.nix
+++ b/pkgs/by-name/et/etterna/package.nix
@@ -18,27 +18,46 @@
   libjack2,
   libpulseaudio,
   libogg,
+  shaderc,
   sse2neon,
+  vulkan-headers,
+  vulkan-loader,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "etterna";
-  version = "0.74.4";
+  version = "0.75.1";
 
   src = fetchFromGitHub {
     owner = "etternagame";
     repo = "etterna";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZCQt99Qcov/7jGfrSmX9WftaP2U2B1d1APK1mxrUDBs=";
+    hash = "sha256-wKXp+tjRlAsjXO/10lXoExGdTukr92qwH/jSY5T+V2s=";
   };
 
   patches = [
     ./fix-download-manager.patch
-
-    # https://github.com/etternagame/etterna/pull/1396
-    ./0001-Add-aarch64-linux-support.patch
     ./0002-replays-dir-fix.patch
   ];
 
+  # 0.75 links prebuilt FFmpeg 2.1.3 (movie backgrounds) and Discord Social SDK libraries
+  # from the source tree on x86_64-linux. Don't use them; build like aarch64-linux, with the
+  # null movie texture backend (as in 0.74) and without the Discord SDK.
+  postPatch = ''
+    rm -r extern/ffmpeg/linux-lib extern/discord/lib
+
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'set(SUPPORT_DISCORD_SDK ON)' 'set(SUPPORT_DISCORD_SDK OFF)'
+    substituteInPlace src/Etterna/Singletons/GameState.cpp \
+      --replace-fail '#error Something went wrong - Discord Social SDK' '// Something went wrong - Discord Social SDK'
+
+    substituteInPlace extern/CMakeLists.txt \
+      --replace-fail 'if(_proc STREQUAL "x86_64" AND UNIX AND NOT APPLE)' 'if(FALSE)'
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'if(''${CMAKE_SYSTEM_PROCESSOR} STREQUAL "x86_64")' 'if(FALSE)'
+    substituteInPlace src/arch/CMakeLists.txt \
+      --replace-fail 'elseif(''${CMAKE_SYSTEM_PROCESSOR} STREQUAL "x86_64") # Unix' 'elseif(FALSE) # Unix'
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -53,7 +72,10 @@ stdenv.mkDerivation (finalAttrs: {
     libpulseaudio
     libGLU
     libogg
+    shaderc
     sse2neon
+    vulkan-headers
+    vulkan-loader
     libxinerama
     libxrandr
     libx11
@@ -106,11 +128,15 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  # vk-bootstrap dlopens libvulkan at runtime
+  postFixup = ''
+    patchelf --add-rpath ${lib.makeLibraryPath [ vulkan-loader ]} $out/bin/.etterna-unwrapped
+  '';
+
   cmakeFlags = [
     "-D WITH_CRASHPAD=OFF"
-    # Several sources use uint32_t etc. without including <cstdint>, which is no longer
-    # included transitively with GCC 16. Fixed upstream in 0.75.0.
-    "-DCMAKE_CXX_FLAGS=-includecstdint"
+    # Use the shared shaderc; the nixpkgs static shaderc_combined does not bundle glslang and SPIRV-Tools
+    (lib.cmakeFeature "Vulkan_shaderc_combined_LIBRARY" "${lib.getLib shaderc}/lib/libshaderc_shared${stdenv.hostPlatform.extensions.sharedLibrary}")
   ];
 
   meta = {
