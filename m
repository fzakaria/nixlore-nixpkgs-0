From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svox: combine with picotts
Date: Wed, 04 Mar 2026 23:36:50 +0000
Message-ID: <496725.patch.b0d699845301@nixpkgs.nixlore.dev>
In-Reply-To: <496725@nixpkgs.nixlore.dev>
References: <496725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496725/commits/b0d699845301dfb701503a4f8b6f9f39bece4254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They where packaged from the same source, one using the upstream Android
library name, the other the new project name. Lets combine them into
one.
---
 .../pi/picotts/fix-compilation-darwin.patch   | 15 +++++++
 pkgs/by-name/pi/picotts/package.nix           | 34 ++++++++-------
 pkgs/by-name/sp/speechd/package.nix           |  7 ++--
 .../sv/svox/fix-compilation-darwin.patch      | 15 -------
 pkgs/by-name/sv/svox/package.nix              | 42 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 6 files changed, 39 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/by-name/pi/picotts/fix-compilation-darwin.patch
 delete mode 100644 pkgs/by-name/sv/svox/fix-compilation-darwin.patch
 delete mode 100644 pkgs/by-name/sv/svox/package.nix

diff --git a/pkgs/by-name/pi/picotts/fix-compilation-darwin.patch b/pkgs/by-name/pi/picotts/fix-compilation-darwin.patch
new file mode 100644
index 000000000000..84f1aa3e7e65
--- /dev/null
+++ b/pkgs/by-name/pi/picotts/fix-compilation-darwin.patch
@@ -0,0 +1,15 @@
+diff --git a/pico/lib/picopltf.h b/pico/lib/picopltf.h
+index 9b7cffd..f0f129b 100644
+--- a/pico/lib/picopltf.h
++++ b/pico/lib/picopltf.h
+@@ -70,6 +70,10 @@
+ #define __BYTE_ORDER _BYTE_ORDER
+ #define __BIG_ENDIAN _BIG_ENDIAN
+ #include <sys/endian.h>
++#elif (PICO_PLATFORM == PICO_MacOSX)
++#define __BYTE_ORDER BYTE_ORDER
++#define __BIG_ENDIAN BIG_ENDIAN
++#include <machine/endian.h>
+ #else
+ #include <endian.h>
+ #endif
diff --git a/pkgs/by-name/pi/picotts/package.nix b/pkgs/by-name/pi/picotts/package.nix
index cd3f9c3764e6..3c45f83304bd 100644
--- a/pkgs/by-name/pi/picotts/package.nix
+++ b/pkgs/by-name/pi/picotts/package.nix
@@ -2,38 +2,44 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  autoconf,
-  automake,
-  libtool,
+  autoreconfHook,
   popt,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "picotts";
-  version = "0-unstable-2018-10-19";
+  version = "0-unstable-2021-05-06";
 
   src = fetchFromGitHub {
+    owner = "ihuguet";
     repo = "picotts";
-    owner = "naggety";
-    rev = "2f86050dc5da9ab68fc61510b594d8e6975c4d2d";
-    sha256 = "1k2mdv9llkh77jr4qr68yf0zgjqk87np35fgfmnc3rpdp538sccl";
+    rev = "21089d223e177ba3cb7e385db8613a093dff74b5";
+    sha256 = "sha256-NmmYa3mVUSMsLC1blFAET3zLY66anGY2ff6ZQ424h1s=";
   };
+
+  patches = [
+    # upstream PR: https://github.com/ihuguet/picotts/pull/14
+    ./fix-compilation-darwin.patch
+  ];
+
+  postPatch = ''
+    cd pico
+  '';
+
   nativeBuildInputs = [
-    autoconf
-    automake
+    autoreconfHook
   ];
+
   buildInputs = [
-    libtool
     popt
   ];
-  sourceRoot = "${finalAttrs.src.name}/pico";
-  preConfigure = "./autogen.sh";
+
   meta = {
     description = "Text to speech voice sinthesizer from SVox";
-    homepage = "https://github.com/naggety/picotts";
+    homepage = "https://github.com/ihuguet/picotts";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.canndrew ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     mainProgram = "pico2wave";
   };
 })
diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
index cb10fc36fa1f..c18482000427 100644
--- a/pkgs/by-name/sp/speechd/package.nix
+++ b/pkgs/by-name/sp/speechd/package.nix
@@ -16,7 +16,6 @@
   glib,
   dotconf,
   libsndfile,
-  runtimeShell,
   withLibao ? true,
   libao,
   withPulse ? false,
@@ -32,7 +31,7 @@
   pcaudiolib,
   mbrola,
   withPico ? true,
-  svox,
+  picotts,
   libsOnly ? false,
 }:
 
@@ -100,7 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
     flite
   ]
   ++ lib.optionals withPico [
-    svox
+    picotts
   ];
 
   pythonPath = [
@@ -134,7 +133,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = lib.optionalString withPico ''
-    substituteInPlace src/modules/pico.c --replace "/usr/share/pico/lang" "${svox}/share/pico/lang"
+    substituteInPlace src/modules/pico.c --replace "/usr/share/pico/lang" "${picotts}/share/pico/lang"
   '';
 
   installFlags = [
diff --git a/pkgs/by-name/sv/svox/fix-compilation-darwin.patch b/pkgs/by-name/sv/svox/fix-compilation-darwin.patch
deleted file mode 100644
index 84f1aa3e7e65..000000000000
--- a/pkgs/by-name/sv/svox/fix-compilation-darwin.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/pico/lib/picopltf.h b/pico/lib/picopltf.h
-index 9b7cffd..f0f129b 100644
---- a/pico/lib/picopltf.h
-+++ b/pico/lib/picopltf.h
-@@ -70,6 +70,10 @@
- #define __BYTE_ORDER _BYTE_ORDER
- #define __BIG_ENDIAN _BIG_ENDIAN
- #include <sys/endian.h>
-+#elif (PICO_PLATFORM == PICO_MacOSX)
-+#define __BYTE_ORDER BYTE_ORDER
-+#define __BIG_ENDIAN BIG_ENDIAN
-+#include <machine/endian.h>
- #else
- #include <endian.h>
- #endif
diff --git a/pkgs/by-name/sv/svox/package.nix b/pkgs/by-name/sv/svox/package.nix
deleted file mode 100644
index 6c329a30c110..000000000000
--- a/pkgs/by-name/sv/svox/package.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  popt,
-}:
-
-stdenv.mkDerivation {
-  pname = "svox";
-  version = "0-unstable-2021-05-06";
-
-  # basically took the source code from android and borrowed autotool patches from debian
-  src = fetchFromGitHub {
-    owner = "naggety";
-    repo = "picotts";
-    rev = "21089d223e177ba3cb7e385db8613a093dff74b5";
-    hash = "sha256-NmmYa3mVUSMsLC1blFAET3zLY66anGY2ff6ZQ424h1s=";
-  };
-
-  patches = [
-    # upstream PR: https://github.com/ihuguet/picotts/pull/14
-    ./fix-compilation-darwin.patch
-  ];
-
-  postPatch = ''
-    cd pico
-  '';
-
-  buildInputs = [ popt ];
-
-  nativeBuildInputs = [ autoreconfHook ];
-
-  meta = {
-    description = "Text-to-speech engine";
-    homepage = "https://android.googlesource.com/platform/external/svox";
-    platforms = lib.platforms.unix;
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-    mainProgram = "pico2wave";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 54bd0b221857..276b7f6e249f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1859,6 +1859,7 @@ mapAliases {
   superTux = warnAlias "'superTux' has been renamed to 'supertux'" supertux; # Added 2026-02-12
   superTuxKart = warnAlias "'superTuxKart' has been renamed to 'supertuxkart'" supertuxkart; # Added 2026-02-12
   surge-XT = warnAlias "'surge-XT' has been renamed to 'surge-xt'" surge-xt; # Added 2026-02-12
+  svox = warnAlias "'svox' has been renamed to/replaced by 'picotts'" picotts; # Added 2026-03-04
   svt-av1-psy = warnAlias "'svt-av1-psy' has been replaced by 'svt-av1-psyex'" svt-av1-psyex; # Added 2026-01-10
   swig4 = throw "'swig4' has been renamed to/replaced by 'swig'"; # Converted to throw 2025-10-27
   swiProlog = throw "'swiProlog' has been renamed to/replaced by 'swi-prolog'"; # Converted to throw 2025-10-27
