From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] various: fix pname misuse in urls (manual)
Date: Sat, 07 Mar 2026 09:13:50 +0000
Message-ID: <497499.patch.eee64e9668f6@nixpkgs.nixlore.dev>
In-Reply-To: <497499@nixpkgs.nixlore.dev>
References: <497499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497499/commits/eee64e9668f62e7cb7a235814fb255f4486cbde7
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there shouldn't be any rebuilds

after this all uses of ' url = .*pname.*' in pkgs/by-name are for generic
sources (fetching multiple sources with similar urls but different pnames)
or changes that cause rebuilds and thus moved to #497504
---
 pkgs/by-name/al/alice/package.nix                      |  4 +---
 pkgs/by-name/ca/cairo/package.nix                      |  4 ++--
 pkgs/by-name/cy/cyrus_sasl/package.nix                 |  6 +++---
 pkgs/by-name/dr/drumgizmo/package.nix                  |  2 +-
 .../ep/epson-workforce-635-nx625-series/package.nix    |  4 ++--
 pkgs/by-name/ex/expat/package.nix                      |  5 +----
 pkgs/by-name/fr/fribidi/package.nix                    |  4 +---
 pkgs/by-name/g1/g15daemon/package.nix                  |  4 ++--
 pkgs/by-name/go/gomplate/package.nix                   |  2 +-
 pkgs/by-name/ke/kexec-tools/package.nix                |  4 ++--
 pkgs/by-name/lf/lftp/package.nix                       |  4 ++--
 pkgs/by-name/li/libffiReal/package.nix                 |  4 +---
 pkgs/by-name/mp/mpfr/package.nix                       |  4 ++--
 pkgs/by-name/mu/mupdf/package.nix                      |  2 +-
 pkgs/by-name/pa/pari/package.nix                       |  4 ++--
 pkgs/by-name/ps/pstree/package.nix                     |  6 +++---
 pkgs/by-name/qt/qtcreator/package.nix                  |  2 +-
 pkgs/by-name/ro/roapi-http/package.nix                 |  2 +-
 pkgs/by-name/sp/sparrow/package.nix                    | 10 +++++-----
 pkgs/by-name/wo/worldofgoo/package.nix                 |  6 +++---
 pkgs/by-name/ya/yandex-disk/package.nix                |  4 ++--
 pkgs/by-name/zo/zookeeper_mt/package.nix               |  4 ++--
 22 files changed, 41 insertions(+), 50 deletions(-)

diff --git a/pkgs/by-name/al/alice/package.nix b/pkgs/by-name/al/alice/package.nix
index daf66b775658..353ed23d3d43 100644
--- a/pkgs/by-name/al/alice/package.nix
+++ b/pkgs/by-name/al/alice/package.nix
@@ -14,9 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   src = fetchzip {
-    url =
-      with finalAttrs;
-      "https://github.com/cyrealtype/${pname}/releases/download/v${version}/${pname}-v${version}.zip";
+    url = "https://github.com/cyrealtype/Alice/releases/download/v${finalAttrs.version}/Alice-v${finalAttrs.version}.zip";
     stripRoot = false;
     hash = "sha256-p+tE3DECfJyBIPyafGZ8jDYQ1lPb+iAnEwLyaUy7DW0=";
   };
