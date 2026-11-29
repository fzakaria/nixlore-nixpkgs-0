From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vengi-tools: 0.4.0 -> 0.7.1
Date: Sun, 29 Nov 2026 14:46:28 +0000
Message-ID: <595065.patch.69d8b2e4c6e0@nixpkgs.nixlore.dev>
In-Reply-To: <595065@nixpkgs.nixlore.dev>
References: <595065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595065/commits/69d8b2e4c6e06d0b9b4fb4733eaf964d0725dc33
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ve/vengi-tools/package.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ve/vengi-tools/package.nix b/pkgs/by-name/ve/vengi-tools/package.nix
index 57ee941258a9..2e65537b70af 100644
--- a/pkgs/by-name/ve/vengi-tools/package.nix
+++ b/pkgs/by-name/ve/vengi-tools/package.nix
@@ -10,6 +10,7 @@
   makeWrapper,
 
   backward-cpp,
+  brotli,
   curl,
   enet,
   freetype,
@@ -22,10 +23,10 @@
   libuv,
   libx11,
   lua5_4,
+  lz4,
   lzfse,
   opencl-headers,
-  SDL2,
-  SDL2_mixer,
+  sdl3,
   wayland-protocols,
 
   callPackage,
@@ -34,18 +35,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vengi-tools";
-  version = "0.4.0";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "vengi-voxel";
     repo = "vengi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2ZiRN+59oJL0Bgd0D78w8FLoBCwzVTlo0SgsMJY8Jxk=";
+    hash = "sha256-+RXlyrM11UUsmYePdqTgsDK/Kb3G6DdjzQCueoj78ag=";
   };
 
   prePatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     # Disable code signing on macOS
     substituteInPlace cmake/macros.cmake --replace-fail "codesign" "true"
+    substituteInPlace src/tools/thumbnailer/CMakeLists.txt --replace-fail "COMMAND codesign" "COMMAND true"
     substituteInPlace cmake/system/apple.cmake --replace-fail "if(APPLE)" "if(false)"
 
     # calls otool -L on /usr/lib/libSystem.B.dylib and fails because it doesn't exist
@@ -64,6 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     libbfd
     libdwarf
     backward-cpp
+    brotli
     curl
     enet
     freetype
@@ -72,14 +75,19 @@ stdenv.mkDerivation (finalAttrs: {
     libuuid
     libuv
     lua5_4
+    lz4
     lzfse
-    SDL2
+    sdl3
     libx11
-    SDL2_mixer
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux wayland-protocols
   ++ lib.optional (!stdenv.hostPlatform.isDarwin) opencl-headers;
 
+  cmakeFlags = [
+    # with LTO, linking vengi-shadertool fails with undefined references
+    (lib.cmakeBool "USE_LINK_TIME_OPTIMIZATION" false)
+  ];
+
   # error: "The plain signature for target_link_libraries has already been used"
   doCheck = false;
 
@@ -132,7 +140,5 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [ fgaz ];
     platforms = lib.platforms.all;
-    # Segfaults when building shaders
-    broken = stdenv.hostPlatform.isLinux;
   };
 })
