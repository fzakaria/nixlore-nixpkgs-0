From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmodsecurity: migrate to pcre2
Date: Sun, 23 Aug 2026 13:38:50 +0000
Message-ID: <555744.patch.11ebcd5c2653@nixpkgs.nixlore.dev>
In-Reply-To: <555744@nixpkgs.nixlore.dev>
References: <555744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555744/commits/11ebcd5c265330c8ea3b8313fe49e133e450428b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f71782a90cd00a9e77326863c47efe4f7146ba1f)
---
 pkgs/by-name/li/libmodsecurity/package.nix | 36 ++++++----------------
 1 file changed, 9 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/li/libmodsecurity/package.nix b/pkgs/by-name/li/libmodsecurity/package.nix
index 0725a6a29569..5224f7f6e81b 100644
--- a/pkgs/by-name/li/libmodsecurity/package.nix
+++ b/pkgs/by-name/li/libmodsecurity/package.nix
@@ -12,7 +12,6 @@
   libxml2,
   lmdb,
   lua,
-  pcre,
   pcre2,
   ssdeep,
   yajl,
@@ -37,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     flex
     pkg-config
   ];
+
   buildInputs = [
     curl
     geoip
@@ -44,7 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
     lmdb
     lua
-    pcre
     pcre2
     ssdeep
     yajl
@@ -58,34 +57,15 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--enable-parser-generation"
     "--disable-doxygen-doc"
-    "--with-curl=${curl.dev}"
-    "--with-libxml=${libxml2.dev}"
-    "--with-lmdb=${lmdb.out}"
-    "--with-maxmind=${libmaxminddb}"
-    "--with-pcre=${pcre.dev}"
-    "--with-pcre2=${pcre2.out}"
+    "--disable-examples"
+    "--with-lmdb=${lmdb}"
     "--with-ssdeep=${ssdeep}"
   ];
 
   postPatch = ''
-    substituteInPlace build/lmdb.m4 \
-      --replace "\''${path}/include/lmdb.h" "${lmdb.dev}/include/lmdb.h" \
-      --replace "lmdb_inc_path=\"\''${path}/include\"" "lmdb_inc_path=\"${lmdb.dev}/include\""
-    substituteInPlace build/pcre2.m4 \
-      --replace "/usr/local/pcre2" "${pcre2.out}/lib" \
-      --replace "\''${path}/include/pcre2.h" "${pcre2.dev}/include/pcre2.h" \
-      --replace "pcre2_inc_path=\"\''${path}/include\"" "pcre2_inc_path=\"${pcre2.dev}/include\""
-    substituteInPlace build/ssdeep.m4 \
-      --replace "/usr/local/libfuzzy" "${ssdeep}/lib" \
-      --replace "\''${path}/include/fuzzy.h" "${ssdeep}/include/fuzzy.h" \
-      --replace "ssdeep_inc_path=\"\''${path}/include\"" "ssdeep_inc_path=\"${ssdeep}/include\""
-    substituteInPlace modsecurity.conf-recommended \
-      --replace "SecUnicodeMapFile unicode.mapping 20127" "SecUnicodeMapFile $out/share/modsecurity/unicode.mapping 20127"
-
     # https://github.com/owasp-modsecurity/ModSecurity/blob/v3.0.15/build.sh#L6-L25
-    cd src
-    echo "noinst_HEADERS = \\" > headers.mk
-    ls -1 \
+    echo "noinst_HEADERS = \\" > ./src/headers.mk
+    ls -1 ./src/ \
         actions/*.h \
         actions/ctl/*.h \
         actions/data/*.h \
@@ -100,8 +80,10 @@ stdenv.mkDerivation (finalAttrs: {
         utils/*.h \
         variables/*.h \
         engine/*.h \
-        *.h | tr "\012" " " >> headers.mk
-    cd ../
+        *.h | tr "\012" " " >> ./src/headers.mk
+
+    substituteInPlace modsecurity.conf-recommended \
+      --replace-fail "SecUnicodeMapFile unicode.mapping 20127" "SecUnicodeMapFile $out/share/modsecurity/unicode.mapping 20127"
   '';
 
   postInstall = ''