diff --git a/pkgs/by-name/ca/cairo/package.nix b/pkgs/by-name/ca/cairo/package.nix
index 163a15c9bfca..cf33f23bf6ab 100644
--- a/pkgs/by-name/ca/cairo/package.nix
+++ b/pkgs/by-name/ca/cairo/package.nix
@@ -30,7 +30,7 @@ in
 stdenv.mkDerivation (
   finalAttrs:
   let
-    inherit (finalAttrs) pname version;
+    inherit (finalAttrs) version;
   in
   {
     pname = "cairo";
@@ -39,7 +39,7 @@ stdenv.mkDerivation (
     src = fetchurl {
       url = "https://cairographics.org/${
         if lib.mod (builtins.fromJSON (lib.versions.minor version)) 2 == 0 then "releases" else "snapshots"
-      }/${pname}-${version}.tar.xz";
+      }/cairo-${version}.tar.xz";
       hash = "sha256-RF7YIIpuSCPeEianTKMZ02AOg/Y2n5mxQmUAZZnDLMs=";
     };
 
diff --git a/pkgs/by-name/cy/cyrus_sasl/package.nix b/pkgs/by-name/cy/cyrus_sasl/package.nix
index 16f83afbec07..a28ad6e20b30 100644
--- a/pkgs/by-name/cy/cyrus_sasl/package.nix
+++ b/pkgs/by-name/cy/cyrus_sasl/package.nix
@@ -24,9 +24,9 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     urls = [
-      "https://github.com/cyrusimap/${pname}/releases/download/${pname}-${version}/${pname}-${version}.tar.gz"
-      "http://www.cyrusimap.org/releases/${pname}-${version}.tar.gz"
-      "http://www.cyrusimap.org/releases/old/${pname}-${version}.tar.gz"
+      "https://github.com/cyrusimap/cyrus-sasl/releases/download/cyrus-sasl-${version}/cyrus-sasl-${version}.tar.gz"
+      "http://www.cyrusimap.org/releases/cyrus-sasl-${version}.tar.gz"
+      "http://www.cyrusimap.org/releases/old/cyrus-sasl-${version}.tar.gz"
     ];
     sha256 = "sha256-fM/Gq9Ae1nwaCSSzU+Um8bdmsh9C1FYu5jWo6/xbs4w=";
   };
diff --git a/pkgs/by-name/dr/drumgizmo/package.nix b/pkgs/by-name/dr/drumgizmo/package.nix
index cee0419ad314..d42b73e97294 100644
--- a/pkgs/by-name/dr/drumgizmo/package.nix
+++ b/pkgs/by-name/dr/drumgizmo/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   pname = "drumgizmo";
 
   src = fetchurl {
-    url = "https://www.drumgizmo.org/releases/${pname}-${version}/${pname}-${version}.tar.gz";
+    url = "https://www.drumgizmo.org/releases/drumgizmo-${version}/drumgizmo-${version}.tar.gz";
     sha256 = "sha256-AF8gQLiB29j963uI84TyNHIC0qwEWOCqmZIUWGq8V2o=";
   };
 
