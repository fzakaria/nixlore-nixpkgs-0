From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/50] perlPackages.ApacheSessionBrowseable: init at 1.3.17
Date: Fri, 08 Aug 2025 17:23:57 +0000
Message-ID: <432054.patch.c8da897f8947@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/c8da897f8947dad7e687db0f73371f452a853df6
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index dbc2c1cfcf42..a05e01942564 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -1054,6 +1054,37 @@ with self;
     };
   };
 
+  ApacheSessionBrowseable = buildPerlModule {
+    pname = "Apache-Session-Browseable";
+    version = "1.3.17";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/G/GU/GUIMARD/Apache-Session-Browseable-1.3.17.tar.gz";
+      hash = "sha256-QE3Mk91hkKXe1R8EGVlJQCRCSomW2vWL1X0oLtnYtzY=";
+    };
+    propagatedBuildInputs = [
+      ApacheSession
+      DBDCassandra
+      DBI
+      JSON
+      RedisFast
+      perlldap
+    ];
+    checkInputs = [
+      DBDPg
+      DBDSQLite
+      DBDmysql
+      DBI
+      Redis
+    ];
+    meta = {
+      description = "Add index and search methods to Apache::Session";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   ApacheTest = buildPerlPackage {
     pname = "Apache-Test";
     version = "1.43";
