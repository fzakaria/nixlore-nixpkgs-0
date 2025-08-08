From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/50] perlPackages.AnyEventXSPromises: init at 0.006
Date: Fri, 08 Aug 2025 17:23:50 +0000
Message-ID: <432054.patch.a13c6ac40853@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/a13c6ac40853c0cd85a2d35eb8b1167a510a101d
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index c198c0a327d6..3fbc73a42e25 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -885,6 +885,28 @@ with self;
     };
   };
 
+  AnyEventXSPromises = buildPerlPackage {
+    pname = "AnyEvent-XSPromises";
+    version = "0.006";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/T/TV/TVDW/AnyEvent-XSPromises-0.006.tar.gz";
+      hash = "sha256-FgiKZCDUwdTGKKm3zfenKG3n399rQI61cYRvZ4C8dOY=";
+    };
+    buildInputs = [
+      ExtUtilsMakeMaker
+    ];
+    propagatedBuildInputs = [
+      AnyEvent
+    ];
+    meta = {
+      description = "Another Promises library, this time implemented in XS for performance";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   AnyMoose = buildPerlPackage {
     pname = "Any-Moose";
     version = "0.27";