diff --git a/pkgs/by-name/ep/epson-workforce-635-nx625-series/package.nix b/pkgs/by-name/ep/epson-workforce-635-nx625-series/package.nix
index f7ade623ba4d..54336379bb89 100644
--- a/pkgs/by-name/ep/epson-workforce-635-nx625-series/package.nix
+++ b/pkgs/by-name/ep/epson-workforce-635-nx625-series/package.nix
@@ -21,8 +21,8 @@ stdenv.mkDerivation rec {
   src = fetchurl {
     # NOTE: Don't forget to update the webarchive link too!
     urls = [
-      "https://download.ebz.epson.net/dsc/op/stable/SRPMS/${pname}-${version}-1lsb3.2.src.rpm"
-      "https://web.archive.org/web/https://download.ebz.epson.net/dsc/op/stable/SRPMS/${pname}-${version}-1lsb3.2.src.rpm"
+      "https://download.ebz.epson.net/dsc/op/stable/SRPMS/epson-inkjet-printer-workforce-635-nx625-series-${version}-1lsb3.2.src.rpm"
+      "https://web.archive.org/web/https://download.ebz.epson.net/dsc/op/stable/SRPMS/epson-inkjet-printer-workforce-635-nx625-series-${version}-1lsb3.2.src.rpm"
     ];
     sha256 = "19nb2h0y9rvv6rg7j262f8sqap9kjvz8kmisxnjg1w0v19zb9zf2";
   };
diff --git a/pkgs/by-name/ex/expat/package.nix b/pkgs/by-name/ex/expat/package.nix
index 80f5f017a36a..e2fb9fb27b66 100644
--- a/pkgs/by-name/ex/expat/package.nix
+++ b/pkgs/by-name/ex/expat/package.nix
@@ -16,7 +16,6 @@
 # cannot use fetchpatch! All mutable patches (generated by GitHub or
 # cgit) that are needed here should be included directly in Nixpkgs as
 # files.
-
 let
   version = "2.7.4";
   tag = "R_${lib.replaceStrings [ "." ] [ "_" ] version}";
@@ -26,9 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   inherit version;
 
   src = fetchurl {
-    url =
-      with finalAttrs;
-      "https://github.com/libexpat/libexpat/releases/download/${tag}/${pname}-${version}.tar.xz";
+    url = "https://github.com/libexpat/libexpat/releases/download/${tag}/expat-${finalAttrs.version}.tar.xz";
     hash = "sha256-npyrtFfB4J3pHbJwbYNlZFeSY46zvh+U27IUkwEIasA=";
   };
 
diff --git a/pkgs/by-name/fr/fribidi/package.nix b/pkgs/by-name/fr/fribidi/package.nix
index f8fd5f3171c9..7b7d8add8fa2 100644
--- a/pkgs/by-name/fr/fribidi/package.nix
+++ b/pkgs/by-name/fr/fribidi/package.nix
@@ -23,9 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # NOTE: Only URL tarball has "Have pre-generated man pages: true", which works-around upstream usage of some rare ancient `c2man` fossil application.
   src = fetchurl {
-    url =
-      with finalAttrs;
-      "https://github.com/fribidi/fribidi/releases/download/v${version}/${pname}-${version}.tar.xz";
+    url = "https://github.com/fribidi/fribidi/releases/download/v${finalAttrs.version}/fribidi-${finalAttrs.version}.tar.xz";
     sha256 = "sha256-GxzeWyNdQEeekb4vDoijCeMhTIq0cOyKJ0TYKlqeoFw=";
   };
 
diff --git a/pkgs/by-name/g1/g15daemon/package.nix b/pkgs/by-name/g1/g15daemon/package.nix
index 09088443deca..98cbbc7b1bbe 100644
--- a/pkgs/by-name/g1/g15daemon/package.nix
+++ b/pkgs/by-name/g1/g15daemon/package.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
   version = "1.9.5.3";
 
   src = fetchurl {
-    url = "mirror://sourceforge/${pname}/G15Daemon%201.9x/${version}/${pname}-${version}.tar.bz2";
+    url = "mirror://sourceforge/g15daemon/G15Daemon%201.9x/${version}/g15daemon-${version}.tar.bz2";
     sha256 = "1613gsp5dgilwbshqxxhiyw73ksngnam7n1iw6yxdjkp9fyd2a3d";
   };
 
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
       patch =
         fname: sha256:
         fetchurl {
-          url = "https://raw.githubusercontent.com/archlinux/svntogit-community/c0b0b6d4d6d7b79eca68123b20e0c9fb82e1c6e1/g15daemon/trunk/${pname}-${version}-${fname}.patch";
+          url = "https://raw.githubusercontent.com/archlinux/svntogit-community/c0b0b6d4d6d7b79eca68123b20e0c9fb82e1c6e1/g15daemon/trunk/g15daemon-${version}-${fname}.patch";
           name = "${fname}.patch";
           inherit sha256;
         };
diff --git a/pkgs/by-name/go/gomplate/package.nix b/pkgs/by-name/go/gomplate/package.nix
index f04bc2fa8f89..6c18f526ffda 100644
--- a/pkgs/by-name/go/gomplate/package.nix
+++ b/pkgs/by-name/go/gomplate/package.nix
@@ -19,7 +19,7 @@ buildGoModule (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-X github.com/${finalAttrs.src.owner}/${finalAttrs.pname}/v4/version.Version=${finalAttrs.version}"
+    "-X github.com/${finalAttrs.src.owner}/${finalAttrs.src.repo}/v4/version.Version=${finalAttrs.version}"
   ];
 
   preCheck = ''
diff --git a/pkgs/by-name/ke/kexec-tools/package.nix b/pkgs/by-name/ke/kexec-tools/package.nix
index fa65622e8444..66838eed4e06 100644
--- a/pkgs/by-name/ke/kexec-tools/package.nix
+++ b/pkgs/by-name/ke/kexec-tools/package.nix
@@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     urls = [
-      "mirror://kernel/linux/utils/kernel/kexec/${pname}-${version}.tar.xz"
-      "http://horms.net/projects/kexec/kexec-tools/${pname}-${version}.tar.xz"
+      "mirror://kernel/linux/utils/kernel/kexec/kexec-tools-${version}.tar.xz"
+      "http://horms.net/projects/kexec/kexec-tools/kexec-tools-${version}.tar.xz"
     ];
     sha256 = "sha256-j4FCKl/SNiz2ywAbUR5TVWXtDzLC9EUfteto/tZxCl0=";
   };
