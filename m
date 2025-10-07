From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] mbt: move to by-name
Date: Tue, 07 Oct 2025 19:29:36 +0000
Message-ID: <449618.patch.c76d7e78e652@nixpkgs.nixlore.dev>
In-Reply-To: <449618@nixpkgs.nixlore.dev>
References: <449618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449618/commits/c76d7e78e652487c6eb7412793adbae27e28930b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mb/mbt/mbt-add-libxml2-dep.patch | 13 ++++
 pkgs/by-name/mb/mbt/package.nix               | 61 +++++++++++++++++++
 .../mbt-add-libxml2-dep.patch                 | 13 ----
 .../libraries/languagemachines/mbt.nix        | 60 ------------------
 .../libraries/languagemachines/packages.nix   |  2 +-
 .../release-info/LanguageMachines-mbt.json    |  5 --
 6 files changed, 75 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/by-name/mb/mbt/mbt-add-libxml2-dep.patch
 create mode 100644 pkgs/by-name/mb/mbt/package.nix
 delete mode 100644 pkgs/development/libraries/languagemachines/mbt-add-libxml2-dep.patch
 delete mode 100644 pkgs/development/libraries/languagemachines/mbt.nix
 delete mode 100644 pkgs/development/libraries/languagemachines/release-info/LanguageMachines-mbt.json

