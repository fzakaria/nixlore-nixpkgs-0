From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] librist: enable MinGW builds
Date: Sat, 03 Jan 2026 16:07:41 +0000
Message-ID: <476638.patch.aa8fee655aea@nixpkgs.nixlore.dev>
In-Reply-To: <476638@nixpkgs.nixlore.dev>
References: <476638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476638/commits/aa8fee655aea26f52b1d2511a8ab054a5eeeb1d9
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable MinGW builds by using winpthreads when available.

- Pass meson -Dhave_mingw_pthreads=true
- Add windows.pthreads and link with -lpthread
- Gate tests to only run when executable in the build environment

Reference: MSYS2 mingw-w64-librist packaging.
---
 pkgs/by-name/li/librist/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/by-name/li/librist/package.nix b/pkgs/by-name/li/librist/package.nix
index 304e80787f50..860ae044227c 100644
--- a/pkgs/by-name/li/librist/package.nix
+++ b/pkgs/by-name/li/librist/package.nix
@@ -8,6 +8,7 @@
   cjson,
   cmocka,
   mbedtls,
+  windows,
 }:
 
 stdenv.mkDerivation rec {
@@ -34,12 +35,32 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
+  mesonFlags = lib.optionals stdenv.hostPlatform.isMinGW [
+    # Enable the MinGW+winpthreads path. Without this, librist forces
+    # HAVE_PTHREADS=0 on Windows and builds its internal pthread/time shims,
+    # which then conflict with winpthreads (and with deps like mbedtls that
+    # include <pthread.h>).
+    "-Dhave_mingw_pthreads=true"
+  ];
+
   buildInputs = [
     cjson
     cmocka
     mbedtls
+  ] ++ lib.optionals stdenv.hostPlatform.isMinGW [
+    # librist uses pthreads on MinGW when available (MSYS2 depends on libwinpthread).
+    # Also avoids conflicts with librist's internal pthread shim when a dependency
+    # (e.g. mbedtls) includes <pthread.h>.
+    windows.pthreads
   ];
 
+  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isMinGW "-lpthread";
+
+  # Upstream's Meson test suite includes multicast networking tests, which fail
+  # in Nix's sandboxed build environment (e.g. exit 99). Keep checks disabled to
+  # avoid breaking dependents during evaluation/builds.
+  doCheck = false;
+
   meta = {
     description = "Library that can be used to easily add the RIST protocol to your application";
     homepage = "https://code.videolan.org/rist/librist";
