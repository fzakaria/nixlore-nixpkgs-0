From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/50] perlPackages.RDFPrefixes: init at 0.005
Date: Fri, 08 Aug 2025 17:24:26 +0000
Message-ID: <432054.patch.4688cd77f76b@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/4688cd77f76b49eec2b24527dfcbd3a10a454934
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index ff2309d5b0c5..4f2da720e015 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -30187,6 +30187,26 @@ with self;
     };
   };
 
+  RDFPrefixes = buildPerlPackage {
+    pname = "RDF-Prefixes";
+    version = "0.005";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/T/TO/TOBYINK/RDF-Prefixes-0.005.tar.gz";
+      hash = "sha256-BYtyMr4Iyju7ei2sYYTmRpwZ0hJIkQ/p80lARVc0abg=";
+    };
+    checkInputs = [
+      TestWarn
+    ];
+    meta = {
+      description = "Simple way to turn URIs into QNames";
+      homepage = "https://github.com/tobyink/p5-rdf-prefixes";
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