diff --git a/pkgs/by-name/lf/lftp/package.nix b/pkgs/by-name/lf/lftp/package.nix
index 5c6f64733857..4f9b93fd0086 100644
--- a/pkgs/by-name/lf/lftp/package.nix
+++ b/pkgs/by-name/lf/lftp/package.nix
@@ -19,8 +19,8 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     urls = [
-      "https://lftp.yar.ru/ftp/${pname}-${version}.tar.xz"
-      "https://ftp.st.ryukoku.ac.jp/pub/network/ftp/lftp/${pname}-${version}.tar.xz"
+      "https://lftp.yar.ru/ftp/lftp-${version}.tar.xz"
+      "https://ftp.st.ryukoku.ac.jp/pub/network/ftp/lftp/lftp-${version}.tar.xz"
     ];
     sha256 = "sha256-lucZnXk1vjPPaxFh6VWyqrQKt37N8qGc6k/BGT9Fftw=";
   };
diff --git a/pkgs/by-name/li/libffiReal/package.nix b/pkgs/by-name/li/libffiReal/package.nix
index 0869a82c1d16..1d45cb3b884b 100644
--- a/pkgs/by-name/li/libffiReal/package.nix
+++ b/pkgs/by-name/li/libffiReal/package.nix
@@ -16,9 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "3.5.2";
 
   src = fetchurl {
-    url =
-      with finalAttrs;
-      "https://github.com/libffi/libffi/releases/download/v${version}/${pname}-${version}.tar.gz";
+    url = "https://github.com/libffi/libffi/releases/download/v${finalAttrs.version}/libffi-${finalAttrs.version}.tar.gz";
     hash = "sha256-86MIKiOzfCk6T80QUxR7Nx8v+R+n6hsqUuM1Z2usgtw=";
   };
 
diff --git a/pkgs/by-name/mp/mpfr/package.nix b/pkgs/by-name/mp/mpfr/package.nix
index 91199418e254..03fb1dbf8139 100644
--- a/pkgs/by-name/mp/mpfr/package.nix
+++ b/pkgs/by-name/mp/mpfr/package.nix
@@ -18,8 +18,8 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     urls = [
-      "https://www.mpfr.org/${pname}-${version}/${pname}-${version}.tar.xz"
-      "mirror://gnu/mpfr/${pname}-${version}.tar.xz"
+      "https://www.mpfr.org/mpfr-${version}/mpfr-${version}.tar.xz"
+      "mirror://gnu/mpfr/mpfr-${version}.tar.xz"
     ];
     hash = "sha256-tnugOD736KhWNzTi6InvXsPDuJigHQD6CmhprYHGzgE=";
   };
diff --git a/pkgs/by-name/mu/mupdf/package.nix b/pkgs/by-name/mu/mupdf/package.nix
index 8decbcb600dd..b1ead05e2aab 100644
--- a/pkgs/by-name/mu/mupdf/package.nix
+++ b/pkgs/by-name/mu/mupdf/package.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
   pname = "mupdf";
 
   src = fetchurl {
-    url = "https://mupdf.com/downloads/archive/${pname}-${version}-source.tar.gz";
+    url = "https://mupdf.com/downloads/archive/mupdf-${version}-source.tar.gz";
     hash = "sha256-riRCQW3kmRgtN6UmxvorrMejvtWoiNETygSERITf58Y=";
   };
 
diff --git a/pkgs/by-name/pa/pari/package.nix b/pkgs/by-name/pa/pari/package.nix
index 4f0c3f7f6f8c..eabc8fea9b75 100644
--- a/pkgs/by-name/pa/pari/package.nix
+++ b/pkgs/by-name/pa/pari/package.nix
@@ -19,9 +19,9 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     urls = [
-      "https://pari.math.u-bordeaux.fr/pub/pari/unix/${pname}-${version}.tar.gz"
+      "https://pari.math.u-bordeaux.fr/pub/pari/unix/pari-${version}.tar.gz"
       # old versions are at the url below
-      "https://pari.math.u-bordeaux.fr/pub/pari/OLD/${lib.versions.majorMinor version}/${pname}-${version}.tar.gz"
+      "https://pari.math.u-bordeaux.fr/pub/pari/OLD/${lib.versions.majorMinor version}/pari-${version}.tar.gz"
     ];
     hash = "sha256-jZxPzVhMRo0n4PI8NoNlhyhEUglMSxxATCDEuBBGLcs=";
   };
