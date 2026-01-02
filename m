From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nghttp3/ngtcp2: enable MinGW builds (library-only)
Date: Fri, 02 Jan 2026 18:09:40 +0000
Message-ID: <476318.patch.325fc71a0c3b@nixpkgs.nixlore.dev>
In-Reply-To: <476318@nixpkgs.nixlore.dev>
References: <476318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476318/commits/325fc71a0c3bc7facad00a7ebe229432664753f3
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On MinGW, nghttp3/ngtcp2 examples pull in Unix-only APIs/headers (e.g.\n<arpa/inet.h>). Build library-only for MinGW to keep curl's\nHTTP/3 dependency chain working.

- nghttp3: set ENABLE_LIB_ONLY=ON on MinGW; skip checks\n- ngtcp2: avoid libev on MinGW (examples-only); include MinGW in\n  ENABLE_LIB_ONLY; skip checks\n- Allow Windows in meta.platforms so pkgsCross.mingwW64.curl can\n  evaluate/build

Reference: MSYS2 mingw-w64-nghttp3 and mingw-w64-ngtcp2 packaging.
---
 pkgs/by-name/ng/nghttp3/package.nix           | 10 ++++++++--
 pkgs/development/libraries/ngtcp2/default.nix | 16 ++++++++++++----
 2 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ng/nghttp3/package.nix b/pkgs/by-name/ng/nghttp3/package.nix
index 410708dbb7f0..a57075c48a3b 100644
--- a/pkgs/by-name/ng/nghttp3/package.nix
+++ b/pkgs/by-name/ng/nghttp3/package.nix
@@ -26,9 +26,14 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "ENABLE_SHARED_LIB" (!stdenv.hostPlatform.isStatic))
     (lib.cmakeBool "ENABLE_STATIC_LIB" stdenv.hostPlatform.isStatic)
+  ]
+  # The examples (qpack) include Unix-only headers such as <arpa/inet.h>, which
+  # do not exist on MinGW.  MSYS2 builds nghttp3 with ENABLE_LIB_ONLY=ON.
+  ++ lib.optionals stdenv.hostPlatform.isMinGW [
+    (lib.cmakeBool "ENABLE_LIB_ONLY" true)
   ];
 
-  doCheck = true;
+  doCheck = !stdenv.hostPlatform.isMinGW;
 
   passthru.tests = {
     inherit curl;
@@ -39,7 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/ngtcp2/nghttp3/releases/tag/v${finalAttrs.version}";
     description = "Implementation of HTTP/3 mapping over QUIC and QPACK in C";
     license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
+    # MSYS2 ships nghttp3 for mingw-w64, and nixpkgs' MinGW curl depends on it.
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
     maintainers = with lib.maintainers; [ izorkin ];
   };
 })
diff --git a/pkgs/development/libraries/ngtcp2/default.nix b/pkgs/development/libraries/ngtcp2/default.nix
index efc54fd6fca0..0c0b986598b8 100644
--- a/pkgs/development/libraries/ngtcp2/default.nix
+++ b/pkgs/development/libraries/ngtcp2/default.nix
@@ -30,10 +30,14 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     brotli
-    libev
     nghttp3
     openssl
   ]
+  # libev is only needed for example programs; when building library-only
+  # (e.g. on MinGW) avoid pulling it in.
+  ++ lib.optionals (!stdenv.hostPlatform.isMinGW) [
+    libev
+  ]
   ++ lib.optional withJemalloc jemalloc;
 
   cmakeFlags = [
@@ -41,13 +45,16 @@ stdenv.mkDerivation (finalAttrs: {
     # This works in the dynamic case where the targets have the same name, but not here where they're suffixed with `_static`.
     # Also, the examples depend on Linux-specific APIs, so we avoid them on FreeBSD/Cygwin too.
     (lib.cmakeBool "ENABLE_LIB_ONLY" (
-      stdenv.hostPlatform.isStatic || stdenv.hostPlatform.isFreeBSD || stdenv.hostPlatform.isCygwin
+      stdenv.hostPlatform.isStatic
+      || stdenv.hostPlatform.isFreeBSD
+      || stdenv.hostPlatform.isCygwin
+      || stdenv.hostPlatform.isMinGW
     ))
     (lib.cmakeBool "ENABLE_SHARED_LIB" (!stdenv.hostPlatform.isStatic))
     (lib.cmakeBool "ENABLE_STATIC_LIB" stdenv.hostPlatform.isStatic)
   ];
 
-  doCheck = true;
+  doCheck = !stdenv.hostPlatform.isMinGW;
 
   passthru.tests = {
     inherit curl;
@@ -58,7 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/ngtcp2/ngtcp2/releases/tag/v${finalAttrs.version}";
     description = "Implementation of the QUIC protocol (RFC9000)";
     license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
+    # MSYS2 ships ngtcp2 for mingw-w64, and nixpkgs' MinGW curl depends on it.
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
     maintainers = with lib.maintainers; [ izorkin ];
   };
 })
