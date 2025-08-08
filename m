From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/50] perlPackages.RDFNS: init at 20230619
Date: Fri, 08 Aug 2025 17:24:24 +0000
Message-ID: <432054.patch.048040fd82e3@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/048040fd82e34d0be70c4bec6ce71c6b5f861745
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 35bdc795e42f..00c3a9fcb6e3 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -30147,6 +30147,29 @@ with self;
     };
   };
 
+  RDFNS = buildPerlModule {
+    pname = "RDF-NS";
+    version = "20230619";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/V/VO/VOJ/RDF-NS-20230619.tar.gz";
+      hash = "sha256-WFYxLf2ohSsQ6TVLlWX1BsH/KE6cI0nJyy1tghvGal0=";
+    };
+    buildInputs = [
+      ModuleBuildTiny
+    ];
+    propagatedBuildInputs = [
+      FileShareDir
+      RDFTrine
+    ];
+    meta = {
+      description = "Just use popular RDF namespace prefixes from prefix.cc";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   RDFQuery = buildPerlPackage {
     pname = "RDFQuery";
     version = "2.919";
