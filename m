From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/50] perlPackages.RDFQuery: init at 2.919
Date: Fri, 08 Aug 2025 17:24:18 +0000
Message-ID: <432054.patch.17e5d2dd1383@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/17e5d2dd1383d8630f1c4269137e8587d1ee4e4e
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 37 ++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index df396d93362d..28d136cb6a1d 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -30107,6 +30107,43 @@ with self;
     };
   };
 
+  RDFQuery = buildPerlPackage {
+    pname = "RDFQuery";
+    version = "2.919";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/G/GW/GWILLIAMS/RDF-Query-2.919.tar.gz";
+      hash = "sha256-H+WzAoAI9ukI54WLGWItk/jUbf7gRQU13I5wLcfxL0k=";
+    };
+    buildInputs = [
+      TestException
+      TestJSON
+      YAML
+    ];
+    propagatedBuildInputs = [
+      DataUUID
+      DateTimeFormatW3CDTF
+      Error
+      GetoptSimple
+      JSON
+      LWP
+      ModulePluggable
+      ParseRecDescent
+      PathTools
+      RDFTrine
+      ScalarListUtils
+      SetScalar
+      URI
+    ];
+    meta = {
+      description = "A complete SPARQL 1.1 Query and Update implementation for use with RDF::Trine";
+      homepage = "https://github.com/kasei/perlrdf";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   RDFTrine = buildPerlPackage {
     pname = "RDFTrine";
     version = "1.109";
