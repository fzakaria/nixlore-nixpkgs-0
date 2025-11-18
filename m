From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postfix: using `cyrus_sasl` with `enableMySQL`
Date: Tue, 18 Nov 2025 07:16:48 +0000
Message-ID: <462806.patch.2d685a8afee1@nixpkgs.nixlore.dev>
In-Reply-To: <462806@nixpkgs.nixlore.dev>
References: <462806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462806/commits/2d685a8afee1877b5e9ecdef8fca2fd08d199a65
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postfix/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/postfix/package.nix b/pkgs/by-name/po/postfix/package.nix
index b97a6e4a6357..21382ab0d31e 100644
--- a/pkgs/by-name/po/postfix/package.nix
+++ b/pkgs/by-name/po/postfix/package.nix
@@ -31,12 +31,13 @@
 }:
 
 let
+  cyrus_sasl' = cyrus_sasl.override { enableMySQL = true; };
   ccargs = lib.concatStringsSep " " (
     [
       "-DUSE_TLS"
       "-DUSE_SASL_AUTH"
       "-DUSE_CYRUS_SASL"
-      "-I${cyrus_sasl.dev}/include/sasl"
+      "-I${cyrus_sasl'.dev}/include/sasl"
       "-DHAS_DB_BYPASS_MAKEDEFS_CHECK"
       # Fix build with gcc15, no upstream fix for stable releases:
       # https://www.mail-archive.com/postfix-devel@postfix.org/msg01270.html
@@ -88,7 +89,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     db
     openssl
-    cyrus_sasl
+    cyrus_sasl'
     icu
     libnsl
     pcre2
