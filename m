From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/31] argus: switch from replace to replace-fail
Date: Sun, 03 May 2026 15:23:00 +0000
Message-ID: <516135.patch.dd2e36ed817a@nixpkgs.nixlore.dev>
In-Reply-To: <516135@nixpkgs.nixlore.dev>
References: <516135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516135/commits/dd2e36ed817a85e3e6d258631cceaa85bfb3f415
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argus/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ar/argus/package.nix b/pkgs/by-name/ar/argus/package.nix
index 9a008f0cc9a3..78ca65c5cb11 100644
--- a/pkgs/by-name/ar/argus/package.nix
+++ b/pkgs/by-name/ar/argus/package.nix
@@ -47,13 +47,13 @@ stdenv.mkDerivation (finalAttrs: {
      substituteInPlace events/argus-extip.pl \
        --subst-var-by PERLBIN ${perl}/bin/perl
     substituteInPlace events/argus-lsof.pl \
-      --replace "\`which lsof\`" "\"${lsof}/bin/lsof\"" \
+      --replace-fail "\`which lsof\`" "\"${lsof}/bin/lsof\"" \
       --subst-var-by PERLBIN ${perl}/bin/perl
     substituteInPlace events/argus-vmstat.sh \
-      --replace vm_stat ${procps}/bin/vmstat
+      --replace-fail vm_stat ${procps}/bin/vmstat
     substituteInPlace events/argus-snmp.sh \
-      --replace /usr/bin/snmpget ${lib.getBin net-snmp}/bin/snmpget \
-      --replace /usr/bin/snmpwalk ${lib.getBin net-snmp}/bin/snmpwalk
+      --replace-fail /usr/bin/snmpget ${lib.getBin net-snmp}/bin/snmpget \
+      --replace-fail /usr/bin/snmpwalk ${lib.getBin net-snmp}/bin/snmpwalk
   '';
 
   meta = {
