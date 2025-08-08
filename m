From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/50] perlPackages.WebID: init at 1.927
Date: Fri, 08 Aug 2025 17:24:34 +0000
Message-ID: <432054.patch.af729990566b@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/af729990566b42528f9f0e4bd261ceb39d7da1d9
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 40 ++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 8b7e1d31c1b7..4dc99cdf7a58 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -38785,6 +38785,46 @@ with self;
     };
   };
 
+  WebID = buildPerlPackage {
+    pname = "Web-ID";
+    version = "1.927";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/T/TO/TOBYINK/Web-ID-1.927.tar.gz";
+      hash = "sha256-7hEab/PiLgcKZS4IZ/3T2xg6SeQ2/v/B/4nKPIdsRFw=";
+    };
+    prePatch = ''
+      substituteInPlace lib/Web/ID/Util/FindOpenSSL.pm \
+        --replace-fail "/usr/bin/openssl" "${lib.getExe pkgs.openssl}"
+    '';
+    propagatedBuildInputs = [
+      pkgs.openssl
+      CryptX509
+      DateTime
+      ExporterTiny
+      FileShareDir
+      ListMoreUtils
+      Moose
+      PathTiny
+      Plack
+      RDFQuery
+      RDFTrine
+      TypesDateTime
+      TypesURI
+      TypeTiny
+      URI
+      matchsimple
+      namespacesweep
+    ];
+    meta = {
+      description = "Implementation of WebID (a.k.a. FOAF+SSL)";
+      homepage = "https://github.com/tobyink/p5-web-id";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   WWWCurl = buildPerlPackage rec {
     pname = "WWW-Curl";
     version = "4.17";
