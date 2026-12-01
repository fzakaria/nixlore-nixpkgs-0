From: "Joachim Ernst" <joachim.ernst@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] perlPackages.ArchiveZipSimpleZip: init at 1.002
Date: Tue, 01 Dec 2026 10:43:53 +0000
Message-ID: <596052.patch.c2b913c22a2f@nixpkgs.nixlore.dev>
In-Reply-To: <596052@nixpkgs.nixlore.dev>
References: <596052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596052/commits/c2b913c22a2f2556e63e82394685f50618a7eb36
X-GitHub-Login: helsinki-Jo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 5d150fddb813..c1e4d28a0ac2 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -1846,6 +1846,33 @@ with self;
     };
   };
 
+  ArchiveZipSimpleZip = buildPerlPackage {
+    pname = "Archive-Zip-SimpleZip";
+    version = "1.002";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/P/PM/PMQS/Archive-Zip-SimpleZip-1.002.tar.gz";
+      hash = "sha256-dPPy4zbEtSl3U5i70OmrP0ACCzcwtc5th6wNq6umr2Q=";
+    };
+    propagatedBuildInputs = [
+      IOCompress
+    ];
+    checkInputs = [
+      TestPod
+      TestCPANMeta
+      TestCPANMetaJSON
+    ];
+    strictDeps = true;
+    __structuredAttrs = true;
+    meta = {
+      homepage = "https://github.com/pmqs/Archive-Zip-SimpleZip";
+      description = "Read and Write Zip Archives";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   AstroFITSHeader = buildPerlModule {
     pname = "Astro-FITS-Header";
     version = "3.09";
