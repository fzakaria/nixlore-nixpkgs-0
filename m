From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/50] perlPackages.DBDCassandra: init at 0.57
Date: Fri, 08 Aug 2025 17:23:55 +0000
Message-ID: <432054.patch.2b6be5b41c16@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/2b6be5b41c16fef525086bd9f86809c8ed7606ff
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 37c94b37bc66..e2a724ddce98 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -9762,6 +9762,31 @@ with self;
     };
   };
 
+  DBDCassandra = buildPerlPackage {
+    pname = "DBD-Cassandra";
+    version = "0.57";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/T/TV/TVDW/DBD-Cassandra-0.57.tar.gz";
+      hash = "sha256-098XDQbDrhgIaPfYHgAMABVjRQlIn7YPx/SeYmsaRmU=";
+    };
+    propagatedBuildInputs = [
+      CassandraClient
+      DBI
+      DevelGlobalDestruction
+    ];
+    checkInputs = [
+      RefUtil
+    ];
+    meta = {
+      description = "DBI database backend for Cassandra";
+      homepage = "https://github.com/tvdw/perl-dbd-cassandra";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   DBDCSV = buildPerlPackage {
     pname = "DBD-CSV";
     version = "0.60";
