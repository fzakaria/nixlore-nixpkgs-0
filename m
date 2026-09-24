From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mysql2ppgsql: drop
Date: Thu, 24 Sep 2026 10:06:23 +0000
Message-ID: <566466.patch.70daf32bb39f@nixpkgs.nixlore.dev>
In-Reply-To: <566466@nixpkgs.nixlore.dev>
References: <566466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566466/commits/70daf32bb39f0e51f22514a8a83724ca12c751cd
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mysql2pgsql/package.nix | 32 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 32 deletions(-)
 delete mode 100644 pkgs/by-name/my/mysql2pgsql/package.nix

diff --git a/pkgs/by-name/my/mysql2pgsql/package.nix b/pkgs/by-name/my/mysql2pgsql/package.nix
deleted file mode 100644
index 91d3638473ee..000000000000
--- a/pkgs/by-name/my/mysql2pgsql/package.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  perl,
-}:
-
-# The homepage says this script is mature..
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mysql2pgsql";
-  version = "0.0.1a";
-
-  src = fetchurl {
-    url = "http://ftp.plusline.de/ftp.postgresql.org/projects/gborg/mysql2psql/devel/mysql2psql-${finalAttrs.version}.tgz";
-    sha256 = "0dpbxf3kdvpihz9cisx6wi3zzd0cnifaqvjxavrbwm4k4sz1qamp";
-  };
-
-  buildInputs = [ perl ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    mv {,$out/bin/}mysql2psql
-  '';
-
-  meta = {
-    description = "Convert MySQL dump files to PostgreSQL-loadable files";
-    homepage = "https://pgfoundry.org/projects/mysql2pgsql/";
-    license = lib.licenses.bsdOriginal;
-    mainProgram = "mysql2psql";
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a3122d2a50de..88d49f85c729 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1766,6 +1766,7 @@ mapAliases {
   mutter46 = throw "'mutter46' has been removed, no longer used by Pantheon"; # Added 2026-01-24
   muzika = throw "muzika was discontinued upstream in november 2024"; # Added 2025-12-15;
   mx-puppet-discord = throw "mx-puppet-discord was removed since the packaging was unmaintained and was the sole user of sha1 hashes in nixpkgs"; # Added 2025-07-24
+  mysql2pgsql = throw "'mysql2pgsql' has been removed as it was unmaintained"; # Added 2026-09-19
   mysql80 = throw "'mysql80' reached end of life on 2026-04-30 and has been removed."; # Added 2026-04-08
   mysql-client = throw "mysql-client has been replaced by mariadb.client"; # Converted to throw 2025-10-26
   n98-magerun = throw "n98-magerun doesn't support new PHP newer than 8.1"; # Added 2025-10-03
