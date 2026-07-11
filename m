From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rPackages: add license overrides
Date: Sat, 11 Jul 2026 14:37:37 +0000
Message-ID: <540767.patch.7ba3541ff016@nixpkgs.nixlore.dev>
In-Reply-To: <540767@nixpkgs.nixlore.dev>
References: <540767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540767/commits/7ba3541ff016ed26136b7bddaf223cd25a416542
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 62 +++++++++++++++++++++++++-
 1 file changed, 61 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index c67b3441ac89..95e8d861a8eb 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -217,6 +217,17 @@ let
       }
     ) overrides;
 
+  # Override automatically detected licenses using string representation of
+  # spdx licenses. Valid values are listed under lib.licensesSpdx
+  overrideLicenses =
+    overrides: old:
+    lib.mapAttrs (
+      name: value:
+      (builtins.getAttr name old).override {
+        spdx = value;
+      }
+    ) overrides;
+
   # Overrides package definitions with new R dependencies.
   # For example,
   #
@@ -367,7 +378,8 @@ let
       old6 = old5 // (overrideBuildInputs packagesWithBuildInputs old5);
       old7 = old6 // (overrideBroken brokenPackages old6);
       old8 = old7 // (overrideMaintainers packagesWithMaintainers old7);
-      old = old8;
+      old9 = old8 // (overrideLicenses packagesWithLicenses old8);
+      old = old9;
     in
     old // (otherOverrides old new);
 
@@ -412,6 +424,54 @@ let
     # keep-sorted end
   };
 
+  packagesWithLicenses = {
+    # keep-sorted start block=yes
+    CHETAH = [ "AGPL-3.0-only" ];
+    CRISPRseek = [ "Artistic-2.0" ];
+    DMRcate = [ "GPL-3.0" ];
+    DNABarcodeCompatibility = [ "GPL-2.0" ];
+    EGSEAdata = [ "CC-BY-ND-4.0" ];
+    FRASER = [ "CC-BY-NC-4.0" ];
+    GenomicInteractionNodes = [ "Apache-2.0" ];
+    IMPCdata = [ "Apache-2.0" ];
+    LACE = [ "GPL-3.0" ];
+    MACSdata = [ "BSD-3-Clause" ];
+    MOFA2 = [ "LGPL-3.0" ];
+    MSstatsBioNet = [ "Artistic-2.0" ];
+    MultiDataSet = [ "MIT" ];
+    OUTRIDER = [ "CC-BY-NC-4.0" ];
+    OncoScore = [ "GPL-3.0" ];
+    RESOLVE = [ "Apache-2.0" ];
+    RITAN = [ "GPL-2.0" ];
+    RITANdata = [ "GPL-2.0-or-later" ];
+    Rtsne = [ "BSD-3-Clause" ];
+    Rttf2pt1 = [ "BSD-3-Clause" ];
+    SCANVIS = [ ];
+    SIMLR = [ "GPL-3.0" ];
+    SiPSiC = [ "GPL-3.0" ];
+    SparseSignatures = [ "Apache-2.0" ];
+    VERSO = [ "Apache-2.0" ];
+    biotmleData = [ "MIT" ];
+    breakpointR = [ "MIT" ];
+    breakpointRdata = [ "MIT" ];
+    cat = [ ];
+    cmapR = [ "BSD-3-Clause" ];
+    factR = [ "Apache-2.0" ];
+    fontBitstreamVera = [ "Bitstream-Vera" ];
+    fontLiberation = [ "OFL-1.1" ];
+    ggcyto = [ "MIT" ];
+    hdxmsqc = [ "Apache-2.0" ];
+    palinsol = [ ];
+    scoreInvHap = [ "MIT" ];
+    stringi = [ "BSD-3-Clause" ];
+    wpp2019 = [ "CC-BY-3.0" ];
+    x13binary = [
+      "GPL-2.0-or-later"
+      "Unlicense"
+    ];
+    # keep-sorted end
+  };
+
   packagesWithRDepends = {
     # keep-sorted start block=yes
     BayesPET = [ self.rstantools ];
