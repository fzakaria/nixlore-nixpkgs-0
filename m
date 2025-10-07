From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] timbl: move to by-name
Date: Tue, 07 Oct 2025 19:29:34 +0000
Message-ID: <449618.patch.6196a9548540@nixpkgs.nixlore.dev>
In-Reply-To: <449618@nixpkgs.nixlore.dev>
References: <449618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449618/commits/6196a9548540890eb4527103b39e7b636904aaae
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timbl/package.nix             | 59 +++++++++++++++++++
 .../libraries/languagemachines/packages.nix   |  2 +-
 .../release-info/LanguageMachines-timbl.json  |  5 --
 .../libraries/languagemachines/timbl.nix      | 57 ------------------
 4 files changed, 60 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/ti/timbl/package.nix
 delete mode 100644 pkgs/development/libraries/languagemachines/release-info/LanguageMachines-timbl.json
 delete mode 100644 pkgs/development/libraries/languagemachines/timbl.nix

diff --git a/pkgs/by-name/ti/timbl/package.nix b/pkgs/by-name/ti/timbl/package.nix
new file mode 100644
index 000000000000..7a47a389d114
--- /dev/null
+++ b/pkgs/by-name/ti/timbl/package.nix
@@ -0,0 +1,59 @@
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
+  bzip2,
+  libtar,
+  ticcutils,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "timbl";
+  version = "6.4.9";
+
+  src = fetchFromGitHub {
+    owner = "LanguageMachines";
+    repo = "timbl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6hg/NiA5c5txyB7xYSlxA2WzAyNTF6JpupLpmzfxOYg=";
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
+  ];
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+  };
+
+  meta = with lib; {
+    description = "TiMBL implements several memory-based learning algorithms";
+    mainProgram = "timbl";
+    homepage = "https://github.com/LanguageMachines/timbl/";
+    license = licenses.gpl3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ roberth ];
+
+    longDescription = ''
+      TiMBL is an open source software package implementing several memory-based learning algorithms, among which IB1-IG, an implementation of k-nearest neighbor classification with feature weighting suitable for symbolic feature spaces, and IGTree, a decision-tree approximation of IB1-IG. All implemented algorithms have in common that they store some representation of the training set explicitly in memory. During testing, new cases are classified by extrapolation from the most similar stored cases.
+
+      For over fifteen years TiMBL has been mostly used in natural language processing as a machine learning classifier component, but its use extends to virtually any supervised machine learning domain. Due to its particular decision-tree-based implementation, TiMBL is in many cases far more efficient in classification than a standard k-nearest neighbor algorithm would be.
+    '';
+  };
+
+})
diff --git a/pkgs/development/libraries/languagemachines/packages.nix b/pkgs/development/libraries/languagemachines/packages.nix
index 0679880bc50c..dbe68ba54748 100644
--- a/pkgs/development/libraries/languagemachines/packages.nix
+++ b/pkgs/development/libraries/languagemachines/packages.nix
@@ -8,7 +8,7 @@ in
   libfolia = pkgs.libfolia;
   ucto = pkgs.ucto;
   uctodata = pkgs.uctodata;
-  timbl = callPackage ./timbl.nix { };
+  timbl = pkgs.timbl;
   timblserver = callPackage ./timblserver.nix { };
   mbt = callPackage ./mbt.nix { };
   frog = callPackage ./frog.nix { inherit icu; };
diff --git a/pkgs/development/libraries/languagemachines/release-info/LanguageMachines-timbl.json b/pkgs/development/libraries/languagemachines/release-info/LanguageMachines-timbl.json
deleted file mode 100644
index d35f2c8333aa..000000000000
--- a/pkgs/development/libraries/languagemachines/release-info/LanguageMachines-timbl.json
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  "version": "v6.4.9",
-  "url": "https://api.github.com/repos/LanguageMachines/timbl/tarball/v6.4.9",
-  "sha256": "1279npc3xlq05hnkylpbkgg941gjhvl6sd5fw4vgwcx2rwmmlaay"
-}
diff --git a/pkgs/development/libraries/languagemachines/timbl.nix b/pkgs/development/libraries/languagemachines/timbl.nix
deleted file mode 100644
index 77b63ac818c6..000000000000
--- a/pkgs/development/libraries/languagemachines/timbl.nix
+++ /dev/null
@@ -1,57 +0,0 @@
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
-  bzip2,
-  libtar,
-  languageMachines,
-}:
-
-let
-  release = lib.importJSON ./release-info/LanguageMachines-timbl.json;
-in
-
-stdenv.mkDerivation {
-  pname = "timbl";
-  version = release.version;
-  src = fetchurl {
-    inherit (release) url sha256;
-    name = "timbl-${release.version}.tar.gz";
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
-  ];
-  preConfigure = "sh bootstrap.sh";
-
-  meta = with lib; {
-    description = "TiMBL implements several memory-based learning algorithms";
-    mainProgram = "timbl";
-    homepage = "https://github.com/LanguageMachines/timbl/";
-    license = licenses.gpl3;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ roberth ];
-
-    longDescription = ''
-      TiMBL is an open source software package implementing several memory-based learning algorithms, among which IB1-IG, an implementation of k-nearest neighbor classification with feature weighting suitable for symbolic feature spaces, and IGTree, a decision-tree approximation of IB1-IG. All implemented algorithms have in common that they store some representation of the training set explicitly in memory. During testing, new cases are classified by extrapolation from the most similar stored cases.
-
-      For over fifteen years TiMBL has been mostly used in natural language processing as a machine learning classifier component, but its use extends to virtually any supervised machine learning domain. Due to its particular decision-tree-based implementation, TiMBL is in many cases far more efficient in classification than a standard k-nearest neighbor algorithm would be.
-    '';
-  };
-
-}