diff --git a/pkgs/by-name/ps/pstree/package.nix b/pkgs/by-name/ps/pstree/package.nix
index 9ab45b646084..4d993207541a 100644
--- a/pkgs/by-name/ps/pstree/package.nix
+++ b/pkgs/by-name/ps/pstree/package.nix
@@ -10,9 +10,9 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     urls = [
-      "https://distfiles.macports.org/${pname}/${pname}-${version}.tar.gz"
-      "https://fossies.org/linux/misc/${pname}-${version}.tar.gz"
-      "ftp://ftp.thp.uni-duisburg.de/pub/source/${pname}-${version}.tar.gz"
+      "https://distfiles.macports.org/pstree/pstree-${version}.tar.gz"
+      "https://fossies.org/linux/misc/pstree-${version}.tar.gz"
+      "ftp://ftp.thp.uni-duisburg.de/pub/source/pstree-${version}.tar.gz"
     ];
     sha256 = "17s7v15c4gryjpi11y1xq75022nkg4ggzvjlq2dkmyg67ssc76vw";
   };
diff --git a/pkgs/by-name/qt/qtcreator/package.nix b/pkgs/by-name/qt/qtcreator/package.nix
index 2f3366ee1a9b..506ba21eb046 100644
--- a/pkgs/by-name/qt/qtcreator/package.nix
+++ b/pkgs/by-name/qt/qtcreator/package.nix
@@ -23,7 +23,7 @@ let
   pname = "qtcreator";
   version = "18.0.2";
   src = fetchurl {
-    url = "mirror://qt/official_releases/${pname}/${lib.versions.majorMinor version}/${version}/qt-creator-opensource-src-${version}.tar.xz";
+    url = "mirror://qt/official_releases/qtcreator/${lib.versions.majorMinor version}/${version}/qt-creator-opensource-src-${version}.tar.xz";
     hash = "sha256-HP9kIjMjS23dQDidBeSQWAj5j9RDQhh/6RCSkKBJLIg=";
   };
   goModules =
diff --git a/pkgs/by-name/ro/roapi-http/package.nix b/pkgs/by-name/ro/roapi-http/package.nix
index 97364da05734..d7db90cae293 100644
--- a/pkgs/by-name/ro/roapi-http/package.nix
+++ b/pkgs/by-name/ro/roapi-http/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
   inherit pname version;
 
   src = fetchurl {
-    url = "https://github.com/roapi/roapi/releases/download/${pname}-v${version}/${pname}-${target}.tar.gz";
+    url = "https://github.com/roapi/roapi/releases/download/roapi-http-v${version}/roapi-http-${target}.tar.gz";
     sha256 = "sha256-lv6BHg/LkrOlyq8D1udAYW8/AbZRb344YCcVnwo3ZHk=";
   };
   dontUnpack = true;
