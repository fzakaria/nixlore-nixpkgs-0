From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/26] rPackages.SingleR: fix build
Date: Tue, 20 Oct 2026 12:03:01 +0000
Message-ID: <576371.patch.d02dfb37509a@nixpkgs.nixlore.dev>
In-Reply-To: <576371@nixpkgs.nixlore.dev>
References: <576371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576371/commits/d02dfb37509ac045370609764347836964770627
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ef79798d7f005cdeace7e7c70e6350eb0e32c390.
---
 pkgs/development/r-modules/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 7a23f7e7c917..c8d150455aaa 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2440,12 +2440,8 @@ let
       };
     });
 
-    SingleR = old.SingleR.overrideAttrs (attrs: {
-      postPatch = ''
-        substituteInPlace src/find_classic_markers.cpp --replace-fail \
-          "Rcpp::IntegerVector val(de_n);" \
-          "Rcpp::IntegerVector val(static_cast<int>(de_n));"
-      '';
+    SpliceWiz = old.SpliceWiz.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
     });
 
     SynExtend = old.SynExtend.overrideAttrs (attrs: {
