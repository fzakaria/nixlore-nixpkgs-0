From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] ucto: move to by-name
Date: Tue, 07 Oct 2025 19:29:33 +0000
Message-ID: <449618.patch.f7ddbc808d9e@nixpkgs.nixlore.dev>
In-Reply-To: <449618@nixpkgs.nixlore.dev>
References: <449618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449618/commits/f7ddbc808d9e337976099993405acde3b06d7a6f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/ucto/package.nix              | 75 +++++++++++++++++++
 .../libraries/languagemachines/packages.nix   |  2 +-
 .../release-info/LanguageMachines-ucto.json   |  5 --
 .../libraries/languagemachines/ucto.nix       | 71 ------------------
 4 files changed, 76 insertions(+), 77 deletions(-)
 create mode 100644 pkgs/by-name/uc/ucto/package.nix
 delete mode 100644 pkgs/development/libraries/languagemachines/release-info/LanguageMachines-ucto.json
 delete mode 100644 pkgs/development/libraries/languagemachines/ucto.nix

diff --git a/pkgs/by-name/uc/ucto/package.nix b/pkgs/by-name/uc/ucto/package.nix
new file mode 100644
index 000000000000..84129a2e3cb0
--- /dev/null
+++ b/pkgs/by-name/uc/ucto/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gitUpdater,
+  autoreconfHook,
+  libtool,
+  pkg-config,
+  autoconf-archive,
+  libxml2,
+  icu60,
+  bzip2,
+  libtar,
+  ticcutils,
+  libfolia,
+  uctodata,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ucto";
+  version = "0.9.6";
+
+  src = fetchFromGitHub {
+    owner = "LanguageMachines";
+    repo = "ucto";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DFQ4ePE3n3zg0mrqUNHzE3Hi81n1IurYjhh6YVAghEE=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
+  buildInputs = [
+    bzip2
+    libtool
+    autoconf-archive
+    icu60
+    libtar
+    libxml2
+    ticcutils
+    libfolia
+    uctodata
+    # TODO textcat from libreoffice? Pulls in X11 dependencies?
+  ];
+
+  postInstall = ''
+    # ucto expects the data files installed in the same prefix
+    mkdir -p $out/share/ucto/;
+    for f in ${uctodata}/share/ucto/*; do
+      echo "Linking $f"
+      ln -s $f $out/share/ucto/;
+    done;
+  '';
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+  };
+
+  meta = with lib; {
+    description = "Rule-based tokenizer for natural language";
+    mainProgram = "ucto";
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
index 9e4d150d2dcd..0679880bc50c 100644
--- a/pkgs/development/libraries/languagemachines/packages.nix
+++ b/pkgs/development/libraries/languagemachines/packages.nix
@@ -6,7 +6,7 @@ in
 {
   ticcutils = pkgs.ticcutils;
   libfolia = pkgs.libfolia;
-  ucto = callPackage ./ucto.nix { inherit icu; };
+  ucto = pkgs.ucto;
   uctodata = pkgs.uctodata;
   timbl = callPackage ./timbl.nix { };
   timblserver = callPackage ./timblserver.nix { };
diff --git a/pkgs/development/libraries/languagemachines/release-info/LanguageMachines-ucto.json b/pkgs/development/libraries/languagemachines/release-info/LanguageMachines-ucto.json
deleted file mode 100644
index 9b05cf3e1393..000000000000
--- a/pkgs/development/libraries/languagemachines/release-info/LanguageMachines-ucto.json
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  "version": "v0.9.6",
-  "url": "https://api.github.com/repos/LanguageMachines/ucto/tarball/v0.9.6",
-  "sha256": "0fxq4j32g7kp6789xz23651c4v2j7zlz87cshfv9g1xjs7jxns3f"
-}
diff --git a/pkgs/development/libraries/languagemachines/ucto.nix b/pkgs/development/libraries/languagemachines/ucto.nix
deleted file mode 100644
index f9b70f835685..000000000000
--- a/pkgs/development/libraries/languagemachines/ucto.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  automake,
-  autoconf,
-  libtool,
-  pkg-config,
-  autoconf-archive,
-  libxml2,
-  icu,
-  bzip2,
-  libtar,
-  languageMachines,
-}:
-
-let
-  release = lib.importJSON ./release-info/LanguageMachines-ucto.json;
-in
-
-stdenv.mkDerivation {
-  pname = "ucto";
-  version = release.version;
-  src = fetchurl {
-    inherit (release) url sha256;
-    name = "ucto-${release.version}.tar.gz";
-  };
-  nativeBuildInputs = [
-    pkg-config
-    automake
-    autoconf
-  ];
-  buildInputs = [
-    bzip2
-    libtool
-    autoconf-archive
-    icu
-    libtar
-    libxml2
-    languageMachines.ticcutils
-    languageMachines.libfolia
-    languageMachines.uctodata
-    # TODO textcat from libreoffice? Pulls in X11 dependencies?
-  ];
-  preConfigure = "sh bootstrap.sh;";
-
-  postInstall = ''
-    # ucto expects the data files installed in the same prefix
-    mkdir -p $out/share/ucto/;
-    for f in ${languageMachines.uctodata}/share/ucto/*; do
-      echo "Linking $f"
-      ln -s $f $out/share/ucto/;
-    done;
-  '';
-
-  meta = with lib; {
-    description = "Rule-based tokenizer for natural language";
-    mainProgram = "ucto";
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
