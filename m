From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] rPackages.RPesto: fix build
Date: Thu, 19 Feb 2026 22:54:31 +0000
Message-ID: <492288.patch.c622b7483304@nixpkgs.nixlore.dev>
In-Reply-To: <492288@nixpkgs.nixlore.dev>
References: <492288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492288/commits/c622b7483304cd14142cfd3e471a855d3b6c5de7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 361cef68487c..dd7f580c784e 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -435,6 +435,10 @@ let
       cargo
       rustc
     ];
+    RPesto = with pkgs; [
+      cargo
+      rustc
+    ];
     audio = [ pkgs.portaudio ];
     BayesChange = [ pkgs.gsl ];
     BayesSAE = [ pkgs.gsl ];
@@ -3151,6 +3155,10 @@ let
       preConfigure = "patchShebangs configure";
     });
 
+    RPesto = old.RPesto.overrideAttrs (_: {
+      preConfigure = "patchShebangs configure";
+    });
+
     pkgdepends = old.pkgdepends.overrideAttrs (attrs: {
       postPatch = ''
         patchShebangs configure
