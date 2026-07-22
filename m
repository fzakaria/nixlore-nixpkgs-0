From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _389-ds-base: enable __structuredAttrs, strictDeps
Date: Wed, 22 Jul 2026 07:41:52 +0000
Message-ID: <544463.patch.cd39d2381068@nixpkgs.nixlore.dev>
In-Reply-To: <544463@nixpkgs.nixlore.dev>
References: <544463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544463/commits/cd39d23810685bb7a3e6d37bdc1cf084a10c323d
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_3/_389-ds-base/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/_3/_389-ds-base/package.nix b/pkgs/by-name/_3/_389-ds-base/package.nix
index 6c7b14d59505..c9777eead0d1 100644
--- a/pkgs/by-name/_3/_389-ds-base/package.nix
+++ b/pkgs/by-name/_3/_389-ds-base/package.nix
@@ -26,6 +26,7 @@
   withNetSnmp ? true,
   krb5,
   pcre2,
+  perl,
   python3,
   rustPlatform,
   rustc,
@@ -43,6 +44,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "389-ds-base";
   version = "3.1.3";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "389ds";
     repo = "389-ds-base";
@@ -101,6 +105,8 @@ stdenv.mkDerivation (finalAttrs: {
     pcre2
     openssl
     zlib
+    perl
+    python3
   ]
   ++ lib.optional withSystemd systemd
   ++ lib.optional withOpenldap openldap
@@ -125,12 +131,16 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withOpenldap [
     "--with-openldap"
+    "--with-openldap-inc=${lib.getDev openldap}/include"
+    "--with-openldap-lib=${lib.getLib openldap}/lib"
+    "--with-openldap-bin=${lib.getBin openldap}/bin"
   ]
   ++ lib.optionals withBdb [
     "--with-db-inc=${lib.getDev db}/include"
     "--with-db-lib=${lib.getLib db}/lib"
   ]
   ++ lib.optionals withNetSnmp [
+    "--with-netsnmp=${lib.getDev net-snmp}"
     "--with-netsnmp-inc=${lib.getDev net-snmp}/include"
     "--with-netsnmp-lib=${lib.getLib net-snmp}/lib"
   ]
