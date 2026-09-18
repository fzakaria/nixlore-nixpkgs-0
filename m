From: "Claudiney Gustavo Rodrigues dos Santos" <87202002+Claudiney-Santos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnuapl: update dependencies
Date: Fri, 18 Sep 2026 15:23:34 +0000
Message-ID: <564630.patch.13ffd29d4ee7@nixpkgs.nixlore.dev>
In-Reply-To: <564630@nixpkgs.nixlore.dev>
References: <564630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564630/commits/13ffd29d4ee7ee4ed68ab7e9f2fba8b8b612c84e
X-GitHub-Login: Claudiney-Santos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove unnecessary dependencies (gettext and readline).
Add the required dependencies for the following features:
- gtk3: ⎕GTK, plot windows
- libx11 + libxcb: ⎕PLOT
- fftw: ⎕FFT
- gsl: ⎕EIGEN / ⎕MX
- pcre2: ⎕RE
- libpng + zlib: ⎕PNG
- sqlite: ⎕SQL
- postgresql.lib: ⎕SQL
- postgresql.pg_config: ⎕SQL (build-time only)
---
 pkgs/by-name/gn/gnuapl/package.nix | 34 ++++++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gn/gnuapl/package.nix b/pkgs/by-name/gn/gnuapl/package.nix
index 5e575606f4db..52af9a475636 100644
--- a/pkgs/by-name/gn/gnuapl/package.nix
+++ b/pkgs/by-name/gn/gnuapl/package.nix
@@ -1,10 +1,20 @@
 {
   lib,
   stdenv,
+  autoreconfHook,
+  pkg-config,
   fetchurl,
-  readline,
-  gettext,
   ncurses,
+  gtk3,
+  libxcb,
+  libx11,
+  postgresql,
+  sqlite,
+  fftw,
+  gsl,
+  libpng,
+  zlib,
+  pcre2,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -16,12 +26,28 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-JLu3RPzkfmKDcjSgU73uzuUbnqYcgseffMGRvGpUwKE=";
   };
 
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    postgresql.pg_config
+  ];
+
   buildInputs = [
-    readline
-    gettext
     ncurses
+    gtk3
+    libx11
+    libxcb
+    postgresql.lib
+    sqlite
+    fftw
+    gsl
+    libpng
+    zlib
+    pcre2
   ];
 
+  configureFlags = [ "--with-sqlite3=${lib.getDev sqlite}" ];
+
   env.NIX_CFLAGS_COMPILE = toString (
     (lib.optionals stdenv.cc.isGNU [
       # Needed with GCC 8
