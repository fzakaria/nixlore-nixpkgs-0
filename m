From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sssd: remove no longer required extra include flag
Date: Mon, 20 Jul 2026 12:12:31 +0000
Message-ID: <543831.patch.e7393d209086@nixpkgs.nixlore.dev>
In-Reply-To: <543831@nixpkgs.nixlore.dev>
References: <543831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543831/commits/e7393d209086c90d3ff05309edec7bdd23b8d006
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sssd/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ss/sssd/package.nix b/pkgs/by-name/ss/sssd/package.nix
index 3400d2018fc8..8c01bc421267 100644
--- a/pkgs/by-name/ss/sssd/package.nix
+++ b/pkgs/by-name/ss/sssd/package.nix
@@ -96,10 +96,8 @@ stdenv.mkDerivation (finalAttrs: {
   separateDebugInfo = true;
 
   env = {
-    # Something is looking for <libxml/foo.h> instead of <libxml2/libxml/foo.h>
     NIX_CFLAGS_COMPILE = toString [
       "-DRENEWAL_PROG_PATH=\"${adcli}/bin/adcli\""
-      "-I${libxml2.dev}/include/libxml2"
     ];
     KRB5_CONFIG = lib.getExe' (lib.getDev libkrb5) "krb5-config";
     NSUPDATE = lib.getExe' dnsutils "nsupdate";
