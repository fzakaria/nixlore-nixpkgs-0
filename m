From: "fettgoenner" <paulmatti@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] scipopt-ug: 1.0.0-beta6 -> 1.0.0
Date: Fri, 21 Nov 2025 18:31:04 +0000
Message-ID: <463827.patch.043eccbedd90@nixpkgs.nixlore.dev>
In-Reply-To: <463827@nixpkgs.nixlore.dev>
References: <463827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463827/commits/043eccbedd904fad6262643d43aa35d452b8f2a0
X-GitHub-Login: pmeinhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scipopt-ug/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sc/scipopt-ug/package.nix b/pkgs/by-name/sc/scipopt-ug/package.nix
index 96b9ae0d34de..b1b2cc77fd19 100644
--- a/pkgs/by-name/sc/scipopt-ug/package.nix
+++ b/pkgs/by-name/sc/scipopt-ug/package.nix
@@ -6,21 +6,21 @@
   scipopt-scip,
   zlib,
   mpi,
+  gmp,
+  mpfr,
 }:
 
 stdenv.mkDerivation rec {
   pname = "scipopt-ug";
-  version = "1.0.0-beta6";
+  version = "1.0.0";
 
   # To correlate scipVersion and version, check: https://scipopt.org/#news
-  scipVersion = "9.2.4";
+  scipVersion = "10.0.0";
 
   # Take the SCIPOptSuite source since no other source exists publicly.
   src = fetchzip {
-    url = "https://github.com/scipopt/scip/releases/download/v${
-      lib.replaceStrings [ "." ] [ "" ] scipVersion
-    }/scipoptsuite-${scipVersion}.tgz";
-    hash = "sha256-ZFgHaC4JL0eFt/do0ucGkarmfL1WdGEecrE1iPBpFh0=";
+    url = "https://github.com/scipopt/scip/releases/download/v${scipVersion}/scipoptsuite-${scipVersion}.tgz";
+    hash = "sha256-Nskb8quLsox7igz1UZCfd+VjR9Q8/oa8dZBYjAdc1EU=";
   };
 
   sourceRoot = "${src.name}/ug";
@@ -33,6 +33,8 @@ stdenv.mkDerivation rec {
     scipopt-scip
     mpi
     zlib
+    gmp
+    mpfr
   ];
 
   meta = {
