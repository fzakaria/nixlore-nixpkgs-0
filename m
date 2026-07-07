From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/47] rPackages.cn_farms: fix build by dropping patch
Date: Tue, 07 Jul 2026 15:56:20 +0000
Message-ID: <539315.patch.b3bd3fef87f9@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315/commits/b3bd3fef87f9de56201f787bdc9e88f64f69fecf
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 202a3752672a..f9ac2fce893f 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2393,15 +2393,6 @@ let
       preConfigure = "patchShebangs configure";
     });
 
-    cn_farms = old.cn_farms.overrideAttrs (attrs: {
-      postPatch = ''
-        # https://developer.r-project.org/blosxom.cgi/R-devel/NEWS/2025/01/08#n2025-01-08
-        substituteInPlace "src/sparse_farms.c" \
-        --replace-fail "Calloc" "R_Calloc" \
-        --replace-fail "Free" "R_Free"
-      '';
-    });
-
     covidsymptom = old.covidsymptom.overrideAttrs (attrs: {
       preConfigure = "rm R/covidsymptomdata.R";
     });
