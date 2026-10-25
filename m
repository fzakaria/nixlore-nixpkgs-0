From: =?utf-8?q?Miguel_Madrid-Menc=C3=ADa?= <miguel.madrid.mencia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] perlPackages.BioDBHTS: fix tests with htslib 1.23
Date: Sun, 25 Oct 2026 21:18:56 +0000
Message-ID: <578983.patch.8fd67653ff47@nixpkgs.nixlore.dev>
In-Reply-To: <578983@nixpkgs.nixlore.dev>
References: <578983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578983/commits/8fd67653ff470965434006c72bf9cfca4e362bbe
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

t/05vcf.t hardcodes packed GT values from before htslib 1.22, which sets
the phase bit on the first allele of a phased genotype. Debian patch,
forwarded upstream (Ensembl/Bio-DB-HTS#112).

Co-authored-by: Andreas Tille <tille@debian.org>
Assisted-by: opencode:qwen3.8-flash
---
 pkgs/top-level/perl-packages.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 524b4d052a07..7d3b5cd81f77 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -2548,6 +2548,15 @@ with self;
     propagatedBuildInputs = [ BioPerl ];
     htslibStore = toString pkgs.htslib;
 
+    patches = [
+      # t/05vcf.t hardcodes packed GT values predating htslib 1.22 prefixed
+      # phasing. Debian patch by Andreas Tille, Ensembl/Bio-DB-HTS#112.
+      (fetchpatch {
+        url = "https://salsa.debian.org/med-team/libbio-db-hts-perl/-/raw/8adcdbd08651ad5240169867b3727491ba611057/debian/patches/fix_vcf_gt_test.patch";
+        hash = "sha256-/hDFT1Md8uio1/AtI3j1AINxG9ux/L4k+ZN0NS9E7TA=";
+      })
+    ];
+
     preBuild = ''
       export HTSLIB_DIR=${pkgs.htslib}
     '';
