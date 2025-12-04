From: =?utf-8?q?Tam=C3=A1s_Gul=C3=A1csi?= <tamas@gulacsi.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freerdp: compile with SDL3
Date: Thu, 04 Dec 2025 20:32:10 +0000
Message-ID: <467919.patch.d5c3076e4fcc@nixpkgs.nixlore.dev>
In-Reply-To: <467919@nixpkgs.nixlore.dev>
References: <467919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467919/commits/d5c3076e4fcc3f4693984853ea5a9274c0db6d27
X-GitHub-Login: tgulacsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With SDL2, sdl-freerdp prints the following warning:
"As replacement there is a SDL3 based client available."
"If you are interested in keeping %s alive get in touch with the developers"

This very small change is just changes the used library
from SDL2 to sdl3.
---
 pkgs/by-name/fr/freerdp/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index b46f5d2ebc7d..a6852957987c 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -43,9 +43,9 @@
   libpulseaudio,
   cups,
   pcsclite,
-  SDL2,
-  SDL2_ttf,
-  SDL2_image,
+  sdl3,
+  sdl3-ttf,
+  sdl3-image,
   systemd,
   libjpeg_turbo,
   libkrb5,
@@ -79,10 +79,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace "libfreerdp/freerdp.pc.in" \
       --replace-fail "Requires:" "Requires: @WINPR_PKG_CONFIG_FILENAME@"
-
-    substituteInPlace client/SDL/SDL2/dialogs/{sdl_input.cpp,sdl_select.cpp,sdl_widget.cpp,sdl_widget.hpp} \
-      --replace-fail "<SDL_ttf.h>" "<SDL2/SDL_ttf.h>"
   ''
+
   + lib.optionalString (pcsclite != null) ''
     substituteInPlace "winpr/libwinpr/smartcard/smartcard_pcsc.c" \
       --replace-fail "libpcsclite.so" "${lib.getLib pcsclite}/lib/libpcsclite.so"
@@ -134,9 +132,9 @@ stdenv.mkDerivation (finalAttrs: {
     pcre2
     pcsclite
     pkcs11helper
-    SDL2
-    SDL2_ttf
-    SDL2_image
+    sdl3
+    sdl3-ttf
+    sdl3-image
     uriparser
     zlib
   ]
