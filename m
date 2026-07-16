From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.SingleR: fix build
Date: Thu, 16 Jul 2026 02:47:21 +0000
Message-ID: <542446.patch.ef79798d7f00@nixpkgs.nixlore.dev>
In-Reply-To: <542446@nixpkgs.nixlore.dev>
References: <542446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542446/commits/ef79798d7f005cdeace7e7c70e6350eb0e32c390
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 4b1c9c346888..3459e6d0c47a 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2195,6 +2195,14 @@ let
       };
     });
 
+    SingleR = old.SingleR.overrideAttrs (attrs: {
+      postPatch = ''
+        substituteInPlace src/find_classic_markers.cpp --replace-fail \
+          "Rcpp::IntegerVector val(de_n);" \
+          "Rcpp::IntegerVector val(static_cast<int>(de_n));"
+      '';
+    });
+
     SpliceWiz = old.SpliceWiz.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
     });
