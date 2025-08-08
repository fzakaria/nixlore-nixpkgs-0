From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/50] perlPackages.IRI: init at 0.013
Date: Fri, 08 Aug 2025 17:24:11 +0000
Message-ID: <432054.patch.28016deafa55@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/28016deafa55d6cd41886e1e31dc77b03091538e
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 1dff18476da9..ef59ed0f69ba 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -18281,6 +18281,33 @@ with self;
     };
   };
 
+  IRI = buildPerlPackage {
+    pname = "IRI";
+    version = "0.013";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/G/GW/GWILLIAMS/IRI-0.013.tar.gz";
+      hash = "sha256-XAJJdfKmwgtQ/Csx/jbMJ2/9U5YN+8mwUXVSvIhm2gA=";
+    };
+    buildInputs = [
+      ExtUtilsMakeMaker
+      TryTiny
+      URI
+    ];
+    propagatedBuildInputs = [
+      Moo
+      MooXHandlesVia
+      TypeTiny
+    ];
+    meta = {
+      description = "Internationalized Resource Identifiers";
+      homepage = "http://github.com/kasei/perl-iri/";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   ImageExifTool = callPackage ../development/perl-modules/ImageExifTool { };
 
   Inline = buildPerlPackage {
