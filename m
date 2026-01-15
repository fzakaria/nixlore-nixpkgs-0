From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] darkice: 1.5 -> 1.6 and migrate to fetchFromGitHub and finalAttrs
Date: Thu, 15 Jan 2026 09:20:04 +0000
Message-ID: <480307.patch.3581e7edcb95@nixpkgs.nixlore.dev>
In-Reply-To: <480307@nixpkgs.nixlore.dev>
References: <480307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480307/commits/3581e7edcb9505712c8dd2ce006e70506e987cbd
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../da/darkice/fix-undeclared-memmove.patch   | 13 ---------
 pkgs/by-name/da/darkice/package.nix           | 27 ++++++++++---------
 2 files changed, 15 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/by-name/da/darkice/fix-undeclared-memmove.patch

diff --git a/pkgs/by-name/da/darkice/fix-undeclared-memmove.patch b/pkgs/by-name/da/darkice/fix-undeclared-memmove.patch
deleted file mode 100644
index 9b8baf9701d3..000000000000
--- a/pkgs/by-name/da/darkice/fix-undeclared-memmove.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/FaacEncoder.cpp b/src/FaacEncoder.cpp
-index 1100226..3ab1805 100644
---- a/src/FaacEncoder.cpp
-+++ b/src/FaacEncoder.cpp
-@@ -36,7 +36,7 @@
- // compile the whole file only if faac support configured in
- #ifdef HAVE_FAAC_LIB
- 
--
-+#include <string.h>
- 
- #include "Exception.h"
- #include "Util.h"
diff --git a/pkgs/by-name/da/darkice/package.nix b/pkgs/by-name/da/darkice/package.nix
index 7701433b367a..1a6a8e94226e 100644
--- a/pkgs/by-name/da/darkice/package.nix
+++ b/pkgs/by-name/da/darkice/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   pkg-config,
   libjack2,
   alsa-lib,
@@ -12,18 +12,25 @@
   libopus,
   libvorbis,
   libsamplerate,
+  autoreconfHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "darkice";
-  version = "1.5";
+  version = "1.6";
 
-  src = fetchurl {
-    url = "https://github.com/rafael2k/darkice/releases/download/v${version}/darkice-${version}.tar.gz";
-    sha256 = "sha256-GLTEVzp8z+CcEJTrV5gVniqYkhBupi11OTP28qdGBY4=";
+  src = fetchFromGitHub {
+    owner = "rafael2k";
+    repo = "darkice";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-THsw7N80hkcKQmU3spUhTEuCHbGw+pkh3MPp5Isnk7c=";
   };
+  sourceRoot = "source/darkice/trunk";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
   buildInputs = [
     libopus
     libvorbis
@@ -35,15 +42,11 @@ stdenv.mkDerivation rec {
     lame
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-fpermissive";
-
   configureFlags = [
     "--with-faac-prefix=${faac}"
     "--with-lame-prefix=${lame.lib}"
   ];
 
-  patches = [ ./fix-undeclared-memmove.patch ];
-
   enableParallelBuilding = true;
 
   meta = {
@@ -52,4 +55,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ ikervagyok ];
   };
-}
+})
