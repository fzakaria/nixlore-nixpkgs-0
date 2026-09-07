From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sdcc: 4.5.0 -> 4.6.0
Date: Mon, 07 Sep 2026 19:57:31 +0000
Message-ID: <561005.patch.de6c89b6f2b9@nixpkgs.nixlore.dev>
In-Reply-To: <561005@nixpkgs.nixlore.dev>
References: <561005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561005/commits/de6c89b6f2b9fe3113c36dc38d6b6cfdf72c5aba
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdcc/package.nix | 88 +++++++++++++-------------------
 1 file changed, 35 insertions(+), 53 deletions(-)

diff --git a/pkgs/by-name/sd/sdcc/package.nix b/pkgs/by-name/sd/sdcc/package.nix
index 5a3b4ed4dfb4..7d4b93136f0a 100644
--- a/pkgs/by-name/sd/sdcc/package.nix
+++ b/pkgs/by-name/sd/sdcc/package.nix
@@ -2,13 +2,10 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
-  autoconf,
   bison,
   boost,
   flex,
   gputils,
-  texinfo,
   zlib,
   withGputils ? false,
   excludePorts ? [ ],
@@ -18,86 +15,68 @@ assert
   lib.subtractLists [
     "ds390"
     "ds400"
-    "gbz80"
+    "ez80"
+    "f8"
+    "f8l"
     "hc08"
     "mcs51"
+    "mos6502"
+    "mos65c02"
+    "pdk13"
+    "pdk14"
+    "pdk15"
     "pic14"
     "pic16"
     "r2k"
+    "r2ka"
     "r3ka"
+    "r4k"
+    "r5k"
+    "r6k"
+    "r800"
     "s08"
+    "sm83"
     "stm8"
     "tlcs90"
-    "z80"
     "z180"
+    "z80"
+    "z80n"
   ] excludePorts == [ ];
 stdenv.mkDerivation (finalAttrs: {
   pname = "sdcc";
-  version = "4.5.0";
+  version = "4.6.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/sdcc/sdcc-src-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-1QMEN/tDa7HZOo29v7RrqqYGEzGPT7P1hx1ygV0e7YA=";
+    hash = "sha256-X9apPlmXzgF1aGj+NeRBCVz7Y3iUqAwmJRSmNAlJc7Y=";
   };
 
-  # TODO: sdcc version 4.5.0 does not currently produce a man output.
-  # Until the fix to sdcc's makefiles is released, this workaround
-  # conditionally withholds the man output on darwin.
-  #
-  # sdcc's tracking issue:
-  # <https://sourceforge.net/p/sdcc/bugs/3848/>
   outputs = [
     "out"
     "doc"
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     "man"
   ];
 
+  strictDeps = true;
   enableParallelBuilding = true;
 
+  # support/cpp is a gcc snapshot, which does not build with format hardening.
+  hardeningDisable = [ "format" ];
+
   nativeBuildInputs = [
-    autoconf
     bison
     flex
-  ];
-
-  buildInputs = [
-    boost
-    texinfo
-    zlib
   ]
   ++ lib.optionals withGputils [
+    # gpasm, gplink and gplib assemble and link the pic14/pic16 device libraries
     gputils
   ];
 
-  patches = [
-    # Fix build with gcc15
-    # https://sourceforge.net/p/sdcc/bugs/3846/
-    (fetchpatch {
-      name = "sdcc-fix-aslink-elf-signature.patch";
-      url = "https://src.fedoraproject.org/rpms/sdcc/raw/4a7c2a7e32369461eb451fc6f4d678a010135afc/f/sdcc-4.4.0-aslink.patch";
-      hash = "sha256-xGilNetecPBj2VV3ebmln5BKqs3OoWFf6y2S3TBTHMQ=";
-    })
+  buildInputs = [
+    boost
+    zlib
   ];
 
-  # sdcc 4.5.0 massively rewrote sim/ucsim/Makefile.in, and lost the `.PHONY`
-  # rule in the process. As a result, on macOS (which uses a case-insensitive
-  # filesystem), the INSTALL file keeps the `install` target in the ucsim
-  # directory from running. Nothing else creates the `man` output, causing the
-  # entire build to fail.
-  #
-  # TODO: remove this when updating to the next release - it's been fixed in
-  # upstream sdcc r15384 <https://sourceforge.net/p/sdcc/code/15384/>.
-
-  postPatch = ''
-    if grep -q '\.PHONY:.*install' sim/ucsim/Makefile.in; then
-      echo 'Upstream has added `.PHONY: install` rule; must remove `postPatch` from the Nix file.' >&2
-      exit 1
-    fi
-    echo '.PHONY: install' >> sim/ucsim/Makefile.in
-  '';
-
   configureFlags =
     let
       excludedPorts =
@@ -119,12 +98,15 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://sdcc.sourceforge.net/";
     description = "Small Device C Compiler";
     longDescription = ''
-      SDCC is a retargettable, optimizing ANSI - C compiler suite that targets
-      the Intel MCS51 based microprocessors (8031, 8032, 8051, 8052, etc.),
-      Maxim (formerly Dallas) DS80C390 variants, Freescale (formerly Motorola)
-      HC08 based (hc08, s08) and Zilog Z80 based MCUs (z80, z180, gbz80, Rabbit
-      2000/3000, Rabbit 3000A). Work is in progress on supporting the Microchip
-      PIC16 and PIC18 targets. It can be retargeted for other microprocessors.
+      SDCC is a free open source, retargettable, optimizing ISO C compiler suite
+      that targets a growing list of processors including the Intel MCS-51 based
+      microprocessors (8031, 8032, 8051, 8052, etc.), Maxim (formerly Dallas)
+      DS80C390 variants, Freescale (formerly Motorola) HC08 based (hc08, s08),
+      Zilog Z80 based MCUs (Z80, Z80N, Z180, SM83 (e.g. Game Boy), Rabbit 2000,
+      Rabbit 2000A/3000, Rabbit 3000A, TLCS-90, R800), STMicroelectronics STM8,
+      Padauk PDK14 and PDK15 and MOS 6502. Work is in progress on supporting the
+      Padauk PDK13 target. There are unmaintained Microchip PIC16 and PIC18
+      targets. It can be retargeted for other microprocessors.
     '';
     license = if withGputils then lib.licenses.unfreeRedistributable else lib.licenses.gpl2Plus;
     mainProgram = "sdcc";