diff --git a/pkgs/by-name/mb/mbt/mbt-add-libxml2-dep.patch b/pkgs/by-name/mb/mbt/mbt-add-libxml2-dep.patch
new file mode 100644
index 000000000000..9037f1093bb9
--- /dev/null
+++ b/pkgs/by-name/mb/mbt/mbt-add-libxml2-dep.patch
@@ -0,0 +1,13 @@
+--- a/configure.ac	2017-06-12 06:48:15.000000000 +0200
++++ b/configure.ac	2017-06-12 06:50:06.000000000 +0200
+@@ -76,6 +76,10 @@
+ CXXFLAGS="$CXXFLAGS $ticcutils_CFLAGS"
+ LIBS="$LIBS $ticcutils_LIBS"
+ 
++PKG_CHECK_MODULES([libxml2], [libxml-2.0 >= 2.6.16] )
++CXXFLAGS="$CXXFLAGS $libxml2_CFLAGS"
++LIBS="$LIBS $libxml2_LIBS"
++
+ AC_CONFIG_FILES([
+   Makefile
+   mbt.pc
diff --git a/pkgs/by-name/mb/mbt/package.nix b/pkgs/by-name/mb/mbt/package.nix
new file mode 100644
index 000000000000..5a5674c1ddb4
--- /dev/null
+++ b/pkgs/by-name/mb/mbt/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gitUpdater,
+  autoreconfHook,
+  bzip2,
+  libtar,
+  libtool,
+  pkg-config,
+  autoconf-archive,
+  libxml2,
+  ticcutils,
+  timbl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mbt";
+  version = "3.2.16";
+
+  src = fetchFromGitHub {
+    owner = "LanguageMachines";
+    repo = "mbt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-O/LhLWgLwDctkRYjds+AM9fGMIRX3eCnJhRIXyVrJ04=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
+  buildInputs = [
+    bzip2
+    libtar
+    libtool
+    autoconf-archive
+    libxml2
+    ticcutils
+    timbl
+  ];
+  patches = [ ./mbt-add-libxml2-dep.patch ];
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+  };
+
+  meta = with lib; {
+    description = "Memory Based Tagger";
+    homepage = "https://languagemachines.github.io/mbt/";
+    license = licenses.gpl3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ roberth ];
+
+    longDescription = ''
+      MBT is a memory-based tagger-generator and tagger in one. The tagger-generator part can generate a sequence tagger on the basis of a training set of tagged sequences; the tagger part can tag new sequences. MBT can, for instance, be used to generate part-of-speech taggers or chunkers for natural language processing. It has also been used for named-entity recognition, information extraction in domain-specific texts, and disfluency chunking in transcribed speech.
+
+      Mbt is used by Frog for Dutch tagging.
+    '';
+  };
+
+})
diff --git a/pkgs/development/libraries/languagemachines/mbt-add-libxml2-dep.patch b/pkgs/development/libraries/languagemachines/mbt-add-libxml2-dep.patch
deleted file mode 100644
index 9037f1093bb9..000000000000
--- a/pkgs/development/libraries/languagemachines/mbt-add-libxml2-dep.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- a/configure.ac	2017-06-12 06:48:15.000000000 +0200
-+++ b/configure.ac	2017-06-12 06:50:06.000000000 +0200
-@@ -76,6 +76,10 @@
- CXXFLAGS="$CXXFLAGS $ticcutils_CFLAGS"
- LIBS="$LIBS $ticcutils_LIBS"
- 
-+PKG_CHECK_MODULES([libxml2], [libxml-2.0 >= 2.6.16] )
-+CXXFLAGS="$CXXFLAGS $libxml2_CFLAGS"
-+LIBS="$LIBS $libxml2_LIBS"
-+
- AC_CONFIG_FILES([
-   Makefile
-   mbt.pc
diff --git a/pkgs/development/libraries/languagemachines/mbt.nix b/pkgs/development/libraries/languagemachines/mbt.nix
deleted file mode 100644
index 51238615f9e9..000000000000
--- a/pkgs/development/libraries/languagemachines/mbt.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  automake,
-  autoconf,
-  bzip2,
-  libtar,
-  libtool,
-  pkg-config,
-  autoconf-archive,
-  libxml2,
-  languageMachines,
-}:
-
-let
-  release = lib.importJSON ./release-info/LanguageMachines-mbt.json;
-in
-
-stdenv.mkDerivation {
-  pname = "mbt";
-  version = release.version;
-  src = fetchurl {
-    inherit (release) url sha256;
-    name = "mbt-${release.version}.tar.gz";
-  };
-  nativeBuildInputs = [
-    pkg-config
-    automake
-    autoconf
-  ];
-  buildInputs = [
-    bzip2
-    libtar
-    libtool
-    autoconf-archive
-    libxml2
-    languageMachines.ticcutils
-    languageMachines.timbl
-  ];
-  patches = [ ./mbt-add-libxml2-dep.patch ];
-  preConfigure = ''
-    sh bootstrap.sh
-  '';
-
-  meta = with lib; {
-    description = "Memory Based Tagger";
-    homepage = "https://languagemachines.github.io/mbt/";
-    license = licenses.gpl3;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ roberth ];
-
-    longDescription = ''
-      MBT is a memory-based tagger-generator and tagger in one. The tagger-generator part can generate a sequence tagger on the basis of a training set of tagged sequences; the tagger part can tag new sequences. MBT can, for instance, be used to generate part-of-speech taggers or chunkers for natural language processing. It has also been used for named-entity recognition, information extraction in domain-specific texts, and disfluency chunking in transcribed speech.
-
-      Mbt is used by Frog for Dutch tagging.
-    '';
-  };
-
-}
diff --git a/pkgs/development/libraries/languagemachines/packages.nix b/pkgs/development/libraries/languagemachines/packages.nix
index b037ec548ecc..a951cea084b3 100644
--- a/pkgs/development/libraries/languagemachines/packages.nix
+++ b/pkgs/development/libraries/languagemachines/packages.nix
@@ -10,7 +10,7 @@ in
   uctodata = pkgs.uctodata;
   timbl = pkgs.timbl;
   timblserver = pkgs.timblserver;
-  mbt = callPackage ./mbt.nix { };
+  mbt = pkgs.mbt;
   frog = callPackage ./frog.nix { inherit icu; };
   frogdata = callPackage ./frogdata.nix { };
 
diff --git a/pkgs/development/libraries/languagemachines/release-info/LanguageMachines-mbt.json b/pkgs/development/libraries/languagemachines/release-info/LanguageMachines-mbt.json
deleted file mode 100644
index f1bbff47a28e..000000000000
--- a/pkgs/development/libraries/languagemachines/release-info/LanguageMachines-mbt.json
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  "version": "v3.2.16",
-  "url": "https://api.github.com/repos/LanguageMachines/mbt/tarball/v3.2.16",
-  "sha256": "0f9f5l84m0lmmv4km9myn3yhy67jbmk3qn2fi40dy025gx4l0x3x"
-}
