From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] uctodata: move to by-name
Date: Tue, 07 Oct 2025 19:29:32 +0000
Message-ID: <449618.patch.12a7f7384e3b@nixpkgs.nixlore.dev>
In-Reply-To: <449618@nixpkgs.nixlore.dev>
References: <449618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449618/commits/12a7f7384e3bd0d2e15d66be5d73e23b6a5561e4
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/uctodata/package.nix          | 51 +++++++++++++++++++
 .../libraries/languagemachines/packages.nix   |  2 +-
 .../LanguageMachines-uctodata.json            |  5 --
 .../libraries/languagemachines/uctodata.nix   | 48 -----------------
 4 files changed, 52 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/by-name/uc/uctodata/package.nix
 delete mode 100644 pkgs/development/libraries/languagemachines/release-info/LanguageMachines-uctodata.json
 delete mode 100644 pkgs/development/libraries/languagemachines/uctodata.nix

diff --git a/pkgs/by-name/uc/uctodata/package.nix b/pkgs/by-name/uc/uctodata/package.nix
new file mode 100644
index 000000000000..d264d93df070
--- /dev/null
+++ b/pkgs/by-name/uc/uctodata/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gitUpdater,
+  autoreconfHook,
+  libtool,
+  pkg-config,
+  autoconf-archive,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "uctodata";
+  version = "0.4";
+
+  src = fetchFromGitHub {
+    owner = "LanguageMachines";
+    repo = "uctodata";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4P9icZSm+DYGxGobSGzSExTv+ZQaLjkJ0gvOI27byRk=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    libtool
+    autoconf-archive
+  ];
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+  };
+
+  meta = with lib; {
+    description = "Rule-based tokenizer for natural language";
+    homepage = "https://languagemachines.github.io/ucto/";
+    license = licenses.gpl3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ roberth ];
+
+    longDescription = ''
+      Ucto tokenizes text files: it separates words from punctuation, and splits sentences. It offers several other basic preprocessing steps such as changing case that you can all use to make your text suited for further processing such as indexing, part-of-speech tagging, or machine translation.
+
+      Ucto comes with tokenisation rules for several languages and can be easily extended to suit other languages. It has been incorporated for tokenizing Dutch text in Frog, a Dutch morpho-syntactic processor.
+    '';
+  };
+
+})
diff --git a/pkgs/development/libraries/languagemachines/packages.nix b/pkgs/development/libraries/languagemachines/packages.nix
index f279dfdeca39..9e4d150d2dcd 100644
--- a/pkgs/development/libraries/languagemachines/packages.nix
+++ b/pkgs/development/libraries/languagemachines/packages.nix
@@ -7,7 +7,7 @@ in
   ticcutils = pkgs.ticcutils;
   libfolia = pkgs.libfolia;
   ucto = callPackage ./ucto.nix { inherit icu; };
-  uctodata = callPackage ./uctodata.nix { };
+  uctodata = pkgs.uctodata;
   timbl = callPackage ./timbl.nix { };
   timblserver = callPackage ./timblserver.nix { };
   mbt = callPackage ./mbt.nix { };
diff --git a/pkgs/development/libraries/languagemachines/release-info/LanguageMachines-uctodata.json b/pkgs/development/libraries/languagemachines/release-info/LanguageMachines-uctodata.json
deleted file mode 100644
index 08069bb333bc..000000000000
--- a/pkgs/development/libraries/languagemachines/release-info/LanguageMachines-uctodata.json
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  "version": "v0.4",
-  "url": "https://api.github.com/repos/LanguageMachines/uctodata/tarball/v0.4",
-  "sha256": "02c78qmwi9ijpk5wila3p62fmfdy1rpmlvvzbxs3wg0rdb0nwvd2"
-}
diff --git a/pkgs/development/libraries/languagemachines/uctodata.nix b/pkgs/development/libraries/languagemachines/uctodata.nix
deleted file mode 100644
index 0d2043a6a10a..000000000000
--- a/pkgs/development/libraries/languagemachines/uctodata.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  automake,
-  autoconf,
-  libtool,
-  pkg-config,
-  autoconf-archive,
-}:
-
-let
-  release = lib.importJSON ./release-info/LanguageMachines-uctodata.json;
-in
-
-stdenv.mkDerivation {
-  pname = "uctodata";
-  version = release.version;
-  src = fetchurl {
-    inherit (release) url sha256;
-    name = "uctodata-${release.version}.tar.gz";
-  };
-  nativeBuildInputs = [
-    pkg-config
-    automake
-    autoconf
-  ];
-  buildInputs = [
-    libtool
-    autoconf-archive
-  ];
-  preConfigure = "sh bootstrap.sh";
-
-  meta = with lib; {
-    description = "Rule-based tokenizer for natural language";
-    homepage = "https://languagemachines.github.io/ucto/";
-    license = licenses.gpl3;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ roberth ];
-
-    longDescription = ''
-      Ucto tokenizes text files: it separates words from punctuation, and splits sentences. It offers several other basic preprocessing steps such as changing case that you can all use to make your text suited for further processing such as indexing, part-of-speech tagging, or machine translation.
-
-      Ucto comes with tokenisation rules for several languages and can be easily extended to suit other languages. It has been incorporated for tokenizing Dutch text in Frog, a Dutch morpho-syntactic processor.
-    '';
-  };
-
-}
