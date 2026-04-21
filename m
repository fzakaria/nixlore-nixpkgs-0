From: "Andrew Plaza" <github@andrewplaza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] ncurses: cross-compilation fixes for iOS
Date: Tue, 21 Apr 2026 14:27:26 +0000
Message-ID: <512100.patch.94bc2a748589@nixpkgs.nixlore.dev>
In-Reply-To: <512100@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100/commits/94bc2a7485893bc185cc19cc6cd44ee570bf4a3d
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Static-only (configure rejects *-apple-ios shared), --with-ospeed=int to
skip the macOS-only <sys/ttydev.h>, no progs/tests (system(3) unavailable).
---
 pkgs/development/libraries/ncurses/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
index e573806e8d2a..8d76e46004b2 100644
--- a/pkgs/development/libraries/ncurses/default.nix
+++ b/pkgs/development/libraries/ncurses/default.nix
@@ -7,7 +7,8 @@
   ncurses,
   pkg-config,
   abiVersion ? "6",
-  enableStatic ? stdenv.hostPlatform.isStatic,
+  # configure rejects apple-ios triples for shared libs on iOS.
+  enableStatic ? stdenv.hostPlatform.isStatic || stdenv.hostPlatform.isiOS,
   # Disabled for static FreeBSD: libc++ headers come after C library headers,
   # breaking C++ compilation. No current consumers need the C++ bindings.
   withCxx ?
@@ -70,6 +71,14 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional (!withCxx) "--without-cxx"
   ++ lib.optional (abiVersion == "5") "--with-abi-version=5"
   ++ lib.optional stdenv.hostPlatform.isNetBSD "--enable-rpath"
+  # progs and tests both need system which is unavailable on iOS.
+  # setting ospeed to int disables NCURSES_OSPEED_COMPAT
+  # and no longer consumes ttydev.h which is also unavailable on iOS.
+  ++ lib.optionals stdenv.hostPlatform.isiOS [
+    "--without-progs"
+    "--without-tests"
+    "--with-ospeed=int"
+  ]
   ++ lib.optional withTermlib "--with-termlib"
   ++ lib.optionals stdenv.hostPlatform.isWindows [
     "--enable-sp-funcs"
