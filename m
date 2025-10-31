From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/82] rPackages.pliman: fix install
Date: Fri, 31 Oct 2025 23:05:49 +0000
Message-ID: <457385.patch.203d1712505e@nixpkgs.nixlore.dev>
In-Reply-To: <457385@nixpkgs.nixlore.dev>
References: <457385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457385/commits/203d1712505ee6421e0ee5b776fc9e2483f5952e
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add missing deps
- EBImage is a Bioc dependency of the CRAN package, so it's not listed
  as Imports/Depends
---
 pkgs/development/r-modules/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index e9f7fd443a7b..aa45edeafb36 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -394,6 +394,7 @@ let
     spectralGraphTopology = [ self.CVXR ];
     FactoMineR = [ self.car ];
     pander = [ self.codetools ];
+    pliman = [ self.EBImage ];
     rmsb = [ self.rstantools ];
     gastempt = [ self.rstantools ];
     interactiveDisplay = [ self.BiocManager ];
@@ -1049,6 +1050,10 @@ let
     clustermq = [ pkgs.pkg-config ];
     coga = [ pkgs.gsl.dev ];
     mBvs = [ pkgs.gsl.dev ];
+    pliman = with pkgs; [
+      fftw.dev
+      libpng.dev
+    ];
     rcontroll = [ pkgs.gsl.dev ];
     deepSNV = with pkgs; [
       xz.dev
