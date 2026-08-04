From: "Justin !" <just1602@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] anthy: 9100h -> 1.0.0.20260213
Date: Tue, 04 Aug 2026 02:17:11 +0000
Message-ID: <549008.patch.a32bca6cab15@nixpkgs.nixlore.dev>
In-Reply-To: <549008@nixpkgs.nixlore.dev>
References: <549008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549008/commits/a32bca6cab15fe7a327ec80c34e7c7de1084d1b0
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit also switched to a maintained fork.

Fixes: #117562
---
 pkgs/by-name/an/anthy/package.nix | 59 +++++++++++--------------------
 1 file changed, 21 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/an/anthy/package.nix b/pkgs/by-name/an/anthy/package.nix
index a3c3153c1c40..c747e167ec4d 100644
--- a/pkgs/by-name/an/anthy/package.nix
+++ b/pkgs/by-name/an/anthy/package.nix
@@ -1,39 +1,16 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  buildPackages,
+  fetchFromGitHub,
+  autoconf,
+  automake,
+  libtool,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "anthy";
-  version = "9100h";
-
-  postPatch = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    # for cross builds, copy build tools from the native package
-    cp -r "${buildPackages.anthy.dev}"/lib/internals/{mkdepgraph,.libs} depgraph/
-    cp -r "${buildPackages.anthy.dev}"/lib/internals/{mkworddic,.libs} mkworddic/
-    cp -r "${buildPackages.anthy.dev}"/lib/internals/{calctrans,.libs} calctrans/
-    cp -r "${buildPackages.anthy.dev}"/lib/internals/{mkfiledic,.libs} mkanthydic/
-    substituteInPlace mkworddic/Makefile.in \
-      --replace-fail 'anthy.wdic : mkworddic' 'anthy.wdic : ' \
-      --replace-fail 'all: ' 'all: anthy.wdic #'
-    substituteInPlace calctrans/Makefile.in \
-      --replace-fail '$(dict_source_files): $(srcdir)/corpus_info $(srcdir)/weak_words calctrans' \
-                     '$(dict_source_files): $(srcdir)/corpus_info $(srcdir)/weak_words' \
-      --replace-fail 'all-am: Makefile $(PROGRAMS) $(DATA)' 'all-am: $(DATA)'
-    substituteInPlace depgraph/Makefile.in \
-      --replace-fail 'anthy.dep : mkdepgraph' 'anthy.dep : ' \
-      --replace-fail 'all-am: Makefile $(PROGRAMS) $(DATA)' 'all-am: $(DATA)'
-    substituteInPlace mkanthydic/Makefile.in \
-      --replace-fail 'anthy.dic : mkfiledic' 'anthy.dic : ' \
-      --replace-fail 'all-am: Makefile $(PROGRAMS) $(SCRIPTS) $(DATA)' 'all-am: $(DATA)'
-  '';
-
-  outputs = [
-    "out"
-    "dev"
-  ];
+  version = "1.0.0.20260213";
+  __stucturedAttrs = true;
 
   meta = {
     description = "Hiragana text to Kana Kanji mixed text Japanese input method";
@@ -43,14 +20,20 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
   };
 
-  postFixup = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    # not relevant for installed package
-    mkdir "$dev/lib/internals"
-    cp -r depgraph/{mkdepgraph,.libs} mkworddic/{mkworddic,.libs} calctrans/{calctrans,.libs} mkanthydic/{mkfiledic,.libs} "$dev/lib/internals"
-  '';
-
-  src = fetchurl {
-    url = "mirror://osdn/anthy/37536/anthy-${finalAttrs.version}.tar.gz";
-    sha256 = "0ism4zibcsa5nl77wwi12vdsfjys3waxcphn1p5s7d0qy1sz0mnj";
+  src = fetchFromGitHub {
+    owner = "fujiwarat";
+    repo = "anthy-unicode";
+    rev = finalAttrs.version;
+    hash = "sha256-lyd6cvuddQa535ZXhng6iQbP9cwfPXWXBEsqOEsjkHI=";
   };
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    libtool
+  ];
+
+  configurePhase = ''
+    ./autogen.sh --prefix="$out"
+  '';
 })
