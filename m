From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.cn_farms: fix build by dropping patch
Date: Wed, 15 Jul 2026 20:53:48 +0000
Message-ID: <542359.patch.cd634ab009f3@nixpkgs.nixlore.dev>
In-Reply-To: <542359@nixpkgs.nixlore.dev>
References: <542359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542359/commits/cd634ab009f3b1b3099c36a36c1647176ac50187
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index d8393cdcf898..e98d9f4b7096 100644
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
