From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commons-{bcel,bsf,compress,daemon,fileupload,io,lang,logging,math}: rename from commons{Bcel,Bsf,Compress,Daemon,FileUpload,Io,Lang,Logging,Math}
Date: Sun, 08 Feb 2026 12:03:41 +0000
Message-ID: <488304.patch.8cef967e96dc@nixpkgs.nixlore.dev>
In-Reply-To: <488304@nixpkgs.nixlore.dev>
References: <488304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488304/commits/8cef967e96dc3fd458ded37086aa1c8904e25d8a
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repo names are the same as the new package names.
The old package names are probably relicts from when nix didn't
properly support dashes in identifiers.
---
 pkgs/by-name/co/commons-bcel/package.nix      | 30 +++++++++++++++++
 pkgs/by-name/co/commons-bsf/package.nix       | 28 ++++++++++++++++
 pkgs/by-name/co/commons-compress/package.nix  | 30 +++++++++++++++++
 pkgs/by-name/co/commons-daemon/package.nix    | 30 +++++++++++++++++
 .../by-name/co/commons-fileupload/package.nix | 29 +++++++++++++++++
 pkgs/by-name/co/commons-io/package.nix        | 30 +++++++++++++++++
 pkgs/by-name/co/commons-lang/package.nix      | 32 +++++++++++++++++++
 pkgs/by-name/co/commons-logging/package.nix   | 28 ++++++++++++++++
 pkgs/by-name/co/commons-math/package.nix      | 30 +++++++++++++++++
 pkgs/by-name/co/commonsBcel/package.nix       | 30 -----------------
 pkgs/by-name/co/commonsBsf/package.nix        | 28 ----------------
 pkgs/by-name/co/commonsCompress/package.nix   | 30 -----------------
 pkgs/by-name/co/commonsDaemon/package.nix     | 30 -----------------
 pkgs/by-name/co/commonsFileUpload/package.nix | 29 -----------------
 pkgs/by-name/co/commonsIo/package.nix         | 30 -----------------
 pkgs/by-name/co/commonsLang/package.nix       | 32 -------------------
 pkgs/by-name/co/commonsLogging/package.nix    | 28 ----------------
 pkgs/by-name/co/commonsMath/package.nix       | 30 -----------------
 pkgs/by-name/js/jsvc/package.nix              |  4 +--
 pkgs/development/r-modules/cran-packages.json | 12 +++----
 pkgs/top-level/aliases.nix                    |  9 ++++++
 21 files changed, 284 insertions(+), 275 deletions(-)
 create mode 100644 pkgs/by-name/co/commons-bcel/package.nix
 create mode 100644 pkgs/by-name/co/commons-bsf/package.nix
 create mode 100644 pkgs/by-name/co/commons-compress/package.nix
 create mode 100644 pkgs/by-name/co/commons-daemon/package.nix
 create mode 100644 pkgs/by-name/co/commons-fileupload/package.nix
 create mode 100644 pkgs/by-name/co/commons-io/package.nix
 create mode 100644 pkgs/by-name/co/commons-lang/package.nix
 create mode 100644 pkgs/by-name/co/commons-logging/package.nix
 create mode 100644 pkgs/by-name/co/commons-math/package.nix
 delete mode 100644 pkgs/by-name/co/commonsBcel/package.nix
 delete mode 100644 pkgs/by-name/co/commonsBsf/package.nix
 delete mode 100644 pkgs/by-name/co/commonsCompress/package.nix
 delete mode 100644 pkgs/by-name/co/commonsDaemon/package.nix
 delete mode 100644 pkgs/by-name/co/commonsFileUpload/package.nix
 delete mode 100644 pkgs/by-name/co/commonsIo/package.nix
 delete mode 100644 pkgs/by-name/co/commonsLang/package.nix
 delete mode 100644 pkgs/by-name/co/commonsLogging/package.nix
 delete mode 100644 pkgs/by-name/co/commonsMath/package.nix

