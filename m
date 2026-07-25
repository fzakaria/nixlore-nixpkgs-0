From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modsecurity_standalone: pcre -> pcre2
Date: Sat, 25 Jul 2026 10:06:47 +0000
Message-ID: <545558.patch.1993a70695b6@nixpkgs.nixlore.dev>
In-Reply-To: <545558@nixpkgs.nixlore.dev>
References: <545558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545558/commits/1993a70695b6013833506780a408b531e02ee31d
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/modsecurity_standalone/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/modsecurity_standalone/package.nix b/pkgs/by-name/mo/modsecurity_standalone/package.nix
index f880488b6268..58c5e5c69cfe 100644
--- a/pkgs/by-name/mo/modsecurity_standalone/package.nix
+++ b/pkgs/by-name/mo/modsecurity_standalone/package.nix
@@ -6,7 +6,7 @@
   autoreconfHook,
   curl,
   apacheHttpd,
-  pcre,
+  pcre2,
   apr,
   aprutil,
   libxml2,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     curl
     apacheHttpd
-    pcre
+    pcre2
     apr
     aprutil
     libxml2
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-static"
     "--with-curl=${curl.dev}"
     "--with-apxs=${apacheHttpd.dev}/bin/apxs"
-    "--with-pcre=${pcre.dev}"
+    "--with-pcre2=${lib.getDev pcre2}/bin/pcre2-config"
     "--with-apr=${apr.dev}"
     "--with-apu=${aprutil.dev}/bin/apu-1-config"
     "--with-libxml=${libxml2.dev}"
