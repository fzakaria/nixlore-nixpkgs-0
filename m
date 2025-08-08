From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/50] perlPackages.CBORXS: init at 1.87
Date: Fri, 08 Aug 2025 17:23:58 +0000
Message-ID: <432054.patch.7ef08e85c2e3@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/7ef08e85c2e3025e8e84ab83250de143b692a8ae
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index a05e01942564..32ce900f7f69 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -4371,6 +4371,27 @@ with self;
     };
   };
 
+  CBORXS = buildPerlPackage {
+    pname = "CBOR-XS";
+    version = "1.87";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/M/ML/MLEHMANN/CBOR-XS-1.87.tar.gz";
+      hash = "sha256-6sFecwqvYS7dnt9x5qqVRlNhG65aEEO5YK/1qbHlcf8=";
+    };
+    buildInputs = [
+      CanaryStability
+      ExtUtilsMakeMaker
+    ];
+    propagatedBuildInputs = [
+      commonsense
+      TypesSerialiser
+    ];
+    meta = {
+      description = "Concise Binary Object Representation (CBOR, RFC7049)";
+      license = [ ];
+    };
+  };
+
   CDB_File = buildPerlPackage {
     pname = "CDB_File";
     version = "1.05";
