From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/50] perlPackages.TypesURI: init at 0.007
Date: Fri, 08 Aug 2025 17:24:29 +0000
Message-ID: <432054.patch.e6d8b0155c39@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/e6d8b0155c39e3d0b05b4e295c73ca48c3f5c74f
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f8089155ec83..f9695a83efa8 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -38078,6 +38078,36 @@ with self;
     };
   };
 
+  TypesURI = buildPerlPackage {
+    pname = "Types-URI";
+    version = "0.007";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/T/TO/TOBYINK/Types-URI-0.007.tar.gz";
+      hash = "sha256-TBWf9TxcOD647t+T1jELJrzIOuBUdWCWjmXFeSbfAwQ=";
+    };
+    propagatedBuildInputs = [
+      TypesPathTiny
+      TypeTiny
+      TypesUUID
+      URI
+      URIFromHash
+    ];
+    checkInputs = [
+      IRI
+      Moose
+      RDFTrine
+      TestRequires
+    ];
+    meta = {
+      description = "Type constraints and coercions for URIs";
+      homepage = "https://github.com/tobyink/p5-types-uri";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   UNIVERSALcan = buildPerlPackage {
     pname = "UNIVERSAL-can";
     version = "1.20140328";
