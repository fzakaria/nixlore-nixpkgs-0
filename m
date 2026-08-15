From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gawkextlib: add versions
Date: Sat, 15 Aug 2026 23:45:41 +0000
Message-ID: <553154.patch.b1c1ed92b0a8@nixpkgs.nixlore.dev>
In-Reply-To: <553154@nixpkgs.nixlore.dev>
References: <553154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553154/commits/b1c1ed92b0a83e3592c1c26ff2bc7288495b0551
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gawk/gawkextlib.nix | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
index 654aac098afa..2846dc797f1f 100644
--- a/pkgs/tools/text/gawk/gawkextlib.nix
+++ b/pkgs/tools/text/gawk/gawkextlib.nix
@@ -35,14 +35,15 @@ let
       patches ? [ ],
       extraPostPatch ? "",
       env ? { },
+      version ? "0",
       broken ? null,
     }:
     let
       is_extension = gawkextlib != null;
     in
-    stdenv.mkDerivation rec {
+    stdenv.mkDerivation {
       pname = "gawkextlib-${name}";
-      version = "0-unstable-2024-01-21";
+      version = "${version}-unstable-2024-01-21";
 
       src = fetchgit {
         url = "git://git.code.sf.net/p/gawkextlib/code";
@@ -105,23 +106,28 @@ let
     abort = buildExtension {
       inherit gawkextlib;
       name = "abort";
+      version = "1.0.1";
     };
     aregex = buildExtension {
       inherit gawkextlib;
       name = "aregex";
+      version = "1.1.0";
       extraBuildInputs = [ tre ];
     };
     csv = buildExtension {
       inherit gawkextlib;
       name = "csv";
+      version = "1.0.0";
     };
     errno = buildExtension {
       inherit gawkextlib;
       name = "errno";
+      version = "1.1.1";
     };
     gd = buildExtension {
       inherit gawkextlib;
       name = "gd";
+      version = "1.0.3";
       extraBuildInputs = [ gd ];
       # GCC 14 makes this an error by default, remove when fixed upstream
       env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
@@ -129,6 +135,7 @@ let
     haru = buildExtension {
       inherit gawkextlib;
       name = "haru";
+      version = "1.0.2";
       extraBuildInputs = [ libharu ];
       patches = [
         # Renames references to two identifiers with typos that libharu fixed in 2.4.4
@@ -141,16 +148,19 @@ let
     json = buildExtension {
       inherit gawkextlib;
       name = "json";
+      version = "2.1.0";
       extraBuildInputs = [ rapidjson ];
     };
     lmdb = buildExtension {
       inherit gawkextlib;
       name = "lmdb";
+      version = "1.1.3";
       extraBuildInputs = [ lmdb ];
     };
     mbs = buildExtension {
       inherit gawkextlib;
       name = "mbs";
+      version = "1.0.0";
       extraBuildInputs = [ glibcLocales ];
       #! "spät": length: 5, mbs_length: 6, wcswidth: 4
       doCheck = !stdenv.hostPlatform.isDarwin;
@@ -158,6 +168,7 @@ let
     mpfr = buildExtension {
       inherit gawkextlib;
       name = "mpfr";
+      version = "1.1.0";
       extraBuildInputs = [
         gmp
         mpfr
@@ -166,28 +177,34 @@ let
     nl_langinfo = buildExtension {
       inherit gawkextlib;
       name = "nl_langinfo";
+      version = "1.1.0";
     };
     pgsql = buildExtension {
       inherit gawkextlib;
       name = "pgsql";
+      version = "1.1.2";
       extraBuildInputs = [ libpq ];
     };
     reclen = buildExtension {
       inherit gawkextlib;
       name = "reclen";
+      version = "1.0.1";
     };
     redis = buildExtension {
       inherit gawkextlib;
       name = "redis";
+      version = "1.7.4";
       extraBuildInputs = [ hiredis ];
     };
     select = buildExtension {
       inherit gawkextlib;
       name = "select";
+      version = "1.1.4";
     };
     xml = buildExtension {
       inherit gawkextlib;
       name = "xml";
+      version = "1.1.2";
       extraBuildInputs = [
         expat
         libiconv
