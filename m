From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/50] perlPackages.RDFTrine: init at 1.109
Date: Fri, 08 Aug 2025 17:24:16 +0000
Message-ID: <432054.patch.8c59377f4a33@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/8c59377f4a3308063745444c94a350c20290b172
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 50 ++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 67880591ee5f..f760cbf3b619 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -30086,6 +30086,56 @@ with self;
     };
   };
 
+  RDFTrine = buildPerlPackage {
+    pname = "RDFTrine";
+    version = "1.109";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/G/GW/GWILLIAMS/RDF-Trine-1.019.tar.gz";
+      hash = "sha256-G7B9qhB4Fziu7djnAVaGjJpw+9MQ8F8uwfbqAthpcGA=";
+    };
+    buildInputs = [
+      ExtUtilsMakeMaker
+      TestDeep
+      TestDifferences
+      TestException
+      TestJSON
+    ];
+    propagatedBuildInputs = [
+      AlgorithmCombinatorics
+      CacheLRU
+      DBDSQLite
+      DBI
+      DBIxConnector
+      DataUUID
+      Error
+      HTTPNegotiate
+      IRI
+      JSON
+      LWP
+      LogLog4perl
+      MathBigInt
+      MooseXArrayRef
+      Mouse
+      ScalarListUtils
+      SetScalar
+      TextCSV_XS
+      TextTable
+      URI
+      XMLCommonNS
+      XMLLibXML
+      XMLNamespace
+      XMLSAX
+    ];
+    meta = {
+      description = "An RDF Framework for Perl";
+      homepage = "https://github.com/kasei/perlrdf";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   Readonly = buildPerlModule {
     pname = "Readonly";
     version = "2.05";
