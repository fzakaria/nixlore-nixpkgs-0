From: "reo101" <pavel.atanasov2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] raylib: refactor
Date: Wed, 06 May 2026 22:08:41 +0000
Message-ID: <517458.patch.39c6385b1db7@nixpkgs.nixlore.dev>
In-Reply-To: <517458@nixpkgs.nixlore.dev>
References: <517458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517458/commits/39c6385b1db711ed9fc3a7cd5ca412235ec60dca
X-GitHub-Login: reo101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Make use of `lib.cmake{Bool,Feature}` for creating the CMake flags
---
 pkgs/by-name/ra/raylib/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ra/raylib/package.nix b/pkgs/by-name/ra/raylib/package.nix
index 7bb97094f440..69de9e052379 100644
--- a/pkgs/by-name/ra/raylib/package.nix
+++ b/pkgs/by-name/ra/raylib/package.nix
@@ -63,17 +63,17 @@ lib.checkListOfEnum "raylib: platform"
 
       # https://github.com/raysan5/raylib/wiki/CMake-Build-Options
       cmakeFlags = [
-        "-DCUSTOMIZE_BUILD=ON"
+        (lib.cmakeBool "CUSTOMIZE_BUILD" true)
         # The above also enables `SUPPORT_CUSTOM_FRAME_CONTROL` (otherwise off)
         # That skips `SwapScreenBuffer` and `PollInputEvents` from `EndDrawing`
         # In turn, normal `raylib-games` demos start but never present a window
         # Keep the default game loop behavior unless explicitly requested
         (lib.cmakeBool "SUPPORT_CUSTOM_FRAME_CONTROL" customFrameControlSupport)
-        "-DPLATFORM=${platform}"
+        (lib.cmakeFeature "PLATFORM" platform)
       ]
-      ++ optional (platform == "Desktop") "-DUSE_EXTERNAL_GLFW=ON"
-      ++ optional includeEverything "-DINCLUDE_EVERYTHING=ON"
-      ++ optional sharedLib "-DBUILD_SHARED_LIBS=ON";
+      ++ optional (platform == "Desktop") (lib.cmakeFeature "USE_EXTERNAL_GLFW" "ON")
+      ++ optional includeEverything (lib.cmakeBool "INCLUDE_EVERYTHING" true)
+      ++ optional sharedLib (lib.cmakeBool "BUILD_SHARED_LIBS" true);
 
       appendRunpaths = optional stdenv.hostPlatform.isLinux (
         lib.makeLibraryPath (optional alsaSupport alsa-lib ++ optional pulseSupport libpulseaudio)
