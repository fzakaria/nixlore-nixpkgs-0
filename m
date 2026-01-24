From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/24] scipopt-ug: migrate to finalAttrs
Date: Sat, 24 Jan 2026 17:15:59 +0000
Message-ID: <483404.patch.41144f467b2e@nixpkgs.nixlore.dev>
In-Reply-To: <483404@nixpkgs.nixlore.dev>
References: <483404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483404/commits/41144f467b2e7ceb7d38f611ad50930fb1ff2c76
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scipopt-ug/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sc/scipopt-ug/package.nix b/pkgs/by-name/sc/scipopt-ug/package.nix
index 61fa4a225bfb..0629250a7ddf 100644
--- a/pkgs/by-name/sc/scipopt-ug/package.nix
+++ b/pkgs/by-name/sc/scipopt-ug/package.nix
@@ -9,7 +9,7 @@
   gmp,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "scipopt-ug";
   version = "1.0.0";
 
@@ -18,11 +18,11 @@ stdenv.mkDerivation rec {
 
   # Take the SCIPOptSuite source since no other source exists publicly.
   src = fetchzip {
-    url = "https://github.com/scipopt/scip/releases/download/v${scipVersion}/scipoptsuite-${scipVersion}.tgz";
+    url = "https://github.com/scipopt/scip/releases/download/v${finalAttrs.scipVersion}/scipoptsuite-${finalAttrs.scipVersion}.tgz";
     hash = "sha256-Nskb8quLsox7igz1UZCfd+VjR9Q8/oa8dZBYjAdc1EU=";
   };
 
-  sourceRoot = "${src.name}/ug";
+  sourceRoot = "${finalAttrs.src.name}/ug";
 
   nativeBuildInputs = [
     cmake
@@ -37,9 +37,9 @@ stdenv.mkDerivation rec {
 
   meta = {
     maintainers = with lib.maintainers; [ fettgoenner ];
-    changelog = "https://scipopt.org/doc-${scipVersion}/html/RN${lib.versions.major scipVersion}.php";
+    changelog = "https://scipopt.org/doc-${finalAttrs.scipVersion}/html/RN${lib.versions.major finalAttrs.scipVersion}.php";
     description = "Ubiquity Generator framework to parallelize branch-and-bound based solvers";
     license = lib.licenses.lgpl3Plus;
     homepage = "https://ug.zib.de";
   };
-}
+})
