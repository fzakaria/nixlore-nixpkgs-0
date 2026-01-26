From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/32] xmlto: move to pkgs/by-name
Date: Mon, 26 Jan 2026 01:47:36 +0000
Message-ID: <483842.patch.58d8efa6e369@nixpkgs.nixlore.dev>
In-Reply-To: <483842@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842/commits/58d8efa6e369c8bf75544135ca3c6249ad24e05c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xm/xmlto/package.nix        | 96 ++++++++++++++++++++++++
 pkgs/tools/typesetting/xmlto/default.nix | 96 ------------------------
 pkgs/top-level/all-packages.nix          |  4 -
 3 files changed, 96 insertions(+), 100 deletions(-)
 create mode 100644 pkgs/by-name/xm/xmlto/package.nix
 delete mode 100644 pkgs/tools/typesetting/xmlto/default.nix

diff --git a/pkgs/by-name/xm/xmlto/package.nix b/pkgs/by-name/xm/xmlto/package.nix
new file mode 100644
index 000000000000..5afdd332b3cf
--- /dev/null
+++ b/pkgs/by-name/xm/xmlto/package.nix
@@ -0,0 +1,96 @@
+{
+  autoreconfHook,
+  bash,
+  coreutils,
+  docbook_xml_dtd_45,
+  docbook_xsl,
+  docbook-xsl-nons,
+  fetchgit,
+  findutils,
+  flex,
+  getopt,
+  gnugrep,
+  gnused,
+  lib,
+  libxml2,
+  libxslt,
+  makeWrapper,
+  stdenv,
+  testers,
+  w3m-batch,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xmlto";
+  version = "0.0.29";
+
+  src = fetchgit {
+    url = "https://pagure.io/xmlto.git";
+    rev = finalAttrs.version;
+    hash = "sha256-wttag8J1t9cBPBHNY7me2H0IPOzS8IjfCLIHNWq67Do=";
+  };
+
+  postPatch = ''
+    patchShebangs xmlif/test/run-test
+
+    substituteInPlace "xmlto.in" \
+      --replace-fail "@XMLTO_BASH_PATH@" "${bash}/bin/bash" \
+      --replace-fail "@FIND@" "${findutils}/bin/find" \
+      --replace-fail "@GETOPT@" "${getopt}/bin/getopt" \
+      --replace-fail "@GREP@" "${gnugrep}/bin/grep" \
+      --replace-fail "@MKTEMP@" "$(type -P mktemp)" \
+      --replace-fail "@SED@" "${gnused}/bin/sed" \
+      --replace-fail "@TAIL@" "${coreutils}/bin/tail"
+
+    for f in format/docbook/* xmlto.in; do
+      substituteInPlace $f \
+        --replace-fail "http://docbook.sourceforge.net/release/xsl/current" "${docbook-xsl-nons}/xml/xsl/docbook"
+    done
+  '';
+
+  strictDeps = true;
+
+  # `libxml2' provides `xmllint', needed at build-time and run-time.
+  # `libxslt' provides `xsltproc', used by `xmlto' at run-time.
+  nativeBuildInputs = [
+    autoreconfHook
+    makeWrapper
+    getopt
+    libxml2
+    libxslt
+  ];
+
+  postInstall = ''
+    # `w3m' is needed for HTML to text conversions.
+    wrapProgram "$out/bin/xmlto" \
+       --prefix PATH : "${
+         lib.makeBinPath [
+           libxslt
+           libxml2
+           getopt
+           w3m-batch
+         ]
+       }"
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    command = "${lib.getExe finalAttrs.finalPackage} --version";
+    package = finalAttrs.finalPackage;
+  };
+
+  meta = {
+    changelog = "https://pagure.io/xmlto/blob/master/f/ChangeLog";
+    description = "Front-end to an XSL toolchain";
+    homepage = "https://pagure.io/xmlto/";
+    license = lib.licenses.gpl2Plus;
+    longDescription = ''
+      xmlto is a front-end to an XSL toolchain.  It chooses an
+      appropriate stylesheet for the conversion you want and applies
+      it using an external XSL-T processor.  It also performs any
+      necessary post-processing.
+    '';
+    mainProgram = "xmlto";
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/tools/typesetting/xmlto/default.nix b/pkgs/tools/typesetting/xmlto/default.nix
deleted file mode 100644
index b180d4007c45..000000000000
--- a/pkgs/tools/typesetting/xmlto/default.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  autoreconfHook,
-  bash,
-  coreutils,
-  docbook_xml_dtd_45,
-  docbook_xsl,
-  docbook-xsl-nons,
-  fetchgit,
-  findutils,
-  flex,
-  getopt,
-  gnugrep,
-  gnused,
-  lib,
-  libxml2,
-  libxslt,
-  makeWrapper,
-  stdenv,
-  testers,
-  w3m,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xmlto";
-  version = "0.0.29";
-
-  src = fetchgit {
-    url = "https://pagure.io/xmlto.git";
-    rev = finalAttrs.version;
-    hash = "sha256-wttag8J1t9cBPBHNY7me2H0IPOzS8IjfCLIHNWq67Do=";
-  };
-
-  postPatch = ''
-    patchShebangs xmlif/test/run-test
-
-    substituteInPlace "xmlto.in" \
-      --replace-fail "@XMLTO_BASH_PATH@" "${bash}/bin/bash" \
-      --replace-fail "@FIND@" "${findutils}/bin/find" \
-      --replace-fail "@GETOPT@" "${getopt}/bin/getopt" \
-      --replace-fail "@GREP@" "${gnugrep}/bin/grep" \
-      --replace-fail "@MKTEMP@" "$(type -P mktemp)" \
-      --replace-fail "@SED@" "${gnused}/bin/sed" \
-      --replace-fail "@TAIL@" "${coreutils}/bin/tail"
-
-    for f in format/docbook/* xmlto.in; do
-      substituteInPlace $f \
-        --replace-fail "http://docbook.sourceforge.net/release/xsl/current" "${docbook-xsl-nons}/xml/xsl/docbook"
-    done
-  '';
-
-  strictDeps = true;
-
-  # `libxml2' provides `xmllint', needed at build-time and run-time.
-  # `libxslt' provides `xsltproc', used by `xmlto' at run-time.
-  nativeBuildInputs = [
-    autoreconfHook
-    makeWrapper
-    getopt
-    libxml2
-    libxslt
-  ];
-
-  postInstall = ''
-    # `w3m' is needed for HTML to text conversions.
-    wrapProgram "$out/bin/xmlto" \
-       --prefix PATH : "${
-         lib.makeBinPath [
-           libxslt
-           libxml2
-           getopt
-           w3m
-         ]
-       }"
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    command = "${lib.getExe finalAttrs.finalPackage} --version";
-    package = finalAttrs.finalPackage;
-  };
-
-  meta = {
-    changelog = "https://pagure.io/xmlto/blob/master/f/ChangeLog";
-    description = "Front-end to an XSL toolchain";
-    homepage = "https://pagure.io/xmlto/";
-    license = lib.licenses.gpl2Plus;
-    longDescription = ''
-      xmlto is a front-end to an XSL toolchain.  It chooses an
-      appropriate stylesheet for the conversion you want and applies
-      it using an external XSL-T processor.  It also performs any
-      necessary post-processing.
-    '';
-    mainProgram = "xmlto";
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6af124c390ff..744239ca6bb0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3742,10 +3742,6 @@ with pkgs;
 
   libxfs = xfsprogs.dev;
 
-  xmlto = callPackage ../tools/typesetting/xmlto {
-    w3m = w3m-batch;
-  };
-
   xorriso = libisoburn;
 
   xvfb-run = callPackage ../tools/misc/xvfb-run {
