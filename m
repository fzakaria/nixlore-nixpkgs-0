From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/50] perlPackages.CryptCamellia_PP: init at 0.02
Date: Fri, 08 Aug 2025 17:24:02 +0000
Message-ID: <432054.patch.2a43b99ea2e5@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/2a43b99ea2e57b7902a92a214fecdf83cd67e0bf
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 6f00e7bc4757..9400921e03a6 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -7090,6 +7090,25 @@ with self;
     };
   };
 
+  CryptCamellia_PP = buildPerlPackage {
+    pname = "Crypt-Camellia_PP";
+    version = "0.02";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/O/OY/OYAMA/Crypt-Camellia_PP-0.02.tar.gz";
+      hash = "sha256-cxxYMt0CdhugWN/+rRjKDbS/BoNn/DePgjncGcfjhrw=";
+    };
+    propagatedBuildInputs = [
+      CryptCBC
+    ];
+    meta = {
+      description = "Pure Perl Camellia 128-bit block cipher module.";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   CryptCBC = buildPerlPackage {
     pname = "Crypt-CBC";
     version = "2.33";
