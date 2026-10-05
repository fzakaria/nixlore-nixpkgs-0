From: "Colin King" <colin@hakuj.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chez: make curses, iconv and X11 optional
Date: Mon, 05 Oct 2026 00:07:31 +0000
Message-ID: <570324.patch.89b4cb909ec6@nixpkgs.nixlore.dev>
In-Reply-To: <570324@nixpkgs.nixlore.dev>
References: <570324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570324/commits/89b4cb909ec6fcbcab2a61ae1f5c4adb3135285c
X-GitHub-Login: hakujin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows downstream packages to opt out of curses, iconv, and X11 support.
---
 pkgs/by-name/ch/chez/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ch/chez/package.nix b/pkgs/by-name/ch/chez/package.nix
index 645746d78052..152167eda5c4 100644
--- a/pkgs/by-name/ch/chez/package.nix
+++ b/pkgs/by-name/ch/chez/package.nix
@@ -14,6 +14,10 @@
   testers,
   writableTmpDirAsHomeHook,
   buildPackages,
+
+  enableCurses ? true,
+  enableIconv ? true,
+  enableX11 ? stdenv.hostPlatform.isUnix,
 }:
 let
   inherit (stdenv.hostPlatform) extensions;
@@ -56,15 +60,13 @@ stdenv.mkDerivation (finalAttrs: {
     ];
 
   buildInputs = [
-    ncurses
-    libiconv
     zlib
     lz4
     libffi
   ]
-  ++ lib.optionals stdenv.hostPlatform.isUnix [
-    libx11
-  ];
+  ++ lib.optional enableCurses ncurses
+  ++ lib.optional enableIconv libiconv
+  ++ lib.optional enableX11 libx11;
 
   /*
     ** Set to use Nixpkgs dependencies when possible
@@ -95,6 +97,9 @@ stdenv.mkDerivation (finalAttrs: {
     # Don't set CFLAGS so it can do some detections stuff
     "CFLAGS+=${lib.optionalString stdenv.cc.isGNU "-Wno-error=format-truncation"}"
   ]
+  ++ lib.optionals (!enableCurses) [ "--disable-curses" ]
+  ++ lib.optionals (!enableIconv) [ "--disable-iconv" ]
+  ++ lib.optionals (!enableX11) [ "--disable-x11" ]
   ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     "--cross"
     "-m=${arch}"
