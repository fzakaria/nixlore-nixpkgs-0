From: "Joachim Ernst" <joachim.ernst@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] perlPackages.ArchiveZipSimpleZip: init at 1.002
Date: Fri, 04 Dec 2026 11:34:43 +0000
Message-ID: <597471.patch.b7a1fa1ac485@nixpkgs.nixlore.dev>
In-Reply-To: <597471@nixpkgs.nixlore.dev>
References: <597471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597471/commits/b7a1fa1ac485a8aa18e760ba60b9300a119667a7
X-GitHub-Login: helsinki-Jo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c2b913c22a2f2556e63e82394685f50618a7eb36)
---
 pkgs/top-level/perl-packages.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index c29744efbcb8..d14fa51d06eb 100644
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
