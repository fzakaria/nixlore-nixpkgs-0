From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] libfolia: move to by-name
Date: Tue, 07 Oct 2025 19:29:31 +0000
Message-ID: <449618.patch.33008aefc918@nixpkgs.nixlore.dev>
In-Reply-To: <449618@nixpkgs.nixlore.dev>
References: <449618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449618/commits/33008aefc918ac901644748d28663d978092c705
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfolia/package.nix          | 62 +++++++++++++++++++
 .../libraries/languagemachines/libfolia.nix   | 60 ------------------
 .../libraries/languagemachines/packages.nix   |  2 +-
 .../LanguageMachines-libfolia.json            |  5 --
 4 files changed, 63 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/li/libfolia/package.nix
 delete mode 100644 pkgs/development/libraries/languagemachines/libfolia.nix
 delete mode 100644 pkgs/development/libraries/languagemachines/release-info/LanguageMachines-libfolia.json

diff --git a/pkgs/by-name/li/libfolia/package.nix b/pkgs/by-name/li/libfolia/package.nix
new file mode 100644
index 000000000000..c2dc9b1417a6
--- /dev/null
+++ b/pkgs/by-name/li/libfolia/package.nix
@@ -0,0 +1,62 @@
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
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libfolia";
+  version = "1.7";
+
+  src = fetchFromGitHub {
+    owner = "LanguageMachines";
+    repo = "libfolia";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fH+XqTaMf7/8ZA0lwWiD7s7fmGkjni83Q7lv5sh50H4=";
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
+    libtar
+    libxml2
+    icu60
+    ticcutils
+  ];
+
+  # compat with icu61+ https://github.com/unicode-org/icu/blob/release-64-2/icu4c/readme.html#L554
+  CXXFLAGS = [ "-DU_USING_ICU_NAMESPACE=1" ];
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+  };
+
+  meta = with lib; {
+    description = "C++ API for FoLiA documents; an XML-based linguistic annotation format";
+    mainProgram = "folialint";
+    homepage = "https://proycon.github.io/folia/";
+    license = licenses.gpl3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ roberth ];
+
+    longDescription = ''
+      A high-level C++ API to read, manipulate, and create FoLiA documents. FoLiA is an XML-based annotation format, suitable for the representation of linguistically annotated language resources. FoLiA’s intended use is as a format for storing and/or exchanging language resources, including corpora.
+    '';
+  };
+
+})
diff --git a/pkgs/development/libraries/languagemachines/libfolia.nix b/pkgs/development/libraries/languagemachines/libfolia.nix
deleted file mode 100644
index 33d71bef3beb..000000000000
--- a/pkgs/development/libraries/languagemachines/libfolia.nix
+++ /dev/null
@@ -1,60 +0,0 @@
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
-  release = lib.importJSON ./release-info/LanguageMachines-libfolia.json;
-in
-
-stdenv.mkDerivation {
-  pname = "libfolia";
-  version = release.version;
-  src = fetchurl {
-    inherit (release) url sha256;
-    name = "libfolia-${release.version}.tar.gz";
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
-    libtar
-    libxml2
-    icu
-    languageMachines.ticcutils
-  ];
-  preConfigure = "sh bootstrap.sh";
-
-  # compat with icu61+ https://github.com/unicode-org/icu/blob/release-64-2/icu4c/readme.html#L554
-  CXXFLAGS = [ "-DU_USING_ICU_NAMESPACE=1" ];
-
-  meta = with lib; {
-    description = "C++ API for FoLiA documents; an XML-based linguistic annotation format";
-    mainProgram = "folialint";
-    homepage = "https://proycon.github.io/folia/";
-    license = licenses.gpl3;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ roberth ];
-
-    longDescription = ''
-      A high-level C++ API to read, manipulate, and create FoLiA documents. FoLiA is an XML-based annotation format, suitable for the representation of linguistically annotated language resources. FoLiA’s intended use is as a format for storing and/or exchanging language resources, including corpora.
-    '';
-  };
-
-}
diff --git a/pkgs/development/libraries/languagemachines/packages.nix b/pkgs/development/libraries/languagemachines/packages.nix
index 1515a68a296d..f279dfdeca39 100644
--- a/pkgs/development/libraries/languagemachines/packages.nix
+++ b/pkgs/development/libraries/languagemachines/packages.nix
@@ -5,7 +5,7 @@ let
 in
 {
   ticcutils = pkgs.ticcutils;
-  libfolia = callPackage ./libfolia.nix { inherit icu; };
+  libfolia = pkgs.libfolia;
   ucto = callPackage ./ucto.nix { inherit icu; };
   uctodata = callPackage ./uctodata.nix { };
   timbl = callPackage ./timbl.nix { };
diff --git a/pkgs/development/libraries/languagemachines/release-info/LanguageMachines-libfolia.json b/pkgs/development/libraries/languagemachines/release-info/LanguageMachines-libfolia.json
deleted file mode 100644
index 792d958213fb..000000000000
--- a/pkgs/development/libraries/languagemachines/release-info/LanguageMachines-libfolia.json
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  "version": "v1.7",
-  "url": "https://api.github.com/repos/LanguageMachines/libfolia/tarball/v1.7",
-  "sha256": "0hpxdry7n2887klryc587xv46p6z6jp6hz9x7k2pk5v7jb0z4s65"
-}
