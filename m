From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystal_1_{14,15}: drop
Date: Sun, 06 Dec 2026 18:32:18 +0000
Message-ID: <598409.patch.60e497c0e3a6@nixpkgs.nixlore.dev>
In-Reply-To: <598409@nixpkgs.nixlore.dev>
References: <598409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598409/commits/60e497c0e3a61c4008be8fcf1e9e4e27d95b59a9
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

our versions for these were released in january 2025 and february 2025,
respectively. this is fairly old and should probably not be used.
they're also unused in nixpkgs. these versions also depend on llvm 19,
which is planned to be removed in time for the 27.05 release.
accordingly, it seems reasonable to remove them at this point.

aside: the binary release used for bootstrapping could probably be
upgraded past crystal 1.10, but that's not done here.
---
 pkgs/development/compilers/crystal/default.nix | 17 -----------------
 pkgs/top-level/aliases.nix                     |  2 ++
 pkgs/top-level/all-packages.nix                |  2 --
 3 files changed, 2 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 05a29b64e4ad..ed48393e02d8 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -16,7 +16,6 @@
   libxml2,
   libyaml,
   libffi,
-  llvmPackages_19,
   llvmPackages_20,
   llvmPackages_21,
   llvmPackages_22,
@@ -302,22 +301,6 @@ rec {
     };
   };
 
-  crystal_1_14 = generic {
-    version = "1.14.1";
-    sha256 = "sha256-cQWK92BfksOW8GmoXn4BmPGJ7CLyLAeKccOffQMh5UU=";
-    binary = binaryCrystal_1_10;
-    llvmPackages = llvmPackages_19;
-    doCheck = false; # Some compiler spec problems on x86-64_linux with the .0 release
-  };
-
-  crystal_1_15 = generic {
-    version = "1.15.1";
-    sha256 = "sha256-L/Q8yZdDq/wn4kJ+zpLfi4pxznAtgjxTCbLnEiCC2K0=";
-    binary = binaryCrystal_1_10;
-    llvmPackages = llvmPackages_19;
-    doCheck = false;
-  };
-
   crystal_1_16 = generic {
     version = "1.16.3";
     sha256 = "sha256-U9H1tHUMyDNicZnXzEccDki5bGXdV0B2Wu2PyCksPVI=";
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 262573c543da..d232ce587b7c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -684,6 +684,8 @@ mapAliases {
   crossLibcStdenv = throw "'crossLibcStdenv' has been renamed to/replaced by 'stdenvNoLibc'"; # Converted to throw 2025-10-27
   cryfs = throw "'cryfs' has been removed as versions <2.x depend on FUSE 2, which is deprecated and is no longer available in Nixpkgs. 'cryfs' may be added again in the future once version 2.0.0 is stabilised. In the meantime, consider using 'gocryptfs'."; # Added 2026-07-12
   crystal_1_11 = throw "'crystal_1_11' has been removed as it is obsolete and no longer used in the tree. Consider using 'crystal' instead"; # Added 2025-09-04
+  crystal_1_14 = throw "'crystal_1_14' has been removed as it is obsolete and no longer used in the tree. Consider using 'crystal' instead"; # Added 2026-12-06
+  crystal_1_15 = throw "'crystal_1_15' has been removed as it is obsolete and no longer used in the tree. Consider using 'crystal' instead"; # Added 2026-12-06
   csslint = throw "'csslint' has been removed as upstream considers it abandoned."; # Added 2025-11-07
   cstore_fdw = throw "'cstore_fdw' has been removed. Use 'postgresqlPackages.cstore_fdw' instead."; # Added 2025-07-19
   ctpp2 = throw "'ctpp2' has been removed due to lack of maintenance."; # Added 2025-12-31
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15a349229925..cd9e75fac227 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2819,8 +2819,6 @@ with pkgs;
   corretto25 = javaPackages.compiler.corretto25;
 
   inherit (callPackage ../development/compilers/crystal { })
-    crystal_1_14
-    crystal_1_15
     crystal_1_16
     crystal_1_17
     crystal_1_18
