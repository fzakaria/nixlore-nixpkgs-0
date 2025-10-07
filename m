From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] timblserver: move to by-name
Date: Tue, 07 Oct 2025 19:29:35 +0000
Message-ID: <449618.patch.bb380596cea6@nixpkgs.nixlore.dev>
In-Reply-To: <449618@nixpkgs.nixlore.dev>
References: <449618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449618/commits/bb380596cea6a85f0d48fbf6f66ba44e28073baa
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timblserver/package.nix       | 60 +++++++++++++++++++
 .../libraries/languagemachines/packages.nix   |  2 +-
 .../LanguageMachines-timblserver.json         |  5 --
 .../languagemachines/timblserver.nix          | 57 ------------------
 4 files changed, 61 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/ti/timblserver/package.nix
 delete mode 100644 pkgs/development/libraries/languagemachines/release-info/LanguageMachines-timblserver.json
 delete mode 100644 pkgs/development/libraries/languagemachines/timblserver.nix

diff --git a/pkgs/by-name/ti/timblserver/package.nix b/pkgs/by-name/ti/timblserver/package.nix
new file mode 100644
index 000000000000..49dcd8ce6757
--- /dev/null
+++ b/pkgs/by-name/ti/timblserver/package.nix
@@ -0,0 +1,60 @@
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
+  pname = "timblserver";
+  version = "1.11";
+
+  src = fetchFromGitHub {
+    owner = "LanguageMachines";
+    repo = "timblserver";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TE6fsgr/L5GcBjFKlU6S1DiT8OKP6i7TVirxj/OfhlM=";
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
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+  };
+
+  meta = with lib; {
+    description = "This server for TiMBL implements several memory-based learning algorithms";
+    homepage = "https://github.com/LanguageMachines/timblserver/";
+    license = licenses.gpl3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ roberth ];
+
+    longDescription = ''
+      This implements a server for TiMBL. TiMBL is an open source software package implementing several memory-based learning algorithms, among which IB1-IG, an implementation of k-nearest neighbor classification with feature weighting suitable for symbolic feature spaces, and IGTree, a decision-tree approximation of IB1-IG. All implemented algorithms have in common that they store some representation of the training set explicitly in memory. During testing, new cases are classified by extrapolation from the most similar stored cases.
+
+      For over fifteen years TiMBL has been mostly used in natural language processing as a machine learning classifier component, but its use extends to virtually any supervised machine learning domain. Due to its particular decision-tree-based implementation, TiMBL is in many cases far more efficient in classification than a standard k-nearest neighbor algorithm would be.
+    '';
+  };
+
+})
diff --git a/pkgs/development/libraries/languagemachines/packages.nix b/pkgs/development/libraries/languagemachines/packages.nix
index dbe68ba54748..b037ec548ecc 100644
--- a/pkgs/development/libraries/languagemachines/packages.nix
+++ b/pkgs/development/libraries/languagemachines/packages.nix
@@ -9,7 +9,7 @@ in
   ucto = pkgs.ucto;
   uctodata = pkgs.uctodata;
   timbl = pkgs.timbl;
-  timblserver = callPackage ./timblserver.nix { };
+  timblserver = pkgs.timblserver;
   mbt = callPackage ./mbt.nix { };
   frog = callPackage ./frog.nix { inherit icu; };
   frogdata = callPackage ./frogdata.nix { };
diff --git a/pkgs/development/libraries/languagemachines/release-info/LanguageMachines-timblserver.json b/pkgs/development/libraries/languagemachines/release-info/LanguageMachines-timblserver.json
deleted file mode 100644
index d588da3f8b6e..000000000000
--- a/pkgs/development/libraries/languagemachines/release-info/LanguageMachines-timblserver.json
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  "version": "v1.11",
-  "url": "https://api.github.com/repos/LanguageMachines/timblserver/tarball/v1.11",
-  "sha256": "02k8c704wr5miy82w6zj0imm7sdfnxf3db34qiaa8l3myhn17qlw"
-}
diff --git a/pkgs/development/libraries/languagemachines/timblserver.nix b/pkgs/development/libraries/languagemachines/timblserver.nix
deleted file mode 100644
index 66c8388012cd..000000000000
--- a/pkgs/development/libraries/languagemachines/timblserver.nix
+++ /dev/null
@@ -1,57 +0,0 @@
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
-  release = lib.importJSON ./release-info/LanguageMachines-timblserver.json;
-in
-
-stdenv.mkDerivation {
-  pname = "timblserver";
-  version = release.version;
-  src = fetchurl {
-    inherit (release) url sha256;
-    name = "timblserver-${release.version}.tar.gz";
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
-  preConfigure = "sh bootstrap.sh";
-
-  meta = with lib; {
-    description = "This server for TiMBL implements several memory-based learning algorithms";
-    homepage = "https://github.com/LanguageMachines/timblserver/";
-    license = licenses.gpl3;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ roberth ];
-
-    longDescription = ''
-      This implements a server for TiMBL. TiMBL is an open source software package implementing several memory-based learning algorithms, among which IB1-IG, an implementation of k-nearest neighbor classification with feature weighting suitable for symbolic feature spaces, and IGTree, a decision-tree approximation of IB1-IG. All implemented algorithms have in common that they store some representation of the training set explicitly in memory. During testing, new cases are classified by extrapolation from the most similar stored cases.
-
-      For over fifteen years TiMBL has been mostly used in natural language processing as a machine learning classifier component, but its use extends to virtually any supervised machine learning domain. Due to its particular decision-tree-based implementation, TiMBL is in many cases far more efficient in classification than a standard k-nearest neighbor algorithm would be.
-    '';
-  };
-
-}
