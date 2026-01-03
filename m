From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] cjson: enable MinGW builds
Date: Sat, 03 Jan 2026 16:07:45 +0000
Message-ID: <476638.patch.1725f8688fa5@nixpkgs.nixlore.dev>
In-Reply-To: <476638@nixpkgs.nixlore.dev>
References: <476638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476638/commits/1725f8688fa528ffb5bb9e8c93bc294fce02fd6e
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's CMake build enables strict warning flags that fail under MinGW.

- Allow Windows platforms
- Disable tests for cross builds
- Disable upstream custom compiler flags on Windows to avoid -Werror breakage

Reference: MSYS2 mingw-w64-cjson packaging.
---
 pkgs/by-name/cj/cjson/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cj/cjson/package.nix b/pkgs/by-name/cj/cjson/package.nix
index 3c650787f2c6..fdaecf39f9e4 100644
--- a/pkgs/by-name/cj/cjson/package.nix
+++ b/pkgs/by-name/cj/cjson/package.nix
@@ -18,9 +18,18 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  cmakeFlags = lib.optional (stdenv.cc.isClang && !stdenv.hostPlatform.isDarwin) (
-    lib.cmakeBool "ENABLE_CUSTOM_COMPILER_FLAGS" false
-  );
+  cmakeFlags =
+    [
+      # Don't build/run tests in cross builds (and we don't need them for ffmpeg).
+      (lib.cmakeBool "ENABLE_CJSON_TEST" false)
+    ]
+    # Avoid treating warnings as errors on MinGW (e.g. float-conversion in isnan/isinf usage).
+    ++ lib.optionals stdenv.hostPlatform.isWindows [
+      (lib.cmakeBool "ENABLE_CUSTOM_COMPILER_FLAGS" false)
+    ]
+    ++ lib.optional (stdenv.cc.isClang && !stdenv.hostPlatform.isDarwin) (
+      lib.cmakeBool "ENABLE_CUSTOM_COMPILER_FLAGS" false
+    );
 
   postPatch =
     # cJSON actually uses C99 standard, not C89
@@ -46,6 +55,7 @@ stdenv.mkDerivation rec {
     description = "Ultralightweight JSON parser in ANSI C";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.matthiasbeyer ];
-    platforms = lib.platforms.unix;
+    # MSYS2 ships cJSON for MinGW; allow Windows so pkgsCross.mingwW64 can evaluate it.
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
 }
