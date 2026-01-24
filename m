From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] _389-ds-base: fix build with strictDeps
Date: Sat, 24 Jan 2026 19:38:09 +0000
Message-ID: <483445.patch.9f236ede5824@nixpkgs.nixlore.dev>
In-Reply-To: <483445@nixpkgs.nixlore.dev>
References: <483445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483445/commits/9f236ede582413640f4d90e2b4fbec293a50d680
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_3/_389-ds-base/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/_3/_389-ds-base/package.nix b/pkgs/by-name/_3/_389-ds-base/package.nix
index 9d3dec9e04c4..8bc62e9394a0 100644
--- a/pkgs/by-name/_3/_389-ds-base/package.nix
+++ b/pkgs/by-name/_3/_389-ds-base/package.nix
@@ -75,7 +75,8 @@ stdenv.mkDerivation (finalAttrs: {
     cargo
     rustc
   ]
-  ++ lib.optional withCockpit rsync;
+  ++ lib.optional withCockpit rsync
+  ++ lib.optional withNetSnmp net-snmp;
 
   buildInputs = [
     cracklib
@@ -95,8 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional withSystemd systemd
   ++ lib.optional withOpenldap openldap
-  ++ lib.optional withBdb db
-  ++ lib.optional withNetSnmp net-snmp;
+  ++ lib.optional withBdb db;
 
   postPatch = ''
     patchShebangs ./buildnum.py ./ldap/servers/slapd/mkDBErrStrs.py
@@ -119,7 +119,9 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-systemdsystemunitdir=${placeholder "out"}/etc/systemd/system"
   ]
   ++ lib.optionals withOpenldap [
-    "--with-openldap"
+    "--with-openldap-inc=${lib.getDev openldap}/include"
+    "--with-openldap-lib=${lib.getLib openldap}/lib"
+    "--with-openldap-bin=${openldap}/bin"
   ]
   ++ lib.optionals withBdb [
     "--with-db-inc=${lib.getDev db}/include"