diff --git a/pkgs/by-name/sp/sparrow/package.nix b/pkgs/by-name/sp/sparrow/package.nix
index 4086c3ccd212..6beff46c2055 100644
--- a/pkgs/by-name/sp/sparrow/package.nix
+++ b/pkgs/by-name/sp/sparrow/package.nix
@@ -38,7 +38,7 @@ let
 
   # nixpkgs-update: no auto update
   src = fetchurl {
-    url = "https://github.com/sparrowwallet/${pname}/releases/download/${version}/sparrowwallet-${version}-${sparrowArch}.tar.gz";
+    url = "https://github.com/sparrowwallet/sparrow/releases/download/${version}/sparrowwallet-${version}-${sparrowArch}.tar.gz";
     hash =
       {
         x86_64-linux = "sha256-9rkyTEi+KvFDvMCSNkedxX9lYZPZvGwCClLz87DXrKc=";
@@ -72,12 +72,12 @@ let
   };
 
   manifest = fetchurl {
-    url = "https://github.com/sparrowwallet/${pname}/releases/download/${version}/${pname}-${version}-manifest.txt";
+    url = "https://github.com/sparrowwallet/sparrow/releases/download/${version}/sparrow-${version}-manifest.txt";
     hash = "sha256-hPgRK1pMnhpAOWFO+bySXgE7I1rJf1MVrA5FdIkSgu4=";
   };
 
   manifestSignature = fetchurl {
-    url = "https://github.com/sparrowwallet/${pname}/releases/download/${version}/${pname}-${version}-manifest.txt.asc";
+    url = "https://github.com/sparrowwallet/sparrow/releases/download/${version}/sparrow-${version}-manifest.txt.asc";
     hash = "sha256-suHr5oM0QVVGQnv8zqFBAuHCUs3Ss1O9U3wx9Exmy7U=";
   };
 
@@ -230,8 +230,8 @@ let
   };
 in
 stdenvNoCC.mkDerivation rec {
-  inherit version src;
-  pname = "sparrow";
+  inherit pname version src;
+
   nativeBuildInputs = [
     makeWrapper
     copyDesktopItems
diff --git a/pkgs/by-name/wo/worldofgoo/package.nix b/pkgs/by-name/wo/worldofgoo/package.nix
index ef45a8a8d7c7..0b8cd1ab3b63 100644
--- a/pkgs/by-name/wo/worldofgoo/package.nix
+++ b/pkgs/by-name/wo/worldofgoo/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   helpMsg = ''
     We cannot download the full version automatically, as you require a license.
     Once you have bought a license, you need to add your downloaded version to the nix store.
-    You can do this by using "nix-prefetch-url file://\$PWD/${pname}.Linux.${version}.sh"
+    You can do this by using "nix-prefetch-url file://\$PWD/WorldOfGoo.Linux.${version}.sh"
     in the directory where you saved it.
   '';
 
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ unzip ];
-  sourceRoot = pname;
+  sourceRoot = "WorldOfGoo";
 
   libPath = lib.makeLibraryPath [
     stdenv.cc.cc
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     # zip archive attached to the end. Therefore a simple unzip does the job.
     # However, to avoid unzip errors, we need to strip those out first.
     tail -c +421887 ${src} > ${src}.zip
-    unzip -q ${src}.zip -d ${pname}
+    unzip -q ${src}.zip -d WorldOfGoo
   '';
 
   installPhase = ''
diff --git a/pkgs/by-name/ya/yandex-disk/package.nix b/pkgs/by-name/ya/yandex-disk/package.nix
index e79b072d1ce5..9f9becfe2b61 100644
--- a/pkgs/by-name/ya/yandex-disk/package.nix
+++ b/pkgs/by-name/ya/yandex-disk/package.nix
@@ -33,8 +33,8 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     urls = [
-      "https://repo.yandex.ru/yandex-disk/rpm/stable/${p.arch}/${pname}-${version}-1.fedora.${p.arch}.rpm"
-      "https://web.archive.org/web/${p.webarchive}/https://repo.yandex.ru/yandex-disk/rpm/stable/${p.arch}/${pname}-${version}-1.fedora.${p.arch}.rpm"
+      "https://repo.yandex.ru/yandex-disk/rpm/stable/${p.arch}/yandex-disk-${version}-1.fedora.${p.arch}.rpm"
+      "https://web.archive.org/web/${p.webarchive}/https://repo.yandex.ru/yandex-disk/rpm/stable/${p.arch}/yandex-disk-${version}-1.fedora.${p.arch}.rpm"
     ];
     sha256 = p.sha256;
   };
diff --git a/pkgs/by-name/zo/zookeeper_mt/package.nix b/pkgs/by-name/zo/zookeeper_mt/package.nix
index e81724314499..e619dbd936a3 100644
--- a/pkgs/by-name/zo/zookeeper_mt/package.nix
+++ b/pkgs/by-name/zo/zookeeper_mt/package.nix
@@ -15,11 +15,11 @@ stdenv.mkDerivation rec {
   version = lib.getVersion zookeeper;
 
   src = fetchurl {
-    url = "mirror://apache/zookeeper/${zookeeper.pname}-${version}/apache-${zookeeper.pname}-${version}.tar.gz";
+    url = "mirror://apache/zookeeper/zookeeper-${version}/apache-zookeeper-${version}.tar.gz";
     hash = "sha512-K8HvBwIdf0tHVotFoFuk0uYr2HFPsCKjPmK9xI/hHTxkpT1Tyx11Lxel9NlJppttillKMYAHvgrzinPDcQ7bdg==";
   };
 
-  sourceRoot = "apache-${zookeeper.pname}-${version}/zookeeper-client/zookeeper-client-c";
+  sourceRoot = "apache-zookeeper-${version}/zookeeper-client/zookeeper-client-c";
 
   nativeBuildInputs = [
     autoreconfHook
