From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.hypeR: revert outdated fix
Date: Sat, 21 Mar 2026 19:33:58 +0000
Message-ID: <502016.patch.09c9c30f9cd8@nixpkgs.nixlore.dev>
In-Reply-To: <502016@nixpkgs.nixlore.dev>
References: <502016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502016/commits/09c9c30f9cd85a48e99010085b6c74ff1806745c
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3d76d853a8a1ad0761ddd55d7216496cd1c9a2a5, reversing
changes made to 32e56b1ac6cefe7be0a4bed34e5c5c47d17c23ff.
---
 pkgs/development/r-modules/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 87b525abc9c1..9e875c370bf4 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2037,13 +2037,6 @@ let
       postPatch = "patchShebangs configure";
     });
 
-    hypeR = old.hypeR.overrideAttrs (attrs: {
-      postPatch = ''
-        substituteInPlace NAMESPACE R/db_msig.R --replace-fail \
-        "msigdbr_show_species" "msigdbr_species"
-      '';
-    });
-
     alcyon = old.alcyon.overrideAttrs (attrs: {
       configureFlags = [
         "--enable-force-openmp"
