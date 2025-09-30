From: "Michael Lundquist" <michaellundquist7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Michael Lundquist 2025-09-29T21:03:57-04:00 master - doing the debugging for the perl packages in the nix file.
Date: Tue, 30 Sep 2025 01:13:18 +0000
Message-ID: <447359.patch.574fcddab679@nixpkgs.nixlore.dev>
In-Reply-To: <447359@nixpkgs.nixlore.dev>
References: <447359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447359/commits/574fcddab679fe60aaf44341599dcaf4ee23b8c1
X-GitHub-Login: user-name-is-taken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 79 ++++++++++++++++----------------
 1 file changed, 39 insertions(+), 40 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 25a576d59a5f..d652ee228a7e 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -1176,32 +1176,32 @@ with self;
   };
 
   AppFatPackerSimple = buildPerlModule {
-      pname = "App-FatPacker-Simple";
-      version = "0.20";
-      src = pkgs.fetchurl {
-        url = "mirror://cpan/authors/id/S/SK/SKAJI/${pname}-${version}.tar.gz";
-        sha256 = "sha256-nkSy/gno2PxT5aA3UWCRK0Dnn9fIdcCOtQvoGUZocSo=";
-      };
-      buildInputs = [ 
-        JSON
-        ModuleBuildTiny
-        pkgs.gnumake
-        ClonePP
-        PPI
-        TestLeakTrace
-      ];
-      propagatedBuildInputs = [
-        AppFatPacker
-        YAMLPP
-        JSONPP
-        Mouse
-        MouseXTypes
-        MouseXGetopt
-        DistributionMetadata
-      ];
+    pname = "App-FatPacker-Simple";
+    version = "0.20";
+    src = pkgs.fetchurl {
+      url = "mirror://cpan/authors/id/S/SK/SKAJI/App-FatPacker-Simple-0.20.tar.gz";
+      sha256 = "sha256-nkSy/gno2PxT5aA3UWCRK0Dnn9fIdcCOtQvoGUZocSo=";
     };
+    buildInputs = [
+      JSON
+      ModuleBuildTiny
+      pkgs.gnumake
+      ClonePP
+      PPI
+      TestLeakTrace
+    ];
+    propagatedBuildInputs = [
+      AppFatPacker
+      YAMLPP
+      JSONPP
+      Mouse
+      MouseXTypes
+      MouseXGetopt
+      DistributionMetadata
+    ];
   };
 
+
   Appcpanminus = buildPerlPackage {
     pname = "App-cpanminus";
     version = "1.7047";
@@ -10990,10 +10990,10 @@ with self;
     pname = "Distribution-Metadata";
     version = "0.10";
     src = pkgs.fetchurl {
-      url = "mirror://cpan/authors/id/S/SK/SKAJI/${pname}-${version}.tar.gz";
-      sha256 = "sha256-uynMfh26OQphJnYfB9BwQ27fqinrjpBwMCOwXzET6nE=";  
+      url = "mirror://cpan/authors/id/S/SK/SKAJI/Distribution-Metadata-0.10.tar.gz";
+      sha256 = "sha256-uynMfh26OQphJnYfB9BwQ27fqinrjpBwMCOwXzET6nE=";
     };
-    buildInputs = [ 
+    buildInputs = [
       ModuleBuildTiny
     ];
     propagatedBuildInputs = [
@@ -11004,9 +11004,9 @@ with self;
     meta = {
       description = "Distribution::Metadata - gather distribution metadata in local";
       homepage = "https://metacpan.org/pod/Distribution::Metadata";
-      license = with lib.licenses; [
-        perl_5
-      ];
+      # license = with lib.licenses; [
+      #   perl5
+      # ];
     };
   };
 
@@ -29123,21 +29123,20 @@ with self;
     pname = "Perl-Strip";
     version = "1.2";
     src = pkgs.fetchurl {
-      url = "mirror://cpan/authors/id/M/ML/MLEHMANN/${pname}-${version}.tar.gz";
+      url = "mirror://cpan/authors/id/M/ML/MLEHMANN/Perl-Strip-1.2.tar.gz";
       sha256 = "sha256-PI7buDcjZwzD/RIEFVUW+a18N2nzPnnan4xlxQItixo=";
     };
-    buildInputs = [ 
+    buildInputs = [
       ModuleBuildTiny
       PPI
-      ];
-      propagatedBuildInputs = [
-        commonsense
-      ];
-      meta = {
-        description = "Perl::Strip - reduce file size by stripping whitespace, comments, pod etc";
-        mainProgram = "perlstrip";
-      };
-    
+    ];
+    propagatedBuildInputs = [
+      commonsense
+    ];
+    meta = {
+      description = "Perl::Strip - reduce file size by stripping whitespace, comments, pod etc";
+      mainProgram = "perlstrip";
+    };
   };
 
   PerlVersion = buildPerlPackage {
