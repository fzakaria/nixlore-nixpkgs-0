From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/24] brgenml1lpr: migrate to by-name, use autoPatchelfHook
Date: Wed, 18 Mar 2026 01:21:38 +0000
Message-ID: <500886.patch.df71ab8dcef1@nixpkgs.nixlore.dev>
In-Reply-To: <500886@nixpkgs.nixlore.dev>
References: <500886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500886/commits/df71ab8dcef1eece83c0e2e7cc29e2175a6d8fba
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 pkgs/by-name/br/brgenml1lpr/package.nix       |  95 +++++++++++++++
 .../misc/cups/drivers/brgenml1lpr/default.nix | 109 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 95 insertions(+), 111 deletions(-)
 create mode 100644 pkgs/by-name/br/brgenml1lpr/package.nix
 delete mode 100644 pkgs/misc/cups/drivers/brgenml1lpr/default.nix

diff --git a/pkgs/by-name/br/brgenml1lpr/package.nix b/pkgs/by-name/br/brgenml1lpr/package.nix
new file mode 100644
index 000000000000..9124591561eb
--- /dev/null
+++ b/pkgs/by-name/br/brgenml1lpr/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  fetchurl,
+  pkgsi686Linux,
+}:
+
+/*
+    [Setup instructions](http://support.brother.com/g/s/id/linux/en/instruction_prn1a.html).
+
+    URI example
+     ~  `lpd://BRW0080927AFBCE/binary_p1`
+
+    Logging
+    -------
+
+    `/tmp/br_lpdfilter_ml1.log` when `$ENV{LPD_DEBUG} > 0` in `filter_BrGenML1`
+    which is activated automatically when `DEBUG > 0` in `brother_lpdwrapper_BrGenML1`
+    from the cups wrapper.
+
+    Issues
+    ------
+
+     -  filter_BrGenML1 ln 196 `my $GHOST_SCRIPT=`which gs`;`
+
+        `GHOST_SCRIPT` is empty resulting in an empty `/tmp/br_lpdfilter_ml1_gsout.dat` file.
+        See `/tmp/br_lpdfilter_ml1.log` for the executed command.
+
+    Notes
+    -----
+
+     -  The `setupPrintcap` has totally no use in our context.
+*/
+
+pkgsi686Linux.stdenv.mkDerivation rec {
+  pname = "brgenml1lpr";
+  version = "3.1.0-1";
+
+  src = fetchurl {
+    url = "https://download.brother.com/welcome/dlf101123/brgenml1lpr-${version}.i386.deb";
+    sha256 = "0zdvjnrjrz9sba0k525linxp55lr4cyivfhqbkq1c11br2nvy09f";
+  };
+
+  unpackPhase = ''
+    ar x $src
+    tar xfvz data.tar.gz
+  '';
+
+  nativeBuildInputs = [
+    pkgsi686Linux.makeWrapper
+    pkgsi686Linux.autoPatchelfHook
+  ];
+
+  buildInputs = [
+    pkgsi686Linux.cups
+    pkgsi686Linux.perl
+    pkgsi686Linux.stdenv.cc.libc
+    pkgsi686Linux.ghostscript
+    pkgsi686Linux.which
+  ];
+
+  dontBuild = true;
+
+  patchPhase = ''
+    INFDIR=opt/brother/Printers/BrGenML1/inf
+    LPDDIR=opt/brother/Printers/BrGenML1/lpd
+
+    # Setup max debug log by default.
+    substituteInPlace $LPDDIR/filter_BrGenML1 \
+      --replace "BR_PRT_PATH =~" "BR_PRT_PATH = \"$out/opt/brother/Printers/BrGenML1\"; #" \
+      --replace "PRINTER =~" "PRINTER = \"BrGenML1\"; #"
+  '';
+
+  installPhase = ''
+    INFDIR=opt/brother/Printers/BrGenML1/inf
+    LPDDIR=opt/brother/Printers/BrGenML1/lpd
+
+    mkdir -p $out/$INFDIR
+    cp -rp $INFDIR/* $out/$INFDIR
+    mkdir -p $out/$LPDDIR
+    cp -rp $LPDDIR/* $out/$LPDDIR
+
+    wrapProgram $out/$LPDDIR/filter_BrGenML1 \
+      --prefix PATH ":" "${pkgsi686Linux.ghostscript}/bin" \
+      --prefix PATH ":" "${pkgsi686Linux.which}/bin"
+  '';
+
+  meta = {
+    description = "Brother BrGenML1 LPR driver";
+    homepage = "http://www.brother.com";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.unfreeRedistributable;
+    maintainers = with lib.maintainers; [ jraygauthier ];
+  };
+}
diff --git a/pkgs/misc/cups/drivers/brgenml1lpr/default.nix b/pkgs/misc/cups/drivers/brgenml1lpr/default.nix
deleted file mode 100644
index c0dc26a5dfdc..000000000000
--- a/pkgs/misc/cups/drivers/brgenml1lpr/default.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cups,
-  perl,
-  ghostscript,
-  which,
-  makeWrapper,
-}:
-
-/*
-    [Setup instructions](http://support.brother.com/g/s/id/linux/en/instruction_prn1a.html).
-
-    URI example
-     ~  `lpd://BRW0080927AFBCE/binary_p1`
-
-    Logging
-    -------
-
-    `/tmp/br_lpdfilter_ml1.log` when `$ENV{LPD_DEBUG} > 0` in `filter_BrGenML1`
-    which is activated automatically when `DEBUG > 0` in `brother_lpdwrapper_BrGenML1`
-    from the cups wrapper.
-
-    Issues
-    ------
-
-     -  filter_BrGenML1 ln 196 `my $GHOST_SCRIPT=`which gs`;`
-
-        `GHOST_SCRIPT` is empty resulting in an empty `/tmp/br_lpdfilter_ml1_gsout.dat` file.
-        See `/tmp/br_lpdfilter_ml1.log` for the executed command.
-
-    Notes
-    -----
-
-     -  The `setupPrintcap` has totally no use in our context.
-*/
-
-let
-  myPatchElf = file: ''
-    patchelf --set-interpreter \
-      ${stdenv.cc.libc}/lib/ld-linux${lib.optionalString stdenv.hostPlatform.is64bit "-x86-64"}.so.2 \
-      ${file}
-  '';
-in
-stdenv.mkDerivation rec {
-  pname = "brgenml1lpr";
-  version = "3.1.0-1";
-
-  src = fetchurl {
-    url = "https://download.brother.com/welcome/dlf101123/brgenml1lpr-${version}.i386.deb";
-    sha256 = "0zdvjnrjrz9sba0k525linxp55lr4cyivfhqbkq1c11br2nvy09f";
-  };
-
-  unpackPhase = ''
-    ar x $src
-    tar xfvz data.tar.gz
-  '';
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [
-    cups
-    perl
-    stdenv.cc.libc
-    ghostscript
-    which
-  ];
-
-  dontBuild = true;
-
-  patchPhase = ''
-    INFDIR=opt/brother/Printers/BrGenML1/inf
-    LPDDIR=opt/brother/Printers/BrGenML1/lpd
-
-    # Setup max debug log by default.
-    substituteInPlace $LPDDIR/filter_BrGenML1 \
-      --replace "BR_PRT_PATH =~" "BR_PRT_PATH = \"$out/opt/brother/Printers/BrGenML1\"; #" \
-      --replace "PRINTER =~" "PRINTER = \"BrGenML1\"; #"
-
-    ${myPatchElf "$INFDIR/braddprinter"}
-    ${myPatchElf "$LPDDIR/brprintconflsr3"}
-    ${myPatchElf "$LPDDIR/rawtobr3"}
-  '';
-
-  installPhase = ''
-    INFDIR=opt/brother/Printers/BrGenML1/inf
-    LPDDIR=opt/brother/Printers/BrGenML1/lpd
-
-    mkdir -p $out/$INFDIR
-    cp -rp $INFDIR/* $out/$INFDIR
-    mkdir -p $out/$LPDDIR
-    cp -rp $LPDDIR/* $out/$LPDDIR
-
-    wrapProgram $out/$LPDDIR/filter_BrGenML1 \
-      --prefix PATH ":" "${ghostscript}/bin" \
-      --prefix PATH ":" "${which}/bin"
-  '';
-
-  dontPatchELF = true;
-
-  meta = {
-    description = "Brother BrGenML1 LPR driver";
-    homepage = "http://www.brother.com";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = lib.platforms.linux;
-    license = lib.licenses.unfreeRedistributable;
-    maintainers = with lib.maintainers; [ jraygauthier ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 571b4ff06f78..8fffa0500964 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11105,8 +11105,6 @@ with pkgs;
 
   ### MISC
 
-  brgenml1lpr = pkgsi686Linux.callPackage ../misc/cups/drivers/brgenml1lpr { };
-
   foomatic-db-ppds-withNonfreeDb = callPackage ../by-name/fo/foomatic-db-ppds/package.nix {
     withNonfreeDb = true;
   };
