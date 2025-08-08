From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/50] perlPackages.TypesPathTiny: init at 0.006
Date: Fri, 08 Aug 2025 17:24:27 +0000
Message-ID: <432054.patch.7d09eb39e50c@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/7d09eb39e50ca8672eb6e05b25224dd7ee90755d
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 4f2da720e015..fb6a8f99f226 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -38013,6 +38013,30 @@ with self;
     };
   };
 
+  TypesPathTiny = buildPerlPackage {
+    pname = "Types-Path-Tiny";
+    version = "0.006";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/D/DA/DAGOLDEN/Types-Path-Tiny-0.006.tar.gz";
+      hash = "sha256-WT/J+u28aSgGWcDM6FFo+OehcUys346ea3SJvhjf4oA=";
+    };
+    propagatedBuildInputs = [
+      PathTiny
+      TypeTiny
+    ];
+    checkInputs = [
+      ExtUtilsMakeMaker
+      Filepushd
+      PathTools
+    ];
+    meta = {
+      description = "Path::Tiny types and coercions for Moose and Moo";
+      license = with lib.licenses; [
+        asl20
+      ];
+    };
+  };
+
   TypesSerialiser = buildPerlPackage {
     pname = "Types-Serialiser";
     version = "1.01";