diff --git a/pkgs/by-name/co/commons-bcel/package.nix b/pkgs/by-name/co/commons-bcel/package.nix
new file mode 100644
index 000000000000..9e6fae6adf90
--- /dev/null
+++ b/pkgs/by-name/co/commons-bcel/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "6.10.0";
+  pname = "commons-bcel";
+
+  src = fetchurl {
+    url = "mirror://apache/commons/bcel/binaries/bcel-${finalAttrs.version}-bin.tar.gz";
+    hash = "sha256-RRVXxPtwbT9AX92T60uDJpFWF6DiotcG1KvKrlFfEWU=";
+  };
+
+  installPhase = ''
+    tar xf ${finalAttrs.src}
+    mkdir -p $out/share/java
+    cp bcel-${finalAttrs.version}.jar $out/share/java/
+  '';
+
+  meta = {
+    homepage = "https://commons.apache.org/proper/commons-bcel/";
+    description = "Gives users a convenient way to analyze, create, and manipulate (binary) Java class files";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    maintainers = [ ];
+    license = lib.licenses.asl20;
+    platforms = with lib.platforms; unix;
+  };
+})
diff --git a/pkgs/by-name/co/commons-bsf/package.nix b/pkgs/by-name/co/commons-bsf/package.nix
new file mode 100644
index 000000000000..96cdd942da05
--- /dev/null
+++ b/pkgs/by-name/co/commons-bsf/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "commons-bsf";
+  version = "2.4.0";
+
+  src = fetchurl {
+    url = "mirror://apache/commons/bsf/binaries/bsf-bin-${finalAttrs.version}.tar.gz";
+    sha256 = "1my3hv4y8cvrd1kr315wvbjqsamzlzswnbqcmsa2m4hqcafddfr8";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/java
+    cp lib/bsf.jar $out/share/java/
+  '';
+
+  meta = {
+    description = "Interface to scripting languages, including JSR-223";
+    homepage = "https://commons.apache.org/proper/commons-bsf/";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/co/commons-compress/package.nix b/pkgs/by-name/co/commons-compress/package.nix
new file mode 100644
index 000000000000..a80ea02fafba
--- /dev/null
+++ b/pkgs/by-name/co/commons-compress/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "1.28.0";
+  pname = "commons-compress";
+
+  src = fetchurl {
+    url = "mirror://apache/commons/compress/binaries/commons-compress-${finalAttrs.version}-bin.tar.gz";
+    sha256 = "sha256-VfAt77mP79azaGiP4+aY5rg2dUFhr59woL6tv2eza5I=";
+  };
+
+  installPhase = ''
+    tar xf ${finalAttrs.src}
+    mkdir -p $out/share/java
+    cp *.jar $out/share/java/
+  '';
+
+  meta = {
+    homepage = "https://commons.apache.org/proper/commons-compress";
+    description = "Allows manipulation of ar, cpio, Unix dump, tar, zip, gzip, XZ, Pack200, bzip2, 7z, arj, lzma, snappy, DEFLATE and Z files";
+    maintainers = [ ];
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.asl20;
+    platforms = with lib.platforms; unix;
+  };
+})
diff --git a/pkgs/by-name/co/commons-daemon/package.nix b/pkgs/by-name/co/commons-daemon/package.nix
new file mode 100644
index 000000000000..d20f3855031c
--- /dev/null
+++ b/pkgs/by-name/co/commons-daemon/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "1.5.1";
+  pname = "commons-daemon";
+
+  src = fetchurl {
+    url = "mirror://apache/commons/daemon/binaries/commons-daemon-${finalAttrs.version}-bin.tar.gz";
+    hash = "sha256-pw+2L45wlKKtN0qKkihfbOyP+m9+kEHGdJ2WsovcxlY=";
+  };
+
+  installPhase = ''
+    tar xf ${finalAttrs.src}
+    mkdir -p $out/share/java
+    cp *.jar $out/share/java/
+  '';
+
+  meta = {
+    homepage = "https://commons.apache.org/proper/commons-daemon";
+    description = "Apache Commons Daemon software is a set of utilities and Java support classes for running Java applications as server processes";
+    maintainers = with lib.maintainers; [ rsynnest ];
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.asl20;
+    platforms = with lib.platforms; unix;
+  };
+})
diff --git a/pkgs/by-name/co/commons-fileupload/package.nix b/pkgs/by-name/co/commons-fileupload/package.nix
new file mode 100644
index 000000000000..f0aaaf9a1129
--- /dev/null
+++ b/pkgs/by-name/co/commons-fileupload/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "1.5";
+  pname = "commons-fileupload";
+
+  src = fetchurl {
+    url = "mirror://apache/commons/fileupload/binaries/commons-fileupload-${finalAttrs.version}-bin.tar.gz";
+    sha256 = "sha256-r7EGiih4qOCbjaL7Wg+plbe0m3CuFWXs/RmbfGLmj1g=";
+  };
+  installPhase = ''
+    tar xf ${finalAttrs.src}
+    mkdir -p $out/share/java
+    cp commons-fileupload-*-bin/*.jar $out/share/java/
+  '';
+
+  meta = {
+    homepage = "https://commons.apache.org/proper/commons-fileupload";
+    description = "Makes it easy to add robust, high-performance, file upload capability to your servlets and web applications";
+    maintainers = [ ];
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.asl20;
+    platforms = with lib.platforms; unix;
+  };
+})
diff --git a/pkgs/by-name/co/commons-io/package.nix b/pkgs/by-name/co/commons-io/package.nix
new file mode 100644
index 000000000000..d287b97d5af1
--- /dev/null
+++ b/pkgs/by-name/co/commons-io/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "2.21.0";
+  pname = "commons-io";
+
+  src = fetchurl {
+    url = "mirror://apache/commons/io/binaries/commons-io-${finalAttrs.version}-bin.tar.gz";
+    hash = "sha256-x2Szn/hbuYWX+8J0ZHV9XAY0L5PQlvtIKpV2MJSic4w=";
+  };
+
+  installPhase = ''
+    tar xf ${finalAttrs.src}
+    mkdir -p $out/share/java
+    cp *.jar $out/share/java/
+  '';
+
+  meta = {
+    homepage = "https://commons.apache.org/proper/commons-io";
+    description = "Library of utilities to assist with developing IO functionality";
+    maintainers = [ ];
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.asl20;
+    platforms = with lib.platforms; unix;
+  };
+})
diff --git a/pkgs/by-name/co/commons-lang/package.nix b/pkgs/by-name/co/commons-lang/package.nix
new file mode 100644
index 000000000000..6bbb259df4a2
--- /dev/null
+++ b/pkgs/by-name/co/commons-lang/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "3.20.0";
+  pname = "commons-lang";
+
+  src = fetchurl {
+    url = "mirror://apache/commons/lang/binaries/commons-lang3-${finalAttrs.version}-bin.tar.gz";
+    hash = "sha256-p3h128i3tofknZFM8Az3I3pUj0FjwqZFZbPamZ2LAk8=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    tar xf ${finalAttrs.src}
+    mkdir -p $out/share/java
+    cp *.jar $out/share/java/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Provides additional methods to manipulate standard Java library classes";
+    homepage = "https://commons.apache.org/proper/commons-lang";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+    platforms = with lib.platforms; unix;
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+  };
+})
diff --git a/pkgs/by-name/co/commons-logging/package.nix b/pkgs/by-name/co/commons-logging/package.nix
new file mode 100644
index 000000000000..a1f5961e687f
--- /dev/null
+++ b/pkgs/by-name/co/commons-logging/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "commons-logging";
+  version = "1.3.5";
+
+  src = fetchurl {
+    url = "mirror://apache/commons/logging/binaries/commons-logging-${finalAttrs.version}-bin.tar.gz";
+    sha256 = "sha256-4s/DfNYp/CXSIAtUAUHC2GReQrmlhpN8tRwvpHmB2G0=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/java
+    cp commons-logging-*.jar $out/share/java/
+  '';
+
+  meta = {
+    description = "Wrapper around a variety of logging API implementations";
+    homepage = "https://commons.apache.org/proper/commons-logging";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/co/commons-math/package.nix b/pkgs/by-name/co/commons-math/package.nix
new file mode 100644
index 000000000000..a0a598d09fa2
--- /dev/null
+++ b/pkgs/by-name/co/commons-math/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "3.6.1";
+  pname = "commons-math";
+
+  src = fetchurl {
+    url = "mirror://apache/commons/math/binaries/commons-math3-${finalAttrs.version}-bin.tar.gz";
+    sha256 = "0x4nx5pngv2n4ga11c1s4w2mf6cwydwkgs7da6wwvcjraw57bhkz";
+  };
+
+  installPhase = ''
+    tar xf ${finalAttrs.src}
+    mkdir -p $out/share/java
+    cp *.jar $out/share/java/
+  '';
+
+  meta = {
+    homepage = "https://commons.apache.org/proper/commons-math/";
+    description = "Library of lightweight, self-contained mathematics and statistics components";
+    maintainers = [ ];
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.asl20;
+    platforms = with lib.platforms; unix;
+  };
+})
diff --git a/pkgs/by-name/co/commonsBcel/package.nix b/pkgs/by-name/co/commonsBcel/package.nix
deleted file mode 100644
index 9e6fae6adf90..000000000000
--- a/pkgs/by-name/co/commonsBcel/package.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  version = "6.10.0";
-  pname = "commons-bcel";
-
-  src = fetchurl {
-    url = "mirror://apache/commons/bcel/binaries/bcel-${finalAttrs.version}-bin.tar.gz";
-    hash = "sha256-RRVXxPtwbT9AX92T60uDJpFWF6DiotcG1KvKrlFfEWU=";
-  };
-
-  installPhase = ''
-    tar xf ${finalAttrs.src}
-    mkdir -p $out/share/java
-    cp bcel-${finalAttrs.version}.jar $out/share/java/
-  '';
-
-  meta = {
-    homepage = "https://commons.apache.org/proper/commons-bcel/";
-    description = "Gives users a convenient way to analyze, create, and manipulate (binary) Java class files";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    maintainers = [ ];
-    license = lib.licenses.asl20;
-    platforms = with lib.platforms; unix;
-  };
-})
diff --git a/pkgs/by-name/co/commonsBsf/package.nix b/pkgs/by-name/co/commonsBsf/package.nix
deleted file mode 100644
index 96cdd942da05..000000000000
--- a/pkgs/by-name/co/commonsBsf/package.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "commons-bsf";
-  version = "2.4.0";
-
-  src = fetchurl {
-    url = "mirror://apache/commons/bsf/binaries/bsf-bin-${finalAttrs.version}.tar.gz";
-    sha256 = "1my3hv4y8cvrd1kr315wvbjqsamzlzswnbqcmsa2m4hqcafddfr8";
-  };
-
-  installPhase = ''
-    mkdir -p $out/share/java
-    cp lib/bsf.jar $out/share/java/
-  '';
-
-  meta = {
-    description = "Interface to scripting languages, including JSR-223";
-    homepage = "https://commons.apache.org/proper/commons-bsf/";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/co/commonsCompress/package.nix b/pkgs/by-name/co/commonsCompress/package.nix
deleted file mode 100644
index a80ea02fafba..000000000000
--- a/pkgs/by-name/co/commonsCompress/package.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  version = "1.28.0";
-  pname = "commons-compress";
-
-  src = fetchurl {
-    url = "mirror://apache/commons/compress/binaries/commons-compress-${finalAttrs.version}-bin.tar.gz";
-    sha256 = "sha256-VfAt77mP79azaGiP4+aY5rg2dUFhr59woL6tv2eza5I=";
-  };
-
-  installPhase = ''
-    tar xf ${finalAttrs.src}
-    mkdir -p $out/share/java
-    cp *.jar $out/share/java/
-  '';
-
-  meta = {
-    homepage = "https://commons.apache.org/proper/commons-compress";
-    description = "Allows manipulation of ar, cpio, Unix dump, tar, zip, gzip, XZ, Pack200, bzip2, 7z, arj, lzma, snappy, DEFLATE and Z files";
-    maintainers = [ ];
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.asl20;
-    platforms = with lib.platforms; unix;
-  };
-})
diff --git a/pkgs/by-name/co/commonsDaemon/package.nix b/pkgs/by-name/co/commonsDaemon/package.nix
deleted file mode 100644
index d20f3855031c..000000000000
--- a/pkgs/by-name/co/commonsDaemon/package.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  version = "1.5.1";
-  pname = "commons-daemon";
-
-  src = fetchurl {
-    url = "mirror://apache/commons/daemon/binaries/commons-daemon-${finalAttrs.version}-bin.tar.gz";
-    hash = "sha256-pw+2L45wlKKtN0qKkihfbOyP+m9+kEHGdJ2WsovcxlY=";
-  };
-
-  installPhase = ''
-    tar xf ${finalAttrs.src}
-    mkdir -p $out/share/java
-    cp *.jar $out/share/java/
-  '';
-
-  meta = {
-    homepage = "https://commons.apache.org/proper/commons-daemon";
-    description = "Apache Commons Daemon software is a set of utilities and Java support classes for running Java applications as server processes";
-    maintainers = with lib.maintainers; [ rsynnest ];
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.asl20;
-    platforms = with lib.platforms; unix;
-  };
-})
diff --git a/pkgs/by-name/co/commonsFileUpload/package.nix b/pkgs/by-name/co/commonsFileUpload/package.nix
deleted file mode 100644
index f0aaaf9a1129..000000000000
--- a/pkgs/by-name/co/commonsFileUpload/package.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  version = "1.5";
-  pname = "commons-fileupload";
-
-  src = fetchurl {
-    url = "mirror://apache/commons/fileupload/binaries/commons-fileupload-${finalAttrs.version}-bin.tar.gz";
-    sha256 = "sha256-r7EGiih4qOCbjaL7Wg+plbe0m3CuFWXs/RmbfGLmj1g=";
-  };
-  installPhase = ''
-    tar xf ${finalAttrs.src}
-    mkdir -p $out/share/java
-    cp commons-fileupload-*-bin/*.jar $out/share/java/
-  '';
-
-  meta = {
-    homepage = "https://commons.apache.org/proper/commons-fileupload";
-    description = "Makes it easy to add robust, high-performance, file upload capability to your servlets and web applications";
-    maintainers = [ ];
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.asl20;
-    platforms = with lib.platforms; unix;
-  };
-})
diff --git a/pkgs/by-name/co/commonsIo/package.nix b/pkgs/by-name/co/commonsIo/package.nix
deleted file mode 100644
index d287b97d5af1..000000000000
--- a/pkgs/by-name/co/commonsIo/package.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  version = "2.21.0";
-  pname = "commons-io";
-
-  src = fetchurl {
-    url = "mirror://apache/commons/io/binaries/commons-io-${finalAttrs.version}-bin.tar.gz";
-    hash = "sha256-x2Szn/hbuYWX+8J0ZHV9XAY0L5PQlvtIKpV2MJSic4w=";
-  };
-
-  installPhase = ''
-    tar xf ${finalAttrs.src}
-    mkdir -p $out/share/java
-    cp *.jar $out/share/java/
-  '';
-
-  meta = {
-    homepage = "https://commons.apache.org/proper/commons-io";
-    description = "Library of utilities to assist with developing IO functionality";
-    maintainers = [ ];
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.asl20;
-    platforms = with lib.platforms; unix;
-  };
-})
diff --git a/pkgs/by-name/co/commonsLang/package.nix b/pkgs/by-name/co/commonsLang/package.nix
deleted file mode 100644
index 6bbb259df4a2..000000000000
--- a/pkgs/by-name/co/commonsLang/package.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  version = "3.20.0";
-  pname = "commons-lang";
-
-  src = fetchurl {
-    url = "mirror://apache/commons/lang/binaries/commons-lang3-${finalAttrs.version}-bin.tar.gz";
-    hash = "sha256-p3h128i3tofknZFM8Az3I3pUj0FjwqZFZbPamZ2LAk8=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-    tar xf ${finalAttrs.src}
-    mkdir -p $out/share/java
-    cp *.jar $out/share/java/
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Provides additional methods to manipulate standard Java library classes";
-    homepage = "https://commons.apache.org/proper/commons-lang";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-    platforms = with lib.platforms; unix;
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-  };
-})
diff --git a/pkgs/by-name/co/commonsLogging/package.nix b/pkgs/by-name/co/commonsLogging/package.nix
deleted file mode 100644
index a1f5961e687f..000000000000
--- a/pkgs/by-name/co/commonsLogging/package.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "commons-logging";
-  version = "1.3.5";
-
-  src = fetchurl {
-    url = "mirror://apache/commons/logging/binaries/commons-logging-${finalAttrs.version}-bin.tar.gz";
-    sha256 = "sha256-4s/DfNYp/CXSIAtUAUHC2GReQrmlhpN8tRwvpHmB2G0=";
-  };
-
-  installPhase = ''
-    mkdir -p $out/share/java
-    cp commons-logging-*.jar $out/share/java/
-  '';
-
-  meta = {
-    description = "Wrapper around a variety of logging API implementations";
-    homepage = "https://commons.apache.org/proper/commons-logging";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/co/commonsMath/package.nix b/pkgs/by-name/co/commonsMath/package.nix
deleted file mode 100644
index a0a598d09fa2..000000000000
--- a/pkgs/by-name/co/commonsMath/package.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  version = "3.6.1";
-  pname = "commons-math";
-
-  src = fetchurl {
-    url = "mirror://apache/commons/math/binaries/commons-math3-${finalAttrs.version}-bin.tar.gz";
-    sha256 = "0x4nx5pngv2n4ga11c1s4w2mf6cwydwkgs7da6wwvcjraw57bhkz";
-  };
-
-  installPhase = ''
-    tar xf ${finalAttrs.src}
-    mkdir -p $out/share/java
-    cp *.jar $out/share/java/
-  '';
-
-  meta = {
-    homepage = "https://commons.apache.org/proper/commons-math/";
-    description = "Library of lightweight, self-contained mathematics and statistics components";
-    maintainers = [ ];
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.asl20;
-    platforms = with lib.platforms; unix;
-  };
-})
diff --git a/pkgs/by-name/js/jsvc/package.nix b/pkgs/by-name/js/jsvc/package.nix
index 93676c52c643..197a3baf2e41 100644
--- a/pkgs/by-name/js/jsvc/package.nix
+++ b/pkgs/by-name/js/jsvc/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  commonsDaemon,
+  commons-daemon,
   jdk,
   makeWrapper,
   jre,
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-SPnE5jrw1zAy7vIzGrjp0+B4SwCLoufLef3XUcUgK6Y=";
   };
 
-  buildInputs = [ commonsDaemon ];
+  buildInputs = [ commons-daemon ];
   nativeBuildInputs = [
     jdk
     makeWrapper
diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json
index efdaccadfd5a..25abb9d1d6fe 100644
--- a/pkgs/development/r-modules/cran-packages.json
+++ b/pkgs/development/r-modules/cran-packages.json
@@ -5969,7 +5969,7 @@
       "name": "ChoR",
       "version": "0.0-4",
       "sha256": "08mildsx542zfm0kcdakcv7c71hb4jgbcq1lhidf0fz76zj1pzk1",
-      "depends": ["commonsMath", "rJava"]
+      "depends": ["commons-math", "rJava"]
     },
     "ChoiceModelR": {
       "name": "ChoiceModelR",
@@ -54295,8 +54295,8 @@
       "sha256": "0139jfaal03099kdykcljypaznrd7linx7x6fcm1wpgzykwxfivz",
       "depends": []
     },
-    "commonsMath": {
-      "name": "commonsMath",
+    "commons-math": {
+      "name": "commons-math",
       "version": "1.2.8",
       "sha256": "0qbb7c5xqffq17i636qf9ppanxlmph9wym9bz6n4dhscfniw14q8",
       "depends": []
@@ -147970,7 +147970,7 @@
       "name": "aibd",
       "version": "0.1.9",
       "sha256": "1ispw8y0k665fdpw1c0swmhzl596jr89lnwyq741ak6ic92s3pzz",
-      "depends": ["commonsMath", "rscala"],
+      "depends": ["commons-math", "rscala"],
       "broken": true
     },
     "aidar": {
@@ -152380,7 +152380,7 @@
       "name": "expands",
       "version": "2.1.3",
       "sha256": "00zb57gmpj86c7rvpqywpn4c5wl51immps935n3hd2fyk73vqljh",
-      "depends": ["ape", "commonsMath", "flexclust", "flexmix", "gplots", "matlab", "moments", "NbClust", "plyr", "RColorBrewer", "rJava"],
+      "depends": ["ape", "commons-math", "flexclust", "flexmix", "gplots", "matlab", "moments", "NbClust", "plyr", "RColorBrewer", "rJava"],
       "broken": true
     },
     "expectreg": {
@@ -162523,7 +162523,7 @@
       "name": "shallot",
       "version": "0.4.10",
       "sha256": "05ciafpahcrsh9kwg1yqwbmanvkbv1i1cjjpvq3w4cdqkhn4fam7",
-      "depends": ["commonsMath", "rscala"],
+      "depends": ["commons-math", "rscala"],
       "broken": true
     },
     "shiny_info": {
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..86f33a714a5a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -493,6 +493,15 @@ mapAliases {
   collada2gltf = throw "collada2gltf has been removed from Nixpkgs, as it has been unmaintained upstream for 5 years and does not build with supported GCC versions"; # Addd 2025-08-08
   colloid-kde = throw "'colloid-kde' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   colorstorm = throw "'colorstorm' has been removed because it was unmaintained in nixpkgs and upstream was rewritten."; # Added 2025-06-15
+  commonsBcel = warnAlias "'commonsBcel' has been renamed to 'commons-bcel'" commons-bcel; # Added 2026-02-08
+  commonsBsf = warnAlias "'commonsBsf' has been renamed to 'commons-bsf'" commons-bsf; # Added 2026-02-08
+  commonsCompress = warnAlias "'commonsCompress' has been renamed to 'commons-compress'" commons-compress; # Added 2026-02-08
+  commonsDaemon = warnAlias "'commonsDaemon' has been renamed to 'commons-daemon'" commons-daemon; # Added 2026-02-08
+  commonsFileUpload = warnAlias "'commonsFileUpload' has been renamed to 'commons-fileupload'" commons-fileupload; # Added 2026-02-08
+  commonsIo = warnAlias "'commonsIo' has been renamed to 'commons-io'" commons-io; # Added 2026-02-08
+  commonsLang = warnAlias "'commonsLang' has been renamed to 'commons-lang'" commons-lang; # Added 2026-02-08
+  commonsLogging = warnAlias "'commonsLogging' has been renamed to 'commons-logging'" commons-logging; # Added 2026-02-08
+  commonsMath = warnAlias "'commonsMath' has been renamed to 'commons-math'" commons-math; # Added 2026-02-08
   computecpp = throw "'computecpp' has been removed because its source has been pulled"; # Added 2025-12-20
   computecpp-unwrapped = throw "'computecpp-unwrapped' has been removed because its source has been pulled"; # Added 2025-12-20
   conduwuit = throw "'conduwuit' has been removed as the upstream repository has been deleted. Consider migrating to 'matrix-conduit', 'matrix-continuwuity' or 'matrix-tuwunel' instead."; # Added 2025-08-08
