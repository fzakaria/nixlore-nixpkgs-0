From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: 304 -> 306 - add missing dexdump, 7z, and asar packages - add perl version of doc2txt-pl - add lipo and otool through cctools - upgrade diffoscope to 306 - move and test diffoscopeMinimal override to by-name - fix skipped abootimg test
Date: Tue, 07 Oct 2025 19:07:59 +0000
Message-ID: <449613.patch.9fbfceba6b44@nixpkgs.nixlore.dev>
In-Reply-To: <449613@nixpkgs.nixlore.dev>
References: <449613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449613/commits/9fbfceba6b44dff135654140091521bb70184aba
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dexdump/package.nix           | 27 +++++++++++++
 pkgs/by-name/di/diffoscope/package.nix        | 16 +++++++-
 pkgs/by-name/di/diffoscopeMinimal/package.nix |  7 ++++
 pkgs/by-name/do/docx2txt-pl/package.nix       | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 86 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/de/dexdump/package.nix
 create mode 100644 pkgs/by-name/di/diffoscopeMinimal/package.nix
 create mode 100644 pkgs/by-name/do/docx2txt-pl/package.nix

diff --git a/pkgs/by-name/de/dexdump/package.nix b/pkgs/by-name/de/dexdump/package.nix
new file mode 100644
index 000000000000..7cc395002ac0
--- /dev/null
+++ b/pkgs/by-name/de/dexdump/package.nix
@@ -0,0 +1,27 @@
+{
+  androidenv,
+  stdenv,
+  lib,
+}:
+let
+  buildTools = builtins.head androidenv.androidPkgs.build-tools;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dexdump";
+  version = "36.0.0";
+
+  dontUnpack = true;
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    ln -s ${buildTools}/libexec/android-sdk/build-tools/${finalAttrs.version}/dexdump \
+      $out/bin/dexdump
+  '';
+
+  meta = {
+    description = "Dexdump from Android SDK build-tools";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index 3fe649e98b41..e094fa28d5b3 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -1,23 +1,28 @@
 {
   lib,
   stdenv,
+  p7zip,
   aapt,
   abootimg,
   acl,
   apksigcopier,
   apksigner,
   apktool,
+  asar,
   binutils-unwrapped-all-targets,
   bzip2,
   cbfstool,
+  cctools,
   cdrkit,
   colord,
   colordiff,
   coreutils,
   cpio,
   db,
+  dexdump,
   diffutils,
   docutils,
+  docx2txt-pl,
   dtc,
   e2fsprogs,
   enableBloat ? true,
@@ -162,7 +167,9 @@ python.pkgs.buildPythonApplication rec {
   # Packages which are marked broken for a platform are not automatically filtered to avoid accidentally removing them without noticing it.
   pythonPath = lib.filter (lib.meta.availableOn stdenv.hostPlatform) (
     [
+      abootimg
       acl
+      asar
       binutils-unwrapped-all-targets
       bzip2
       cdrkit
@@ -185,6 +192,7 @@ python.pkgs.buildPythonApplication rec {
       lz4
       lzip
       openssl
+      p7zip
       pgpdump
       sng
       sqlite
@@ -218,6 +226,7 @@ python.pkgs.buildPythonApplication rec {
         apktool
         cbfstool
         colord
+        dexdump
         enjarify
         ffmpeg
         fpc
@@ -226,7 +235,7 @@ python.pkgs.buildPythonApplication rec {
         giflib
         gnumeric
         gnupg
-        hdf5
+        hdf5.bin
         imagemagick
         jdk8
         libcaca
@@ -247,6 +256,7 @@ python.pkgs.buildPythonApplication rec {
         wabt
         xmlbeans
         binwalk
+        docx2txt-pl
       ]
       ++ (with python.pkgs; [
         androguard
@@ -255,10 +265,12 @@ python.pkgs.buildPythonApplication rec {
         h5py
         pdfminer-six
         r2pipe
-        # docx2txt, nixpkgs packages another project named the same, which does not work
       ])
       # oggvideotools is broken on Darwin, please put it back when it will be fixed?
       ++ lib.optionals stdenv.hostPlatform.isLinux [ oggvideotools ]
+      # Add lipo and otool
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools ]
+
     )
   );
 
diff --git a/pkgs/by-name/di/diffoscopeMinimal/package.nix b/pkgs/by-name/di/diffoscopeMinimal/package.nix
new file mode 100644
index 000000000000..e75b20a6a8a0
--- /dev/null
+++ b/pkgs/by-name/di/diffoscopeMinimal/package.nix
@@ -0,0 +1,7 @@
+{
+  diffoscope,
+}:
+
+diffoscope.override {
+  enableBloat = false;
+}
diff --git a/pkgs/by-name/do/docx2txt-pl/package.nix b/pkgs/by-name/do/docx2txt-pl/package.nix
new file mode 100644
index 000000000000..8bcbde7fd391
--- /dev/null
+++ b/pkgs/by-name/do/docx2txt-pl/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  perl,
+  unzip,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "docx2txt-pl";
+  version = "1.4";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/docx2txt/docx2txt-${finalAttrs.version}.tgz";
+    sha256 = "sha256-spd1KRCkBMFDXnA9Wu20VxIivXWfoxbIatjIu+WMbRs=";
+  };
+
+  buildInputs = [ perl ];
+
+  dontBuild = true;
+
+  patchPhase = ''
+    substituteInPlace docx2txt.pl \
+      --replace '/usr/bin/unzip' '${unzip}/bin/unzip'
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp docx2txt.pl $out/bin/docx2txt
+    chmod +x $out/bin/docx2txt
+  '';
+
+  meta = {
+    description = "Perl-based docx2txt script (SourceForge version)";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e48ec77acdb..93ba53055811 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2239,10 +2239,6 @@ with pkgs;
 
   deluge-2_x = deluge;
 
-  diffoscopeMinimal = diffoscope.override {
-    enableBloat = false;
-  };
-
   diffutils = callPackage ../tools/text/diffutils { };
 
   drone = callPackage ../development/tools/continuous-integration/drone { };
