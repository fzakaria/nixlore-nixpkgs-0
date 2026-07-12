From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.pathfindR: remove broken patch
Date: Sun, 12 Jul 2026 15:04:10 +0000
Message-ID: <541071.patch.fa2732910d88@nixpkgs.nixlore.dev>
In-Reply-To: <541071@nixpkgs.nixlore.dev>
References: <541071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541071/commits/fa2732910d88d82697d76947d1d39025e16db378
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 435b373e0dfe..d90fea393337 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2443,15 +2443,6 @@ let
       '';
     });
 
-    pathfindR = old.pathfindR.overrideAttrs (attrs: {
-      postPatch = ''
-        substituteInPlace "R/zzz.R" \
-          --replace-fail "    check_java_version()" "    Sys.setenv(JAVA_HOME = \"${lib.getBin pkgs.jre_minimal}\"); check_java_version()"
-        substituteInPlace "R/active_snw_search.R" \
-          --replace-fail "system(paste0(\"java" "system(paste0(\"${lib.getBin pkgs.jre_minimal}/bin/java"
-      '';
-    });
-
     pbdZMQ = old.pbdZMQ.overrideAttrs (attrs: {
       postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
         for file in R/*.{r,r.in}; do
