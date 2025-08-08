From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/50] perlPackages.ConvertPEM: init at 0.13
Date: Fri, 08 Aug 2025 17:24:03 +0000
Message-ID: <432054.patch.a40a7a5dacd3@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/a40a7a5dacd3dc762d91b713372d9e57dc3df564
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 9400921e03a6..cd0e763ad2b6 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -6525,6 +6525,36 @@ with self;
     };
   };
 
+  ConvertPEM = buildPerlPackage {
+    pname = "Convert-PEM";
+    version = "0.13";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/T/TI/TIMLEGGE/Convert-PEM-0.13.tar.gz";
+      hash = "sha256-eZ+jLCcAgfTmKSsN31GAlScQqKS+Ey6Qe9oxdqe9HCM=";
+    };
+    propagatedBuildInputs = [
+      ClassErrorHandler
+      ConvertASN1
+      CryptDES_EDE3
+      CryptX
+    ];
+    checkInputs = [
+      pkgs.openssl
+      CryptCamellia
+      CryptCamellia_PP
+      CryptIDEA
+      TestException
+    ];
+    meta = {
+      description = "Read/write encrypted ASN.1 PEM files";
+      homepage = "https://github.com/perl-Crypt-OpenPGP/Convert-PEM";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   ConvertUU = buildPerlPackage {
     pname = "Convert-UU";
     version = "0.5201";
