From: "wucke13" <wucke13+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sssd: fix broken host keytab renewal
Date: Mon, 27 Jul 2026 09:15:57 +0000
Message-ID: <546219.patch.9dd5cd6ca666@nixpkgs.nixlore.dev>
In-Reply-To: <546219@nixpkgs.nixlore.dev>
References: <546219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546219/commits/9dd5cd6ca6661a48f182cd1d9af73786466a43ec
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SSSD uses the `adcli` command to renew the host keytab, however, the
mechanism by which it discovers `adcli` changed over SSSD versions. This
commit fixes the discovery so that SSSD knows where to find the `adcli`
executable file.

Also, remove long-stale configure script args:

- Version 2.10.0 was the first release in which the `--with-semanage`
  `./configure` switch was removed; it is now fully covered by
  `--with-selinux` (0a254e4341d886c68394019fa610a67492f14fce).
- Version 2.6.0 was the first release in which the
  `-with-nscd` `./configure` switch was dropped
  (3e94b64daa7638fb53e3f527d4308d9d1875c517). Subsequently,
  version 2.11.0 was the first release in which the
  `--with-nscd-conf` `./configure` switch was then also dropped
  (5e16c957f212f7f71ed9e34a7f0dfab5f4350d6d).

Signed-off-by: wucke13 <wucke13+github@gmail.com>
---
 pkgs/by-name/ss/sssd/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ss/sssd/package.nix b/pkgs/by-name/ss/sssd/package.nix
index 5ce5da5efd02..4b7a551af802 100644
--- a/pkgs/by-name/ss/sssd/package.nix
+++ b/pkgs/by-name/ss/sssd/package.nix
@@ -5,7 +5,6 @@
   fetchpatch2,
   autoreconfHook,
   makeWrapper,
-  glibc,
   adcli,
   augeas,
   bashNonInteractive,
@@ -23,6 +22,7 @@
   python3,
   pam,
   popt,
+  realmd,
   talloc,
   tdb,
   tevent,
@@ -104,9 +104,6 @@ stdenv.mkDerivation (finalAttrs: {
   separateDebugInfo = true;
 
   env = {
-    NIX_CFLAGS_COMPILE = toString [
-      "-DRENEWAL_PROG_PATH=\"${adcli}/bin/adcli\""
-    ];
     KRB5_CONFIG = lib.getExe' (lib.getDev libkrb5) "krb5-config";
     NSUPDATE = lib.getExe' dnsutils "nsupdate";
     XMLLINT = lib.getExe' libxml2 "xmllint";
@@ -128,12 +125,12 @@ stdenv.mkDerivation (finalAttrs: {
       --with-syslog=journald
       --with-initscript=systemd
       --without-selinux
-      --without-semanage
       --with-xml-catalog-path=''${SGML_CATALOG_FILES%%:*}
       --with-ldb-lib-dir=$out/modules/ldb
-      --with-nscd=${glibc.bin}/sbin/nscd
       --with-sssd-user=root
       --with-ldb-modules-path="${placeholder "out"}/modules/ldb:${ldb}/modules/ldb"
+      --with-adcli-path=${lib.meta.getExe adcli}
+      --with-realm-path=${lib.meta.getExe realmd}
     )
   ''
   + lib.optionalString withSudo ''
