From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kakasi: modernize
Date: Sun, 04 Jan 2026 12:40:26 +0000
Message-ID: <476841.patch.c7e82bd6c283@nixpkgs.nixlore.dev>
In-Reply-To: <476841@nixpkgs.nixlore.dev>
References: <476841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476841/commits/c7e82bd6c283624970c7c964b50f47bedf5d85bb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kakasi/package.nix | 35 +++++++++++++++---------------
 1 file changed, 17 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ka/kakasi/package.nix b/pkgs/by-name/ka/kakasi/package.nix
index f607dd1d74b2..80b3014bfa31 100644
--- a/pkgs/by-name/ka/kakasi/package.nix
+++ b/pkgs/by-name/ka/kakasi/package.nix
@@ -7,27 +7,12 @@
   libiconv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "kakasi";
   version = "2.3.6";
 
-  nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
-
-  meta = {
-    description = "Kanji Kana Simple Inverter";
-    longDescription = ''
-      KAKASI is the language processing filter to convert Kanji
-      characters to Hiragana, Katakana or Romaji and may be
-      helpful to read Japanese documents.
-    '';
-    homepage = "http://kakasi.namazu.org/";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-  };
-
   src = fetchurl {
-    url = "http://kakasi.namazu.org/stable/kakasi-${version}.tar.xz";
+    url = "http://kakasi.namazu.org/stable/kakasi-${finalAttrs.version}.tar.xz";
     sha256 = "1qry3xqb83pjgxp3my8b1sy77z4f0893h73ldrvdaky70cdppr9f";
   };
 
@@ -39,6 +24,9 @@ stdenv.mkDerivation rec {
     ./gettext-0.25.patch
   ];
 
+  nativeBuildInputs = [ autoreconfHook ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
+
   env = lib.optionalAttrs (!stdenv.cc.isClang) {
     NIX_CFLAGS_COMPILE = "-std=gnu17";
   };
@@ -52,4 +40,15 @@ stdenv.mkDerivation rec {
 
   doCheck = false; # fails 1 of 6 tests
 
-}
+  meta = {
+    description = "Kanji Kana Simple Inverter";
+    longDescription = ''
+      KAKASI is the language processing filter to convert Kanji
+      characters to Hiragana, Katakana or Romaji and may be
+      helpful to read Japanese documents.
+    '';
+    homepage = "http://kakasi.namazu.org/";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+  };
+})
