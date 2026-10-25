From: =?utf-8?q?Miguel_Madrid-Menc=C3=ADa?= <miguel.madrid.mencia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.cyvcf2: fix haploid genotype phasing
Date: Sun, 25 Oct 2026 21:18:57 +0000
Message-ID: <578983.patch.1132b828b37e@nixpkgs.nixlore.dev>
In-Reply-To: <578983@nixpkgs.nixlore.dev>
References: <578983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578983/commits/1132b828b37ed3017f808fb0410c99adea1c928c
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The phase bit was read from the second allele slot, which for haploid
records is the next sample's allele; visible since htslib >= 1.22 marks
haploid genotypes as phased. Debian patch, forwarded upstream
(brentp/cyvcf2#336).

Co-authored-by: Andreas Tille <tille@debian.org>
Assisted-by: opencode:qwen3.8-flash
---
 pkgs/development/python-modules/cyvcf2/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/cyvcf2/default.nix b/pkgs/development/python-modules/cyvcf2/default.nix
index a29f7f21b2b7..19949f756053 100644
--- a/pkgs/development/python-modules/cyvcf2/default.nix
+++ b/pkgs/development/python-modules/cyvcf2/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   python,
 
   # build-system
@@ -72,6 +73,16 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+  # Phase was read from the second allele slot, which for haploid records is
+  # the next sample's; wrong since htslib >= 1.22 marks haploid genotypes as
+  # phased. Debian patch by Andreas Tille, brentp/cyvcf2#336.
+  patches = [
+    (fetchpatch {
+      url = "https://salsa.debian.org/med-team/cyvcf2/-/raw/46302a4a3189b579d849899960cb880bcba0c689/debian/patches/fix-haploid-genotype-phasing.patch";
+      hash = "sha256-cvSDxjX36s1dCQ56ljDfw28PWqtdYYhUqJtXo5AC78c=";
+    })
+  ];
+
   # The test suite lives inside the package directory and relies on relative imports
   # (`from ..cyvcf2 import VCF`) as well as data files next to it, so it must run from the source
   # tree. Bring the compiled extension along.
