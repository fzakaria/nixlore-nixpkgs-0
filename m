From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libreoffice-fresh: 26.2.1.2 -> 26.2.7.3
Date: Wed, 18 Nov 2026 09:05:24 +0000
Message-ID: <589828.patch.b6fa7e991e15@nixpkgs.nixlore.dev>
In-Reply-To: <589828@nixpkgs.nixlore.dev>
References: <589828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589828/commits/b6fa7e991e15b948b968c7a1cae6c7a3f2e5adf9
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/libreoffice/default.nix            |   7 +-
 .../office/libreoffice/src-fresh/deps.nix     | 330 +++++++++---------
 .../office/libreoffice/src-fresh/help.nix     |   4 +-
 .../office/libreoffice/src-fresh/main.nix     |   4 +-
 .../libreoffice/src-fresh/translations.nix    |   4 +-
 .../office/libreoffice/src-fresh/version.nix  |   2 +-
 6 files changed, 175 insertions(+), 176 deletions(-)

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index eef5d03ce22d..98e8c0b78ac5 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -397,7 +397,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Don't detect Qt paths from qmake, so our patched-in onese are used
     ./dont-detect-qt-paths-from-qmake.patch
-
+  ]
+  ++ lib.optionals (variant != "fresh") [
     # Fix build with Poppler 26.02
     (fetchpatch2 {
       url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libreoffice-still/-/raw/25.8.7-2/fix_build_with_poppler_26.02.0.patch";
@@ -418,8 +419,6 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libreoffice-still/-/raw/25.8.7-3/fix_build_with_poppler_26.06.0.patch";
       hash = "sha256-j66IsrzaqQ55MRVzhlw25guuoDtxx1D4XeJsBhgWP2c=";
     })
-  ]
-  ++ lib.optionals (variant != "fresh") [
     # Fix build with Poppler 26.01
     (fetchpatch2 {
       url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libreoffice-still/-/raw/25.8.7-2/fix_build_with_poppler_26.01.0.patch";
@@ -877,7 +876,7 @@ stdenv.mkDerivation (finalAttrs: {
   requiredSystemFeatures = [ "big-parallel" ];
 
   meta = {
-    knownVulnerabilities = lib.optionals (lib.versionOlder version "26.8") [
+    knownVulnerabilities = lib.optionals (lib.versionOlder version "26.2.7.3") [
       "LibreOffice 26.2 reached its end of life in June 2026."
       "CVE-2026-104692"
       "CVE-2026-104007"
diff --git a/pkgs/applications/office/libreoffice/src-fresh/deps.nix b/pkgs/applications/office/libreoffice/src-fresh/deps.nix
index 54761c791d9c..099b41a11b5d 100644
--- a/pkgs/applications/office/libreoffice/src-fresh/deps.nix
+++ b/pkgs/applications/office/libreoffice/src-fresh/deps.nix
@@ -1,10 +1,10 @@
 [
   {
-    name = "libabw-0.1.3.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libabw-0.1.3.tar.xz";
-    sha256 = "e763a9dc21c3d2667402d66e202e3f8ef4db51b34b79ef41f56cacb86dcd6eed";
+    name = "libabw-0.1.4.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libabw-0.1.4.tar.xz";
+    sha256 = "fa2685a3440da6e03a66a778480d93cb95f6064e4541e58e37397680760fd6a0";
     md5 = "";
-    md5name = "e763a9dc21c3d2667402d66e202e3f8ef4db51b34b79ef41f56cacb86dcd6eed-libabw-0.1.3.tar.xz";
+    md5name = "fa2685a3440da6e03a66a778480d93cb95f6064e4541e58e37397680760fd6a0-libabw-0.1.4.tar.xz";
   }
   {
     name = "phc-winner-argon2-20190702.tar.gz";
@@ -56,11 +56,11 @@
     md5name = "445ed8208a6e4823de1226a74ca319d3600e83f6369f99b14265006599c32ccb-cairo-1.18.4.tar.xz";
   }
   {
-    name = "libcdr-0.1.8.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libcdr-0.1.8.tar.xz";
-    sha256 = "ced677c8300b29c91d3004bb1dddf0b99761bf5544991c26c2ee8f427e87193c";
+    name = "libcdr-0.1.9.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libcdr-0.1.9.tar.xz";
+    sha256 = "f7bb6abdd7f226820f288a93dd8d07759833c0250d9e202af90f9b312c4665a3";
     md5 = "";
-    md5name = "ced677c8300b29c91d3004bb1dddf0b99761bf5544991c26c2ee8f427e87193c-libcdr-0.1.8.tar.xz";
+    md5name = "f7bb6abdd7f226820f288a93dd8d07759833c0250d9e202af90f9b312c4665a3-libcdr-0.1.9.tar.xz";
   }
   {
     name = "clucene-core-2.3.3.4.tar.gz";
@@ -84,11 +84,11 @@
     md5name = "e64b5fff88e04959154adbd5fb83331d91f2e04ac06454671cdfcbdff172b158-fast_float-8.2.2.tar.gz";
   }
   {
-    name = "libcmis-0.6.2.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libcmis-0.6.2.tar.xz";
-    sha256 = "1b5c2d7258ff93eb5f9958ff0e4dfd7332dc75a071bb717dde2217a26602a644";
+    name = "libcmis-0.6.3.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libcmis-0.6.3.tar.xz";
+    sha256 = "5adb3781f374adf491103b2cb2dc290085150c9b7d097baf56d8ac35df84e792";
     md5 = "";
-    md5name = "1b5c2d7258ff93eb5f9958ff0e4dfd7332dc75a071bb717dde2217a26602a644-libcmis-0.6.2.tar.xz";
+    md5name = "5adb3781f374adf491103b2cb2dc290085150c9b7d097baf56d8ac35df84e792-libcmis-0.6.3.tar.xz";
   }
   {
     name = "CoinMP-1.8.4.tgz";
@@ -105,18 +105,18 @@
     md5name = "89c5c6665337f56fd2db36bc3805a5619709d51fb136e51937072f63fcc717a7-cppunit-1.15.1.tar.gz";
   }
   {
-    name = "curl-8.14.1.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/curl-8.14.1.tar.xz";
-    sha256 = "f4619a1e2474c4bbfedc88a7c2191209c8334b48fa1f4e53fd584cc12e9120dd";
+    name = "curl-8.23.0.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/curl-8.23.0.tar.xz";
+    sha256 = "8dadd7d2536a314f982ad05a651b713f426bf7d02cc2c76cffb9796f2218e6c5";
     md5 = "";
-    md5name = "f4619a1e2474c4bbfedc88a7c2191209c8334b48fa1f4e53fd584cc12e9120dd-curl-8.14.1.tar.xz";
+    md5name = "8dadd7d2536a314f982ad05a651b713f426bf7d02cc2c76cffb9796f2218e6c5-curl-8.23.0.tar.xz";
   }
   {
-    name = "libe-book-0.1.3.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libe-book-0.1.3.tar.xz";
-    sha256 = "7e8d8ff34f27831aca3bc6f9cc532c2f90d2057c778963b884ff3d1e34dfe1f9";
+    name = "libe-book-0.1.4.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libe-book-0.1.4.tar.xz";
+    sha256 = "104b7e791b6632745898e9b6a0037b7540235771a4d8c3bde2c764466ad912f1";
     md5 = "";
-    md5name = "7e8d8ff34f27831aca3bc6f9cc532c2f90d2057c778963b884ff3d1e34dfe1f9-libe-book-0.1.3.tar.xz";
+    md5name = "104b7e791b6632745898e9b6a0037b7540235771a4d8c3bde2c764466ad912f1-libe-book-0.1.4.tar.xz";
   }
   {
     name = "libepoxy-1.5.10.tar.gz";
@@ -147,11 +147,11 @@
     md5name = "032b71cb597edd92a0b270b916188281bc35be55296b263f6817b29adbcb1709-libetonyek-0.1.13.tar.xz";
   }
   {
-    name = "expat-2.7.4.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/expat-2.7.4.tar.xz";
-    sha256 = "9e9cabb457c1e09de91db2706d8365645792638eb3be1f94dbb2149301086ac0";
+    name = "expat-2.9.0.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/expat-2.9.0.tar.xz";
+    sha256 = "1e6371862cc31999b368c3b89b49994f0677e1bab5f1b2b85ae3741f5d803051";
     md5 = "";
-    md5name = "9e9cabb457c1e09de91db2706d8365645792638eb3be1f94dbb2149301086ac0-expat-2.7.4.tar.xz";
+    md5name = "1e6371862cc31999b368c3b89b49994f0677e1bab5f1b2b85ae3741f5d803051-expat-2.9.0.tar.xz";
   }
   {
     name = "Firebird-3.0.7.33374-0.tar.bz2";
@@ -161,11 +161,11 @@
     md5name = "acb85cedafa10ce106b1823fb236b1b3e5d942a5741e8f8435cc8ccfec0afe76-Firebird-3.0.7.33374-0.tar.bz2";
   }
   {
-    name = "fontconfig-2.17.1.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/fontconfig-2.17.1.tar.xz";
-    sha256 = "9f5cae93f4fffc1fbc05ae99cdfc708cd60dfd6612ffc0512827025c026fa541";
+    name = "fontconfig-2.18.0.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/fontconfig-2.18.0.tar.xz";
+    sha256 = "e7064a4725431ddba06ff8b971ec5a4b422e23b0169ce215747beedcb30e9073";
     md5 = "";
-    md5name = "9f5cae93f4fffc1fbc05ae99cdfc708cd60dfd6612ffc0512827025c026fa541-fontconfig-2.17.1.tar.xz";
+    md5name = "e7064a4725431ddba06ff8b971ec5a4b422e23b0169ce215747beedcb30e9073-fontconfig-2.18.0.tar.xz";
   }
   {
     name = "crosextrafonts-20130214.tar.gz";
@@ -406,18 +406,18 @@
     md5name = "4302809cf4b95b481bec53de87484d919b391c90a518d065f6c775fd435a5393-Lunasima-2.009.zip";
   }
   {
-    name = "libfreehand-0.1.2.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libfreehand-0.1.2.tar.xz";
-    sha256 = "0e422d1564a6dbf22a9af598535425271e583514c0f7ba7d9091676420de34ac";
+    name = "libfreehand-0.1.4.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libfreehand-0.1.4.tar.xz";
+    sha256 = "350b10d24a76d7e8c8ae98b74c2d432a2c8ddec08935d09856d20b695a35e600";
     md5 = "";
-    md5name = "0e422d1564a6dbf22a9af598535425271e583514c0f7ba7d9091676420de34ac-libfreehand-0.1.2.tar.xz";
+    md5name = "350b10d24a76d7e8c8ae98b74c2d432a2c8ddec08935d09856d20b695a35e600-libfreehand-0.1.4.tar.xz";
   }
   {
-    name = "freetype-2.14.1.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/freetype-2.14.1.tar.xz";
-    sha256 = "32427e8c471ac095853212a37aef816c60b42052d4d9e48230bab3bdf2936ccc";
+    name = "freetype-2.15.0.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/freetype-2.15.0.tar.xz";
+    sha256 = "93cd47eb719c325107f2d3cf087d06299e944c3b48a40b55537302304dea1dd5";
     md5 = "";
-    md5name = "32427e8c471ac095853212a37aef816c60b42052d4d9e48230bab3bdf2936ccc-freetype-2.14.1.tar.xz";
+    md5name = "93cd47eb719c325107f2d3cf087d06299e944c3b48a40b55537302304dea1dd5-freetype-2.15.0.tar.xz";
   }
   {
     name = "frozen-1.2.0.tar.gz";
@@ -441,11 +441,11 @@
     md5name = "bfc17f5bd1b178c8649fdd918956d277080f33df006a2dc40acdecdce68c50dd-gpgme-1.24.3.tar.bz2";
   }
   {
-    name = "graphite2-minimal-1.3.14.tgz";
-    url = "https://dev-www.libreoffice.org/src/graphite2-minimal-1.3.14.tgz";
-    sha256 = "b8e892d8627c41888ff121e921455b9e2d26836978f2359173d19825da62b8fc";
+    name = "graphite2-minimal-1.3.15.tgz";
+    url = "https://dev-www.libreoffice.org/src/graphite2-minimal-1.3.15.tgz";
+    sha256 = "10cfc69a6f859ce875b9708d170b8222eba76cdb89b6dbb4ee1e375bc7242409";
     md5 = "";
-    md5name = "b8e892d8627c41888ff121e921455b9e2d26836978f2359173d19825da62b8fc-graphite2-minimal-1.3.14.tgz";
+    md5name = "10cfc69a6f859ce875b9708d170b8222eba76cdb89b6dbb4ee1e375bc7242409-graphite2-minimal-1.3.15.tgz";
   }
   {
     name = "harfbuzz-12.3.2.tar.xz";
@@ -462,18 +462,18 @@
     md5name = "17410483b5b5f267aa18b7e00b65e6e0-hsqldb_1_8_0.zip";
   }
   {
-    name = "hunspell-1.7.2.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/hunspell-1.7.2.tar.gz";
-    sha256 = "11ddfa39afe28c28539fe65fc4f1592d410c1e9b6dd7d8a91ca25d85e9ec65b8";
+    name = "hunspell-1.7.5.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/hunspell-1.7.5.tar.gz";
+    sha256 = "2e559f0c2a592ba48e421477f58e9bf7e01062277a4a7821afb52fc9401010ae";
     md5 = "";
-    md5name = "11ddfa39afe28c28539fe65fc4f1592d410c1e9b6dd7d8a91ca25d85e9ec65b8-hunspell-1.7.2.tar.gz";
+    md5name = "2e559f0c2a592ba48e421477f58e9bf7e01062277a4a7821afb52fc9401010ae-hunspell-1.7.5.tar.gz";
   }
   {
-    name = "hyphen-2.8.8.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/5ade6ae2a99bc1e9e57031ca88d36dad-hyphen-2.8.8.tar.gz";
-    sha256 = "304636d4eccd81a14b6914d07b84c79ebb815288c76fe027b9ebff6ff24d5705";
-    md5 = "5ade6ae2a99bc1e9e57031ca88d36dad";
-    md5name = "5ade6ae2a99bc1e9e57031ca88d36dad-hyphen-2.8.8.tar.gz";
+    name = "hyphen-2.8.9.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/442b985e604f8143a5a0e7bacd6b2e40-hyphen-2.8.9.tar.gz";
+    sha256 = "783743daf477de8c4d16e3c74b4d2827377017718d8e17e2d9440210246f6abe";
+    md5 = "442b985e604f8143a5a0e7bacd6b2e40";
+    md5name = "442b985e604f8143a5a0e7bacd6b2e40-hyphen-2.8.9.tar.gz";
   }
   {
     name = "IAccessible2-1.3+git20231013.3d8c7f0.tar.gz";
@@ -483,18 +483,18 @@
     md5name = "0e279003f5199f80031c6dcd08f79d6f65a0505139160e7df0d09b226bff4023-IAccessible2-1.3+git20231013.3d8c7f0.tar.gz";
   }
   {
-    name = "icu4c-78.2-sources.tgz";
-    url = "https://dev-www.libreoffice.org/src/icu4c-78.2-sources.tgz";
-    sha256 = "3e99687b5c435d4b209630e2d2ebb79906c984685e78635078b672e03c89df35";
+    name = "icu4c-78.3-sources.tgz";
+    url = "https://dev-www.libreoffice.org/src/icu4c-78.3-sources.tgz";
+    sha256 = "3a2e7a47604ba702f345878308e6fefeca612ee895cf4a5f222e7955fabfe0c0";
     md5 = "";
-    md5name = "3e99687b5c435d4b209630e2d2ebb79906c984685e78635078b672e03c89df35-icu4c-78.2-sources.tgz";
+    md5name = "3a2e7a47604ba702f345878308e6fefeca612ee895cf4a5f222e7955fabfe0c0-icu4c-78.3-sources.tgz";
   }
   {
-    name = "icu4c-78.2-data.zip";
-    url = "https://dev-www.libreoffice.org/src/icu4c-78.2-data.zip";
-    sha256 = "582968cf174c9498b2046b4f4e7f786def5f18222bd8d98432d7a29399c38c70";
+    name = "icu4c-78.3-data.zip";
+    url = "https://dev-www.libreoffice.org/src/icu4c-78.3-data.zip";
+    sha256 = "9d8b3899096aeb83e4e21ef8a40fec9e03b28db18c48452efac882ce25a91e27";
     md5 = "";
-    md5name = "582968cf174c9498b2046b4f4e7f786def5f18222bd8d98432d7a29399c38c70-icu4c-78.2-data.zip";
+    md5name = "9d8b3899096aeb83e4e21ef8a40fec9e03b28db18c48452efac882ce25a91e27-icu4c-78.3-data.zip";
   }
   {
     name = "Java-WebSocket-1.6.0.tar.gz";
@@ -581,25 +581,25 @@
     md5name = "39bb3fcea1514f1369fcfc87542390fd-sacjava-1.3.zip";
   }
   {
-    name = "libjpeg-turbo-3.1.3.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/libjpeg-turbo-3.1.3.tar.gz";
-    sha256 = "3a13a5ba767dc8264bc40b185e41368a80d5d5f945944d1dbaa4b2fb0099f4e5";
+    name = "libjpeg-turbo-3.1.4.1.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/libjpeg-turbo-3.1.4.1.tar.gz";
+    sha256 = "ecae8008e2cc9ade2f2c1bb9d5e6d4fb73e7c433866a056bd82980741571a022";
     md5 = "";
-    md5name = "3a13a5ba767dc8264bc40b185e41368a80d5d5f945944d1dbaa4b2fb0099f4e5-libjpeg-turbo-3.1.3.tar.gz";
+    md5name = "ecae8008e2cc9ade2f2c1bb9d5e6d4fb73e7c433866a056bd82980741571a022-libjpeg-turbo-3.1.4.1.tar.gz";
   }
   {
-    name = "language-subtag-registry-2025-08-25.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/language-subtag-registry-2025-08-25.tar.bz2";
-    sha256 = "9b008d21f97bbf37c5aefd07805ff5500524bccbe8c39d623e184b1ed425ff39";
+    name = "language-subtag-registry-2026-9-17.tar.bz2";
+    url = "https://dev-www.libreoffice.org/src/language-subtag-registry-2026-9-17.tar.bz2";
+    sha256 = "10223cc8c219427c86a4c66ce98282a00c7f4d9b0609355146282344783007f2";
     md5 = "";
-    md5name = "9b008d21f97bbf37c5aefd07805ff5500524bccbe8c39d623e184b1ed425ff39-language-subtag-registry-2025-08-25.tar.bz2";
+    md5name = "10223cc8c219427c86a4c66ce98282a00c7f4d9b0609355146282344783007f2-language-subtag-registry-2026-9-17.tar.bz2";
   }
   {
-    name = "lcms2-2.18.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/lcms2-2.18.tar.gz";
-    sha256 = "ee67be3566f459362c1ee094fde2c159d33fa0390aa4ed5f5af676f9e5004347";
+    name = "lcms2-2.19.1.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/lcms2-2.19.1.tar.gz";
+    sha256 = "bfc54f7bab59fbc921012014a8032e4cba4abd46db47d46b76416a8c0b2815c8";
     md5 = "";
-    md5name = "ee67be3566f459362c1ee094fde2c159d33fa0390aa4ed5f5af676f9e5004347-lcms2-2.18.tar.gz";
+    md5name = "bfc54f7bab59fbc921012014a8032e4cba4abd46db47d46b76416a8c0b2815c8-lcms2-2.19.1.tar.gz";
   }
   {
     name = "libassuan-3.0.2.tar.bz2";
@@ -623,11 +623,11 @@
     md5name = "cf5091fa8e7dcdbe667335eb90a2cfdd0a3fe8f8c7c8d1ece44d9d055736a06a-libeot-0.01.tar.bz2";
   }
   {
-    name = "libexttextcat-3.4.7.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libexttextcat-3.4.7.tar.xz";
-    sha256 = "df0a59d413a5b202573d8d4f5159e33a8538da4f8e8e60979facc64d6290cebd";
+    name = "libexttextcat-3.4.8.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libexttextcat-3.4.8.tar.xz";
+    sha256 = "93eb89fd4fc8f565806354e100e778b3ac9a24e5fc04c24e6a83fb1e9b6c9d59";
     md5 = "";
-    md5name = "df0a59d413a5b202573d8d4f5159e33a8538da4f8e8e60979facc64d6290cebd-libexttextcat-3.4.7.tar.xz";
+    md5name = "93eb89fd4fc8f565806354e100e778b3ac9a24e5fc04c24e6a83fb1e9b6c9d59-libexttextcat-3.4.8.tar.xz";
   }
   {
     name = "libffi-3.5.2.tar.gz";
@@ -637,11 +637,11 @@
     md5name = "f3a3082a23b37c293a4fcd1053147b371f2ff91fa7ea1b2a52e335676bac82dc-libffi-3.5.2.tar.gz";
   }
   {
-    name = "libgpg-error-1.59.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/libgpg-error-1.59.tar.bz2";
-    sha256 = "a19bc5087fd97026d93cb4b45d51638d1a25202a5e1fbc3905799f424cfa6134";
+    name = "libgpg-error-1.61.tar.bz2";
+    url = "https://dev-www.libreoffice.org/src/libgpg-error-1.61.tar.bz2";
+    sha256 = "7a85413f2bc354f4f8aa832b718af122e48965e9e0eb9012ee659c13c6385c93";
     md5 = "";
-    md5name = "a19bc5087fd97026d93cb4b45d51638d1a25202a5e1fbc3905799f424cfa6134-libgpg-error-1.59.tar.bz2";
+    md5name = "7a85413f2bc354f4f8aa832b718af122e48965e9e0eb9012ee659c13c6385c93-libgpg-error-1.61.tar.bz2";
   }
   {
     name = "liblangtag-0.6.8.tar.bz2";
@@ -672,18 +672,18 @@
     md5name = "e4ab7009bf0629fd11982d4c2aa83964cf244cffba7347ecd39019a9e38c4564-libwebp-1.6.0.tar.gz";
   }
   {
-    name = "xmlsec1-1.3.9.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/xmlsec1-1.3.9.tar.gz";
-    sha256 = "a631c8cd7a6b86e6adb9f5b935d45a9cf9768b3cb090d461e8eb9d043cf9b62f";
+    name = "xmlsec1-1.3.12.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/xmlsec1-1.3.12.tar.gz";
+    sha256 = "24045199af12d93fe5fdbbbf7e386e823e4842071e9432e2b90ac108b889a923";
     md5 = "";
-    md5name = "a631c8cd7a6b86e6adb9f5b935d45a9cf9768b3cb090d461e8eb9d043cf9b62f-xmlsec1-1.3.9.tar.gz";
+    md5name = "24045199af12d93fe5fdbbbf7e386e823e4842071e9432e2b90ac108b889a923-xmlsec1-1.3.12.tar.gz";
   }
   {
-    name = "libxml2-2.14.6.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libxml2-2.14.6.tar.xz";
-    sha256 = "7ce458a0affeb83f0b55f1f4f9e0e55735dbfc1a9de124ee86fb4a66b597203a";
+    name = "libxml2-2.15.4.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libxml2-2.15.4.tar.xz";
+    sha256 = "98087fd181d9070724f3fbc65c7377db03038eb92bd882374daff44940138821";
     md5 = "";
-    md5name = "7ce458a0affeb83f0b55f1f4f9e0e55735dbfc1a9de124ee86fb4a66b597203a-libxml2-2.14.6.tar.xz";
+    md5name = "98087fd181d9070724f3fbc65c7377db03038eb92bd882374daff44940138821-libxml2-2.15.4.tar.xz";
   }
   {
     name = "libxslt-1.1.45.tar.xz";
@@ -700,25 +700,25 @@
     md5name = "26b3e95ddf3d9c077c480ea45874b3b8-lp_solve_5.5.tar.gz";
   }
   {
-    name = "lxml-6.0.2.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/lxml-6.0.2.tar.gz";
-    sha256 = "cd79f3367bd74b317dda655dc8fcfa304d9eb6e4fb06b7168c5cf27f96e0cd62";
+    name = "lxml-6.1.3.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/lxml-6.1.3.tar.gz";
+    sha256 = "45222d94ddd511536f3b2f7d9deae3b2339b4ce0f075f1ca25703b07cad9dd21";
     md5 = "";
-    md5name = "cd79f3367bd74b317dda655dc8fcfa304d9eb6e4fb06b7168c5cf27f96e0cd62-lxml-6.0.2.tar.gz";
+    md5name = "45222d94ddd511536f3b2f7d9deae3b2339b4ce0f075f1ca25703b07cad9dd21-lxml-6.1.3.tar.gz";
   }
   {
-    name = "xz-5.8.2.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/xz-5.8.2.tar.gz";
-    sha256 = "ce09c50a5962786b83e5da389c90dd2c15ecd0980a258dd01f70f9e7ce58a8f1";
+    name = "xz-5.8.4.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/xz-5.8.4.tar.gz";
+    sha256 = "0014c7886930454fe8bd4228665b51af55eeae560ea135c9c4cd33f55b2591d9";
     md5 = "";
-    md5name = "ce09c50a5962786b83e5da389c90dd2c15ecd0980a258dd01f70f9e7ce58a8f1-xz-5.8.2.tar.gz";
+    md5name = "0014c7886930454fe8bd4228665b51af55eeae560ea135c9c4cd33f55b2591d9-xz-5.8.4.tar.gz";
   }
   {
-    name = "mariadb-connector-c-3.3.18-src.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/mariadb-connector-c-3.3.18-src.tar.gz";
-    sha256 = "292c0f2e6ce5cb6f1217f3a53c72f792e55fb20393e00924b11943e2f9f6e9d5";
+    name = "mariadb-connector-c-3.3.21-src.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/mariadb-connector-c-3.3.21-src.tar.gz";
+    sha256 = "720245934c8f2582a1b2d85bfafad6d42f1a07d4d5de8062f5dc2841a8843a39";
     md5 = "";
-    md5name = "292c0f2e6ce5cb6f1217f3a53c72f792e55fb20393e00924b11943e2f9f6e9d5-mariadb-connector-c-3.3.18-src.tar.gz";
+    md5name = "720245934c8f2582a1b2d85bfafad6d42f1a07d4d5de8062f5dc2841a8843a39-mariadb-connector-c-3.3.21-src.tar.gz";
   }
   {
     name = "mdds-3.1.0.tar.xz";
@@ -742,32 +742,32 @@
     md5name = "f118aa910fc0a137cc2dd0122232dbf82153d9a12fb5b0f5bb64896f6a157abf-meson-1.8.3.tar.gz";
   }
   {
-    name = "libmspub-0.1.4.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libmspub-0.1.4.tar.xz";
-    sha256 = "ef36c1a1aabb2ba3b0bedaaafe717bf4480be2ba8de6f3894be5fd3702b013ba";
+    name = "libmspub-0.1.5.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libmspub-0.1.5.tar.xz";
+    sha256 = "3671095f5a10bee8a755052a30576952c5b16d8b0f2ba9f2fb998338c18cb119";
     md5 = "";
-    md5name = "ef36c1a1aabb2ba3b0bedaaafe717bf4480be2ba8de6f3894be5fd3702b013ba-libmspub-0.1.4.tar.xz";
+    md5name = "3671095f5a10bee8a755052a30576952c5b16d8b0f2ba9f2fb998338c18cb119-libmspub-0.1.5.tar.xz";
   }
   {
-    name = "libmwaw-0.3.22.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libmwaw-0.3.22.tar.xz";
-    sha256 = "a1a39ffcea3ff2a7a7aae0c23877ddf4918b554bf82b0de5d7ce8e7f61ea8e32";
+    name = "libmwaw-0.3.23.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libmwaw-0.3.23.tar.xz";
+    sha256 = "ac3590f691a2904eb8c7dc8b757b8a29f125f592449e421459ae8fa928b399eb";
     md5 = "";
-    md5name = "a1a39ffcea3ff2a7a7aae0c23877ddf4918b554bf82b0de5d7ce8e7f61ea8e32-libmwaw-0.3.22.tar.xz";
+    md5name = "ac3590f691a2904eb8c7dc8b757b8a29f125f592449e421459ae8fa928b399eb-libmwaw-0.3.23.tar.xz";
   }
   {
-    name = "mythes-1.2.5.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/mythes-1.2.5.tar.xz";
-    sha256 = "19279f70707bbe5ffa619f2dc319f888cec0c4a8d339dc0a21330517bd6f521d";
+    name = "mythes-1.2.6.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/mythes-1.2.6.tar.xz";
+    sha256 = "97bd2ba5738aebdba1bc31f30f1be42f1404386c94105ad5990d839a1311c8a5";
     md5 = "";
-    md5name = "19279f70707bbe5ffa619f2dc319f888cec0c4a8d339dc0a21330517bd6f521d-mythes-1.2.5.tar.xz";
+    md5name = "97bd2ba5738aebdba1bc31f30f1be42f1404386c94105ad5990d839a1311c8a5-mythes-1.2.6.tar.xz";
   }
   {
-    name = "nss-3.119.1-with-nspr-4.38.2.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/nss-3.119.1-with-nspr-4.38.2.tar.gz";
-    sha256 = "1e86aacdce66c3bdd38bb011e617a3c93013ed6f802102365a589d6f686efe4b";
+    name = "nss-3.132-with-nspr-4.39.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/nss-3.132-with-nspr-4.39.tar.gz";
+    sha256 = "c220ea83378e55f2e4d7f7d83477756d622f79b5b91d1ff4157d5e3f494d2b49";
     md5 = "";
-    md5name = "1e86aacdce66c3bdd38bb011e617a3c93013ed6f802102365a589d6f686efe4b-nss-3.119.1-with-nspr-4.38.2.tar.gz";
+    md5name = "c220ea83378e55f2e4d7f7d83477756d622f79b5b91d1ff4157d5e3f494d2b49-nss-3.132-with-nspr-4.39.tar.gz";
   }
   {
     name = "libodfgen-0.1.8.tar.xz";
@@ -798,18 +798,18 @@
     md5name = "37206cf981e8409d048b59ac5839621ea107ff49af72beb9d7769a2f41da8d90-onlineupdate-c003be8b9727672e7d30972983b375f4c200233f-2.tar.xz";
   }
   {
-    name = "openldap-2.6.12.tgz";
-    url = "https://dev-www.libreoffice.org/src/openldap-2.6.12.tgz";
-    sha256 = "1716ad779e85d743694c3e3b05277fb71b6a5eadca43c7a958aa62683b22208e";
+    name = "openldap-2.6.16.tgz";
+    url = "https://dev-www.libreoffice.org/src/openldap-2.6.16.tgz";
+    sha256 = "8d8452bc3f56aa7a392c62dd377733f83d1314eed6c52fe44028439a3bb4df18";
     md5 = "";
-    md5name = "1716ad779e85d743694c3e3b05277fb71b6a5eadca43c7a958aa62683b22208e-openldap-2.6.12.tgz";
+    md5name = "8d8452bc3f56aa7a392c62dd377733f83d1314eed6c52fe44028439a3bb4df18-openldap-2.6.16.tgz";
   }
   {
-    name = "openssl-3.5.5.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/openssl-3.5.5.tar.gz";
-    sha256 = "b28c91532a8b65a1f983b4c28b7488174e4a01008e29ce8e69bd789f28bc2a89";
+    name = "openssl-3.5.9.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/openssl-3.5.9.tar.gz";
+    sha256 = "603f5602e2eef00d77fbd429d34dcd5822bb301757a1bc9cdb24c670f1eb859a";
     md5 = "";
-    md5name = "b28c91532a8b65a1f983b4c28b7488174e4a01008e29ce8e69bd789f28bc2a89-openssl-3.5.5.tar.gz";
+    md5name = "603f5602e2eef00d77fbd429d34dcd5822bb301757a1bc9cdb24c670f1eb859a-openssl-3.5.9.tar.gz";
   }
   {
     name = "liborcus-0.21.0.tar.xz";
@@ -854,25 +854,25 @@
     md5name = "a098c33924754ad43f981b740f6d576c70f9ed1006e12221b1845431ebce1239-pixman-0.46.4.tar.xz";
   }
   {
-    name = "libpng-1.6.55.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libpng-1.6.55.tar.xz";
-    sha256 = "d925722864837ad5ae2a82070d4b2e0603dc72af44bd457c3962298258b8e82d";
+    name = "libpng-1.6.59.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libpng-1.6.59.tar.xz";
+    sha256 = "d80dd2a38a37f803cb9b6ac7b14bd6e74ddc3b654780a8380bdf93523fdb4389";
     md5 = "";
-    md5name = "d925722864837ad5ae2a82070d4b2e0603dc72af44bd457c3962298258b8e82d-libpng-1.6.55.tar.xz";
+    md5name = "d80dd2a38a37f803cb9b6ac7b14bd6e74ddc3b654780a8380bdf93523fdb4389-libpng-1.6.59.tar.xz";
   }
   {
-    name = "tiff-4.7.1.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/tiff-4.7.1.tar.xz";
-    sha256 = "b92017489bdc1db3a4c97191aa4b75366673cb746de0dce5d7a749d5954681ba";
+    name = "tiff-4.7.2.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/tiff-4.7.2.tar.xz";
+    sha256 = "4996f0c4f93094719b1ca5c6279b20e588773ba8a247533e486416fb662ddb88";
     md5 = "";
-    md5name = "b92017489bdc1db3a4c97191aa4b75366673cb746de0dce5d7a749d5954681ba-tiff-4.7.1.tar.xz";
+    md5name = "4996f0c4f93094719b1ca5c6279b20e588773ba8a247533e486416fb662ddb88-tiff-4.7.2.tar.xz";
   }
   {
-    name = "poppler-26.01.0.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/poppler-26.01.0.tar.xz";
-    sha256 = "1cb944a4b88847f5fb6551683bc799db59f04990f5d8be07aba2acbf38601089";
+    name = "poppler-26.06.0.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/poppler-26.06.0.tar.xz";
+    sha256 = "4cb4e5a3dc8cb5eec751c8a23c8ba19f61f96dedc0cd07d2aee6b0c8e2cf6ba4";
     md5 = "";
-    md5name = "1cb944a4b88847f5fb6551683bc799db59f04990f5d8be07aba2acbf38601089-poppler-26.01.0.tar.xz";
+    md5name = "4cb4e5a3dc8cb5eec751c8a23c8ba19f61f96dedc0cd07d2aee6b0c8e2cf6ba4-poppler-26.06.0.tar.xz";
   }
   {
     name = "poppler-data-0.4.12.tar.gz";
@@ -882,18 +882,18 @@
     md5name = "c835b640a40ce357e1b83666aabd95edffa24ddddd49b8daff63adb851cdab74-poppler-data-0.4.12.tar.gz";
   }
   {
-    name = "postgresql-15.15.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/postgresql-15.15.tar.bz2";
-    sha256 = "5753aaeb8b09cbf61016f78aa69bf5cbdf01b43263f010cbf168c82896213aaa";
+    name = "postgresql-15.19.tar.bz2";
+    url = "https://dev-www.libreoffice.org/src/postgresql-15.19.tar.bz2";
+    sha256 = "e1a64a87a46b825b88c082e4518161a47aab53c45694964f8ba1df28f7859f89";
     md5 = "";
-    md5name = "5753aaeb8b09cbf61016f78aa69bf5cbdf01b43263f010cbf168c82896213aaa-postgresql-15.15.tar.bz2";
+    md5name = "e1a64a87a46b825b88c082e4518161a47aab53c45694964f8ba1df28f7859f89-postgresql-15.19.tar.bz2";
   }
   {
-    name = "Python-3.12.12.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/Python-3.12.12.tar.xz";
-    sha256 = "fb85a13414b028c49ba18bbd523c2d055a30b56b18b92ce454ea2c51edc656c4";
+    name = "Python-3.12.16.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/Python-3.12.16.tar.xz";
+    sha256 = "b5796915dc45ff745cfb4e990a7e7c93d6f546328a102ce31448d69ebc37575c";
     md5 = "";
-    md5name = "fb85a13414b028c49ba18bbd523c2d055a30b56b18b92ce454ea2c51edc656c4-Python-3.12.12.tar.xz";
+    md5name = "b5796915dc45ff745cfb4e990a7e7c93d6f546328a102ce31448d69ebc37575c-Python-3.12.16.tar.xz";
   }
   {
     name = "python.3.12.8.nupkg";
@@ -903,11 +903,11 @@
     md5name = "406856be971d957e0bee7a5cefe20a5ec78d70a495e9e33cd0e53d31faec049d-python.3.12.8.nupkg";
   }
   {
-    name = "libqxp-0.0.2.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libqxp-0.0.2.tar.xz";
-    sha256 = "e137b6b110120a52c98edd02ebdc4095ee08d0d5295a94316a981750095a945c";
+    name = "libqxp-0.0.3.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libqxp-0.0.3.tar.xz";
+    sha256 = "4687a9cc96c32d7406e5072c4da150fca696c563e5cde62b024f82fa53d32332";
     md5 = "";
-    md5name = "e137b6b110120a52c98edd02ebdc4095ee08d0d5295a94316a981750095a945c-libqxp-0.0.2.tar.xz";
+    md5name = "4687a9cc96c32d7406e5072c4da150fca696c563e5cde62b024f82fa53d32332-libqxp-0.0.3.tar.xz";
   }
   {
     name = "raptor2-2.0.16.tar.gz";
@@ -931,18 +931,18 @@
     md5name = "e5be03eda13ef68aabab6e42aa67715e-redland-1.0.17.tar.gz";
   }
   {
-    name = "librevenge-0.0.5.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/librevenge-0.0.5.tar.bz2";
-    sha256 = "5892ca6796f7a2a93d580832e907e849b19d980b40d326a283b18877ab6de0c5";
+    name = "librevenge-0.0.6.tar.bz2";
+    url = "https://dev-www.libreoffice.org/src/librevenge-0.0.6.tar.bz2";
+    sha256 = "52a65e904d255dbdd97a8b7bb28d6574e14f999eb01416aff004502406d0904d";
     md5 = "";
-    md5name = "5892ca6796f7a2a93d580832e907e849b19d980b40d326a283b18877ab6de0c5-librevenge-0.0.5.tar.bz2";
+    md5name = "52a65e904d255dbdd97a8b7bb28d6574e14f999eb01416aff004502406d0904d-librevenge-0.0.6.tar.bz2";
   }
   {
-    name = "md4c-release-0.5.2.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/md4c-release-0.5.2.tar.gz";
-    sha256 = "55d0111d48fb11883aaee91465e642b8b640775a4d6993c2d0e7a8092758ef21";
+    name = "md4c-release-0.5.3.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/md4c-release-0.5.3.tar.gz";
+    sha256 = "353c346f376b87c954a13f3415ede2d51264cc61dc5abcd38ff1d2aa0d059b9e";
     md5 = "";
-    md5name = "55d0111d48fb11883aaee91465e642b8b640775a4d6993c2d0e7a8092758ef21-md4c-release-0.5.2.tar.gz";
+    md5name = "353c346f376b87c954a13f3415ede2d51264cc61dc5abcd38ff1d2aa0d059b9e-md4c-release-0.5.3.tar.gz";
   }
   {
     name = "rhino-1.7.15.1.zip";
@@ -959,18 +959,18 @@
     md5name = "45ae58e84fa2d1e261bfc980e1c5b7bbfaf83887e3813795bd343d3786f4d0bc-skia-m142-f4ed99d2443962782cf5f8b4dd27179f131e7cbe.tar.xz";
   }
   {
-    name = "sqlite-amalgamation-3510200.zip";
-    url = "https://dev-www.libreoffice.org/src/sqlite-amalgamation-3510200.zip";
-    sha256 = "6e2a845a493026bdbad0618b2b5a0cf48584faab47384480ed9f592d912f23ec";
+    name = "sqlite-amalgamation-3540100.zip";
+    url = "https://dev-www.libreoffice.org/src/sqlite-amalgamation-3540100.zip";
+    sha256 = "0a9c8e34352dad46006aa82836d5383bff9dc6bc9ce5a60553c05aa30e6ad1f9";
     md5 = "";
-    md5name = "6e2a845a493026bdbad0618b2b5a0cf48584faab47384480ed9f592d912f23ec-sqlite-amalgamation-3510200.zip";
+    md5name = "0a9c8e34352dad46006aa82836d5383bff9dc6bc9ce5a60553c05aa30e6ad1f9-sqlite-amalgamation-3540100.zip";
   }
   {
-    name = "libstaroffice-0.0.7.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libstaroffice-0.0.7.tar.xz";
-    sha256 = "f94fb0ad8216f97127bedef163a45886b43c62deac5e5b0f5e628e234220c8db";
+    name = "libstaroffice-0.0.8.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libstaroffice-0.0.8.tar.xz";
+    sha256 = "bbca92882e96c55bd1527670866d6bc7529ccb12786da55a2398b60a063378da";
     md5 = "";
-    md5name = "f94fb0ad8216f97127bedef163a45886b43c62deac5e5b0f5e628e234220c8db-libstaroffice-0.0.7.tar.xz";
+    md5name = "bbca92882e96c55bd1527670866d6bc7529ccb12786da55a2398b60a063378da-libstaroffice-0.0.8.tar.xz";
   }
   {
     name = "twaindsm_2.4.1.orig.tar.gz";
@@ -980,11 +980,11 @@
     md5name = "82c818be771f242388457aa8c807e4b52aa84dc22b21c6c56184a6b4cbb085e6-twaindsm_2.4.1.orig.tar.gz";
   }
   {
-    name = "libvisio-0.1.10.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libvisio-0.1.10.tar.xz";
-    sha256 = "9e9eff75112d4d92d92262ad7fc2599c21e26f8fc5ba54900efdc83c0501e472";
+    name = "libvisio-0.1.11.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libvisio-0.1.11.tar.xz";
+    sha256 = "2a6efd40b6d9dbcb70fba3be53112366882ba97b57151df3698dfa478c8d8dd3";
     md5 = "";
-    md5name = "9e9eff75112d4d92d92262ad7fc2599c21e26f8fc5ba54900efdc83c0501e472-libvisio-0.1.10.tar.xz";
+    md5name = "2a6efd40b6d9dbcb70fba3be53112366882ba97b57151df3698dfa478c8d8dd3-libvisio-0.1.11.tar.xz";
   }
   {
     name = "libwpd-0.10.3.tar.xz";
diff --git a/pkgs/applications/office/libreoffice/src-fresh/help.nix b/pkgs/applications/office/libreoffice/src-fresh/help.nix
index 3e1a1753d9d8..76c9cdd53435 100644
--- a/pkgs/applications/office/libreoffice/src-fresh/help.nix
+++ b/pkgs/applications/office/libreoffice/src-fresh/help.nix
@@ -1,5 +1,5 @@
 { fetchurl, ... }:
 fetchurl {
-  sha256 = "0s15v57xn936mwxrksfc2xy5pfr7jphfiw8ihhij3sxjq4qr49ys";
-  url = "https://download.documentfoundation.org/libreoffice/src/26.2.1/libreoffice-help-26.2.1.2.tar.xz";
+  sha256 = "12pz1a74hwnhvvg2abx5dykl74xb98kjijc6pb8kh4zdvqpdgykq";
+  url = "https://download.documentfoundation.org/libreoffice/src/26.2.7/libreoffice-help-26.2.7.3.tar.xz";
 }
diff --git a/pkgs/applications/office/libreoffice/src-fresh/main.nix b/pkgs/applications/office/libreoffice/src-fresh/main.nix
index 105150a9e20f..2171e7434caf 100644
--- a/pkgs/applications/office/libreoffice/src-fresh/main.nix
+++ b/pkgs/applications/office/libreoffice/src-fresh/main.nix
@@ -1,5 +1,5 @@
 { fetchurl, ... }:
 fetchurl {
-  sha256 = "0a7wx3slnnbvql59dihby5gb57xbdxm29qiw1dqkfapvfdgj5khq";
-  url = "https://download.documentfoundation.org/libreoffice/src/26.2.1/libreoffice-26.2.1.2.tar.xz";
+  sha256 = "1r64qyh34q50ihpccb6szmsacwsd43hkcj58pkfcjmcas42nvqb1";
+  url = "https://download.documentfoundation.org/libreoffice/src/26.2.7/libreoffice-26.2.7.3.tar.xz";
 }
diff --git a/pkgs/applications/office/libreoffice/src-fresh/translations.nix b/pkgs/applications/office/libreoffice/src-fresh/translations.nix
index 2a09b2415c3e..fdeb3e695951 100644
--- a/pkgs/applications/office/libreoffice/src-fresh/translations.nix
+++ b/pkgs/applications/office/libreoffice/src-fresh/translations.nix
@@ -1,5 +1,5 @@
 { fetchurl, ... }:
 fetchurl {
-  sha256 = "0hwim8sz9kf802svnv1py4fw4pv9n0ilk5k1r2801r843vlxsy2c";
-  url = "https://download.documentfoundation.org/libreoffice/src/26.2.1/libreoffice-translations-26.2.1.2.tar.xz";
+  sha256 = "1fdr1rg81ryp61yxs2z911i07lyiq0542w1m0sqpqvhpz0zv5qvw";
+  url = "https://download.documentfoundation.org/libreoffice/src/26.2.7/libreoffice-translations-26.2.7.3.tar.xz";
 }
diff --git a/pkgs/applications/office/libreoffice/src-fresh/version.nix b/pkgs/applications/office/libreoffice/src-fresh/version.nix
index c5f86e6b6112..a4c338bb65c3 100644
--- a/pkgs/applications/office/libreoffice/src-fresh/version.nix
+++ b/pkgs/applications/office/libreoffice/src-fresh/version.nix
@@ -1 +1 @@
-"26.2.1.2"
+"26.2.7.3"
