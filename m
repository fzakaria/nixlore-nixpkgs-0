From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llhttp: fix static build by using correct CMake option names
Date: Mon, 30 Mar 2026 23:05:49 +0000
Message-ID: <505134.patch.d51e53612138@nixpkgs.nixlore.dev>
In-Reply-To: <505134@nixpkgs.nixlore.dev>
References: <505134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505134/commits/d51e53612138bd582e2ddc6305969324954a4bec
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llhttp uses `LLHTTP_BUILD_SHARED_LIBS` and `LLHTTP_BUILD_STATIC_LIBS`,
not the standard `BUILD_SHARED_LIBS` / `BUILD_STATIC_LIBS`. The previous
flags were silently ignored, causing the static build to attempt linking
a shared library with musl's static-only `crtbeginT.o`.

The option names were renamed upstream in v9.3.1 to avoid CMake global
scope conflicts (e.g., libcurl also has a `BUILD_STATIC_LIBS` option):
- nodejs/llhttp@b671ac107bd0 ("build: add llhttp-specific prefix to CMake options", #657)
- https://github.com/nodejs/llhttp/issues/647
---
 pkgs/by-name/ll/llhttp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ll/llhttp/package.nix b/pkgs/by-name/ll/llhttp/package.nix
index 8c6b30e0230b..eab40942b392 100644
--- a/pkgs/by-name/ll/llhttp/package.nix
+++ b/pkgs/by-name/ll/llhttp/package.nix
@@ -31,8 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
-    (lib.cmakeBool "BUILD_STATIC_LIBS" stdenv.hostPlatform.isStatic)
+    (lib.cmakeBool "LLHTTP_BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "LLHTTP_BUILD_STATIC_LIBS" stdenv.hostPlatform.isStatic)
   ];
 
   passthru.updateScript = nix-update-script {
