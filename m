From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] squirrel-sql: move default function args into default.nix
Date: Sat, 21 Nov 2026 16:00:09 +0000
Message-ID: <591370.patch.33f58b2c4931@nixpkgs.nixlore.dev>
In-Reply-To: <591370@nixpkgs.nixlore.dev>
References: <591370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591370/commits/33f58b2c493175de993f6aa4ec27b3b880c45ad2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/database/squirrel-sql/default.nix          | 12 +++++++++++-
 pkgs/top-level/all-packages.nix                      |  9 +--------
 2 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/database/squirrel-sql/default.nix b/pkgs/development/tools/database/squirrel-sql/default.nix
index 726e64994d01..43918558012c 100644
--- a/pkgs/development/tools/database/squirrel-sql/default.nix
+++ b/pkgs/development/tools/database/squirrel-sql/default.nix
@@ -8,8 +8,18 @@
   makeWrapper,
   unzip,
   jre,
-  drivers ? [ ],
+  jtds_jdbc,
+  mssql_jdbc,
+  mysql_jdbc,
+  postgresql_jdbc,
+  drivers ? [
+    jtds_jdbc
+    mssql_jdbc
+    mysql_jdbc
+    postgresql_jdbc
+  ],
 }:
+
 stdenv.mkDerivation rec {
   pname = "squirrel-sql";
   version = "5.1.0";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84975494cd37..7e923862b36f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3776,14 +3776,7 @@ with pkgs;
     stdenv = clangStdenv;
   };
 
-  squirrel-sql = callPackage ../development/tools/database/squirrel-sql {
-    drivers = [
-      jtds_jdbc
-      mssql_jdbc
-      mysql_jdbc
-      postgresql_jdbc
-    ];
-  };
+  squirrel-sql = callPackage ../development/tools/database/squirrel-sql { };
 
   swiftPackages = recurseIntoAttrs (callPackage ./swift-packages.nix { });
   inherit (swiftPackages)
