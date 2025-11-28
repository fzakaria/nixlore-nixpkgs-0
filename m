From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin-media-player: 1.12.0 -> ???
Date: Fri, 28 Nov 2025 10:22:52 +0000
Message-ID: <465340.c3588721057@nixpkgs.nixlore.dev>
In-Reply-To: <465340@nixpkgs.nixlore.dev>
References: <465340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465340#issuecomment-3588721057
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An upstream bug is definitely possible. The last attempted build of their build-mac job I see is this failed one four days ago: https://github.com/jellyfin/jellyfin-media-player/actions/runs/19614937402/job/56166138438. I tried reproducing it from my 10.15 system and was able to get to an .app/.dmg output but it hits a SIGABRT on startup before any UI, so I'm not getting far enough to attempt to repro the same error.

For reference if anyone else tries, I had to bump these flags to get the min deployment target to stop yelling at me:

```diff
diff --git a/CMakeModules/AppleConfiguration.cmake b/CMakeModules/AppleConfiguration.cmake
index 60fc7af..7b18fef 100644
--- a/CMakeModules/AppleConfiguration.cmake
+++ b/CMakeModules/AppleConfiguration.cmake
@@ -9,7 +9,7 @@ find_library(MEDIAPLAYER MediaPlayer)
 set(OS_LIBS ${FOUNDATION} ${APPKIT} ${IOKIT} ${COCOA} ${SECURITY} ${CARBON} hidremote plistparser letsmove)
 set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -framework MediaPlayer")
 set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS}")
-set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -mmacosx-version-min=10.9 -fno-omit-frame-pointer")
+set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -mmacosx-version-min=10.15 -fno-omit-frame-pointer")
 set(WARNINGS "-Wall")

 set(HAVE_UPDATER 1)
diff --git a/CMakeModules/CompilerFlags.cmake b/CMakeModules/CompilerFlags.cmake
index b31a22c..95f475c 100644
--- a/CMakeModules/CompilerFlags.cmake
+++ b/CMakeModules/CompilerFlags.cmake
@@ -5,7 +5,7 @@ endif()

 enable_if_supported(COMPILER_FLAGS "-Wshorten-64-to-32")
 enable_if_supported(COMPILER_FLAGS "-fno-omit-frame-pointer")
-enable_if_supported(COMPILER_FLAGS "-mmacosx-version-min=10.9")
+enable_if_supported(COMPILER_FLAGS "-mmacosx-version-min=10.15")
 enable_if_supported(COMPILER_FLAGS "/Oy-")
 enable_if_supported(COMPILER_FLAGS "-fvisibility-inlines-hidden")
```
