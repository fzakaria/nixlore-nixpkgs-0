From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/47] rPackages.SingleR: fix build
Date: Tue, 07 Jul 2026 15:56:27 +0000
Message-ID: <539315.patch.4a25c9a06fe7@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315/commits/4a25c9a06fe71f61b6992bbe8250ebb0174b403c
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index ea844d146cca..348d1fd59f87 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2190,6 +2190,14 @@ let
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
