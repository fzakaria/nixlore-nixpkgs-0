From: "Wim de With" <wf@dewith.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kea: add db output for kea-admin scripts
Date: Fri, 16 Jan 2026 18:06:47 +0000
Message-ID: <480768.patch.f48191c7be9d@nixpkgs.nixlore.dev>
In-Reply-To: <480768@nixpkgs.nixlore.dev>
References: <480768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480768/commits/f48191c7be9d4cbaf4037a951d1af30526f4f376
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kea-admin uses the psql and mysql CLI utilities to initialize the Kea
database. In some circumstances, the main Kea binaries actually call
this tool directly to initialize the database. The PostgreSQL and
MariaDB derivations are rather large, so we add them to a separate
output.
---
 pkgs/by-name/ke/kea/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/ke/kea/package.nix b/pkgs/by-name/ke/kea/package.nix
index 687faa31010b..76ca92fb1a0b 100644
--- a/pkgs/by-name/ke/kea/package.nix
+++ b/pkgs/by-name/ke/kea/package.nix
@@ -6,6 +6,7 @@
   # build time
   bison,
   flex,
+  makeBinaryWrapper,
   meson,
   ninja,
   pkg-config,
@@ -20,8 +21,10 @@
   krb5,
   withMysql ? stdenv.buildPlatform.system == stdenv.hostPlatform.system,
   libmysqlclient,
+  mariadb,
   withPostgresql ? stdenv.buildPlatform.system == stdenv.hostPlatform.system,
   libpq,
+  postgresql,
 
   # tests
   nixosTests,
@@ -29,6 +32,10 @@
   kea,
 }:
 
+let
+  keaAdminUtils = (lib.optional withMysql mariadb) ++ (lib.optional withPostgresql postgresql);
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "kea";
   version = "3.2.0"; # only even minor versions are stable
@@ -52,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
     "doc"
     "python"
+    "db"
   ];
 
   mesonFlags = [
@@ -76,6 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     bison
     flex
+    makeBinaryWrapper
     meson
     ninja
     pkg-config
@@ -106,6 +115,19 @@ stdenv.mkDerivation (finalAttrs: {
     ninja doc
   '';
 
+  postFixup = ''
+    mkdir -p $db/bin $db/share/kea
+    mv $out/bin/kea-admin $db/bin/
+    mv $out/share/kea/scripts $db/share/kea/
+
+    find $db -type f -exec sed -i 's,${placeholder "out"},${placeholder "db"},g' {} \+
+
+    ${lib.optionalString (keaAdminUtils != [ ]) ''
+      wrapProgramBinary $db/bin/kea-admin \
+          --suffix PATH : ${lib.makeBinPath keaAdminUtils}
+    ''}
+  '';
+
   passthru.tests = {
     kea = nixosTests.kea;
     prefix-delegation = nixosTests.systemd-networkd-ipv6-prefix-delegation;
