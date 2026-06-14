From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lib.systems.architectures: Add PowerPC / Power ISA information
Date: Sun, 14 Jun 2026 23:39:12 +0000
Message-ID: <531816.patch.8e6703287e33@nixpkgs.nixlore.dev>
In-Reply-To: <531816@nixpkgs.nixlore.dev>
References: <531816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531816/commits/8e6703287e339e95e3c23e0eb93514d99423bf3c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Main bits of interest are

- POWER4, the powerpc64-linux baseline
- targets of various PowerPC / Power ISA versions that implement AltiVec, but not VSX
- POWER7, which has the first implementation of VSX
- POWER8, the powerpc64le-linux baseline with the expanded VSX-2

POWER10 would be the first one with hardware support for 128-bit IEEE-compliant floats, but that is way beyond what I have access to.
---
 lib/systems/architectures.nix | 63 +++++++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/lib/systems/architectures.nix b/lib/systems/architectures.nix
index 166b55f7d7d1..c4cef1ffbf81 100644
--- a/lib/systems/architectures.nix
+++ b/lib/systems/architectures.nix
@@ -373,6 +373,53 @@ rec {
       "lamcas"
       "ld-seq-sa"
     ];
+
+    # Power ISA
+    # ~ PowerPC v2.01?
+    power4 = [ ];
+    G5 = [
+      "altivec"
+    ];
+    # PowerPC v2.02
+    power5 = [ ];
+    cell = [
+      "altivec"
+    ];
+    # Power ISA v2.03
+    "power5+" = [
+      "altivec"
+    ];
+    # Power ISA v2.04: no suitable -mcpu value for POWER5++ or PA6T
+    # Power ISA v2.05
+    power6 = [
+      "altivec"
+    ];
+    # Power ISA v2.06
+    power7 = [
+      "altivec"
+      "vsx"
+    ];
+    # Power ISA v2.07
+    power8 = [
+      "altivec"
+      "vsx"
+      "vsx-2"
+    ];
+    # Power ISA v3.0
+    power9 = [
+      "altivec"
+      "vsx"
+      "vsx-2"
+      "vsx-3"
+    ];
+    # Power ISA v3.1
+    power10 = [
+      "altivec"
+      "vsx"
+      "vsx-2"
+      "vsx-3"
+    ];
+
     # other
     armv5te = [ ];
     armv6 = [ ];
@@ -544,6 +591,18 @@ rec {
         "la64v1.1"
       ];
 
+      # Power ISA
+      power4 = [ ];
+      G5 = withInferiors [ "power4" ];
+      power5 = withInferiors [ "power4" ];
+      cell = withInferiors [ "power5" ];
+      "power5+" = withInferiors [ "power5" ];
+      power6 = withInferiors [ "power5+" ];
+      power7 = withInferiors [ "power6" ];
+      power8 = withInferiors [ "power7" ];
+      power9 = withInferiors [ "power8" ];
+      power10 = withInferiors [ "power9" ];
+
       # other
       armv5te = [ ];
       armv6 = [ ];
@@ -634,5 +693,9 @@ rec {
       fma4Support = featureSupport "fma4";
       lsxSupport = featureSupport "lsx";
       lasxSupport = featureSupport "lasx";
+      altivecSupport = featureSupport "altivec";
+      vsxSupport = featureSupport "vsx";
+      vsx-2Support = featureSupport "vsx-2";
+      vsx-3Support = featureSupport "vsx-3";
     };
 }
