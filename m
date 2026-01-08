From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/30] unixODBC: enable MinGW
Date: Thu, 08 Jan 2026 16:06:53 +0000
Message-ID: <478115.patch.90d4e8cb5e24@nixpkgs.nixlore.dev>
In-Reply-To: <478115@nixpkgs.nixlore.dev>
References: <478115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478115/commits/90d4e8cb5e24a5243d71882b1b57126d57150bf5
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Allow Windows in meta.platforms
- Adjust configure flags for MinGW
- Fix Windows output layout
- Needed for Qt6 ODBC plugin on MinGW
Refs: MSYS2 mingw-w64-unixodbc.
---
 pkgs/by-name/un/unixODBC/package.nix | 39 +++++++++++++++++++++++++---
 1 file changed, 35 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/un/unixODBC/package.nix b/pkgs/by-name/un/unixODBC/package.nix
index 15393de858d5..b35f3e341993 100644
--- a/pkgs/by-name/un/unixODBC/package.nix
+++ b/pkgs/by-name/un/unixODBC/package.nix
@@ -1,30 +1,61 @@
 {
   lib,
   stdenv,
+  autoreconfHook,
   fetchurl,
+  libiconv,
+  readline,
+  windows,
 }:
 
 stdenv.mkDerivation rec {
   pname = "unixODBC";
-  version = "2.3.12";
+  version = "2.3.14";
 
   src = fetchurl {
     urls = [
       "ftp://ftp.unixodbc.org/pub/unixODBC/${pname}-${version}.tar.gz"
       "https://www.unixodbc.org/${pname}-${version}.tar.gz"
     ];
-    sha256 = "sha256-8hBQFEXOIb9ge6Ue+MEl4Q4i3/3/7Dd2RkYt9fAZFew=";
+    sha256 = "sha256-TigU3j4B/DCwufdeg7taupGrA4TulRKGUEu3AgVSR3E=";
   };
 
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isMinGW [
+    # MSYS2 runs autoreconf to refresh libtool/autoconf plumbing for MinGW toolchains.
+    autoreconfHook
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isMinGW [
+    # MSYS2 depends on these on MinGW; keep them conditional to avoid changing unix builds.
+    libiconv
+    readline
+    # Provide libpthread.a / winpthreads for MinGW. unixODBC's build system uses -pthread
+    # which otherwise resolves to -lpthread and fails the link.
+    windows.pthreads
+  ];
+
+  preConfigure = lib.optionalString stdenv.hostPlatform.isMinGW ''
+    # Prefer winpthreads on MinGW (MSYS2 depends on libwinpthread).
+    export PTHREAD_LIBS="-lwinpthread"
+    export PTHREAD_CFLAGS=""
+  '';
+
   configureFlags = [
     "--disable-gui"
     "--sysconfdir=/etc"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isMinGW [
+    # Align with MSYS2 mingw-w64-unixodbc PKGBUILD intent.
+    "--enable-iconv=yes"
+    "--enable-static"
+    "--enable-shared"
   ];
 
   meta = {
-    description = "ODBC driver manager for Unix";
+    description = "ODBC driver manager";
     homepage = "https://www.unixodbc.org/";
     license = lib.licenses.lgpl2;
-    platforms = lib.platforms.unix;
+    # MSYS2 packages unixODBC for MinGW; enable it for nixpkgs Windows targets as well.
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
 }
