From: "Victor Nawothnig" <Victor.Nawothnig+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdns: enable darwin builds
Date: Thu, 16 Jul 2026 18:39:08 +0000
Message-ID: <542674.patch.99d6de7edc7d@nixpkgs.nixlore.dev>
In-Reply-To: <542674@nixpkgs.nixlore.dev>
References: <542674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542674/commits/99d6de7edc7de6734d70bb5fe3fe23547ab48f8b
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdns/package.nix | 37 +++++++++++++++++---------------
 1 file changed, 20 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/pd/pdns/package.nix b/pkgs/by-name/pd/pdns/package.nix
index ed583696715c..fe2601da603c 100644
--- a/pkgs/by-name/pd/pdns/package.nix
+++ b/pkgs/by-name/pd/pdns/package.nix
@@ -48,8 +48,10 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     unixodbc
     openssl
-    systemd
     lmdb
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    systemd
     tinycdb
   ];
 
@@ -61,26 +63,28 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.enableFeature true "reproducible")
     (lib.enableFeature true "tools")
     (lib.enableFeature true "ixfrdist")
-    (lib.enableFeature true "systemd")
+    (lib.enableFeature stdenv.hostPlatform.isLinux "systemd")
     (lib.withFeature true "libsodium")
     (lib.withFeature true "sqlite3")
     (lib.withFeatureAs true "libcrypto" (lib.getDev openssl))
     (lib.withFeatureAs true "modules" "")
     (lib.withFeatureAs true "dynmodules" (
-      lib.concatStringsSep " " [
-        "bind"
-        "geoip"
-        "gmysql"
-        "godbc"
-        "gpgsql"
-        "gsqlite3"
-        "ldap"
-        "lmdb"
-        "lua2"
-        "pipe"
-        "remote"
-        "tinydns"
-      ]
+      lib.concatStringsSep " " (
+        [
+          "bind"
+          "geoip"
+          "gmysql"
+          "godbc"
+          "gpgsql"
+          "gsqlite3"
+          "ldap"
+          "lmdb"
+          "lua2"
+          "pipe"
+          "remote"
+        ]
+        ++ lib.optional stdenv.hostPlatform.isLinux "tinydns"
+      )
     ))
     "--with-boost=${boost.dev}"
     "sysconfdir=/etc/pdns"
@@ -105,7 +109,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Authoritative DNS server";
     homepage = "https://www.powerdns.com";
     platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
       mic92
