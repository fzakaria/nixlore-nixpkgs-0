From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postfix: build with lmdb support
Date: Thu, 26 Mar 2026 12:30:05 +0000
Message-ID: <503727.patch.dc43bb51b906@nixpkgs.nixlore.dev>
In-Reply-To: <503727@nixpkgs.nixlore.dev>
References: <503727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503727/commits/dc43bb51b9060b7b2d91d8c4da4e7e7a0627b4db
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postfix/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/postfix/package.nix b/pkgs/by-name/po/postfix/package.nix
index ef6bdb60057c..801c569f24ff 100644
--- a/pkgs/by-name/po/postfix/package.nix
+++ b/pkgs/by-name/po/postfix/package.nix
@@ -8,6 +8,7 @@
   openssl,
   cyrus_sasl,
   libnsl,
+  lmdb,
   coreutils,
   findutils,
   gnugrep,
@@ -39,6 +40,7 @@ let
       "-DUSE_CYRUS_SASL"
       "-I${cyrus_sasl'.dev}/include/sasl"
       "-DHAS_DB_BYPASS_MAKEDEFS_CHECK"
+      "-DHAS_LMDB"
       # Fix build with gcc15, no upstream fix for stable releases:
       # https://www.mail-archive.com/postfix-devel@postfix.org/msg01270.html
       "-std=gnu17"
@@ -58,11 +60,12 @@ let
   );
   auxlibs = lib.concatStringsSep " " (
     [
+      "-lcrypto"
       "-ldb"
+      "-llmdb"
       "-lnsl"
       "-lresolv"
       "-lsasl2"
-      "-lcrypto"
       "-lssl"
     ]
     ++ lib.optional withPgSQL "-lpq"
@@ -87,11 +90,12 @@ stdenv.mkDerivation (finalAttrs: {
     m4
   ];
   buildInputs = [
-    db
-    openssl
     cyrus_sasl'
+    db
     icu
     libnsl
+    lmdb
+    openssl
     pcre2
   ]
   ++ lib.optional withPgSQL libpq
