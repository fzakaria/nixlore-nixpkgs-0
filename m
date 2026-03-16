From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] rPackages.hypeR: revert outdated fix
Date: Mon, 16 Mar 2026 23:09:22 +0000
Message-ID: <500546.patch.22d68fee42c6@nixpkgs.nixlore.dev>
In-Reply-To: <500546@nixpkgs.nixlore.dev>
References: <500546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500546/commits/22d68fee42c6b4e95e8071b34d9cefa7ff6d2c43
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3d76d853a8a1ad0761ddd55d7216496cd1c9a2a5, reversing
changes made to 32e56b1ac6cefe7be0a4bed34e5c5c47d17c23ff.
---
 pkgs/development/r-modules/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 8133b4618be8..decfbdf4f856 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2041,13 +2041,6 @@ let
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
