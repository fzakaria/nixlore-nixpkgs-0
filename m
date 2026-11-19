From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pokefinder: 4.3.2 -> 4.4.2
Date: Thu, 19 Nov 2026 16:35:04 +0000
Message-ID: <590518.patch.2650471b863c@nixpkgs.nixlore.dev>
In-Reply-To: <590518@nixpkgs.nixlore.dev>
References: <590518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590518/commits/2650471b863c2136df78634379376ddbed0b18d7
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/po/pokefinder/package.nix | 59 +++++++++++++++-----------
 1 file changed, 35 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/po/pokefinder/package.nix b/pkgs/by-name/po/pokefinder/package.nix
index 3aaabf75cbef..a09359c44635 100644
--- a/pkgs/by-name/po/pokefinder/package.nix
+++ b/pkgs/by-name/po/pokefinder/package.nix
@@ -8,18 +8,29 @@
   python3,
   qt6,
   iconConvTools,
+  nlohmann_json,
+  zstd,
   gitUpdater,
 }:
 
+let
+  # Upstream downloads the moving "current" release, built from this commit
+  gf2-src = fetchFromGitHub {
+    owner = "nessan";
+    repo = "gf2";
+    rev = "0b09e44fd2c6615a6a1958c480650e207703b84c";
+    hash = "sha256-stxWvAEM1NRSD84AL6R8ruHZ0BzqJTn07souA0Y24Nc=";
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pokefinder";
-  version = "4.3.2";
+  version = "4.4.2";
 
   src = fetchFromGitHub {
     owner = "Admiral-Fish";
     repo = "PokeFinder";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-viObYX9W1bUzwGyf7rI1gQeB9OHlLfj5Uny0js/1f6M=";
+    hash = "sha256-SPU+p49I6ts6D+pokQ/FAj2YD6t65jrGa/LSQFko8Vo=";
     fetchSubmodules = true;
   };
 
@@ -28,29 +39,27 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-        substituteInPlace CMakeLists.txt \
-          --replace-fail 'set(CMAKE_OSX_ARCHITECTURES "x86_64;arm64")' ""
-        substituteInPlace Core/CMakeLists.txt \
-          --replace-fail 'if (APPLE)' 'if (FALSE)'
-        substituteInPlace Core/RNG/SHA1.cpp \
-          --replace-fail '#include "SHA1.hpp"' '#include "SHA1.hpp"
-    #include <algorithm>'
-
-        mkdir -p Core/Resources/compression
-        touch Core/Resources/compression/__init__.py
-        cat <<EOF > Core/Resources/compression/zstd.py
-    import zstandard as zstd
-
-    def compress(data, level=3):
-        cctx = zstd.ZstdCompressor(level=level)
-        return cctx.compress(data)
-
-    def decompress(data):
-        dctx = zstd.ZstdDecompressor()
-        return dctx.decompress(data)
-    EOF
+    # use nlohmann_json and zstd from nixpkgs instead of downloading them
+    substituteInPlace Core/External/CMakeLists.txt \
+      --replace-fail 'FetchContent_Declare(json URL https://github.com/nlohmann/json/releases/download/v3.12.0/json.tar.xz)' "" \
+      --replace-fail 'FetchContent_MakeAvailable(json)' 'find_package(nlohmann_json REQUIRED GLOBAL)' \
+      --replace-fail 'FetchContent_MakeAvailable(zstd)' 'find_package(zstd REQUIRED GLOBAL)'
+    substituteInPlace Core/CMakeLists.txt \
+      --replace-fail 'libzstd_static' 'zstd::libzstd'
+    # target("sha") is an x86 extension; GCC rejects it on aarch64
+    substituteInPlace Core/RNG/SHA1.cpp \
+      --replace-fail '#if defined(__GNUC__) || defined(__clang__)' \
+        '#if (defined(__GNUC__) || defined(__clang__)) && (defined(__i386__) || defined(__x86_64__))'
   '';
 
+  cmakeFlags = [
+    # upstream downloads it with FetchContent
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_GF2" "${gf2-src}")
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "CMAKE_OSX_ARCHITECTURES" stdenv.hostPlatform.darwinArch)
+  ];
+
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isAarch "-flax-vector-conversions";
 
   installPhase = ''
@@ -71,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     qt6.wrapQtAppsHook
-    (python3.withPackages (ps: [ ps.zstandard ]))
+    python3
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     copyDesktopItems
@@ -90,8 +99,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    nlohmann_json
     qt6.qtbase
     qt6.qttools
+    zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ qt6.qtwayland ];
 
