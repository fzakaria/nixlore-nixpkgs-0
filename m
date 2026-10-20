From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/26] rPackages: add license information
Date: Tue, 20 Oct 2026 12:02:42 +0000
Message-ID: <576371.patch.a3a4bf2b9247@nixpkgs.nixlore.dev>
In-Reply-To: <576371@nixpkgs.nixlore.dev>
References: <576371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576371/commits/a3a4bf2b924799a60b4467c27a0357d5d60b7390
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix          | 17 +++++++++++++++++
 .../development/r-modules/generate-r-packages.R |  8 +++++---
 2 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index fc3d60078b25..5c3b895e19d6 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -40,12 +40,17 @@ let
     args:
     let
       hydraPlatforms' = hydraPlatforms;
+      licenseMap = {
+        # Deprecated spdxID same as BSD-2-Clause-Views (https://spdx.org/licenses/BSD-2-Clause-FreeBSD.html)
+        BSD-2-Clause-FreeBSD = lib.licenses.bsd2WithViews;
+      };
     in
     lib.makeOverridable (
       {
         name,
         version,
         sha256,
+        spdx ? null,
         depends ? [ ],
         doCheck ? true,
         requireX ? false,
@@ -68,6 +73,18 @@ let
         meta.hydraPlatforms = hydraPlatforms;
         meta.broken = broken;
         meta.maintainers = maintainers;
+        meta.license =
+          # Unknown license
+          if spdx == null || lib.any isNull spdx then
+            lib.licenses.unfree
+          # Unlimited license
+          else if spdx == [ ] then
+            lib.licenses.free
+          # Known license
+          else
+            (if lib.length spdx == 1 then lib.head else lib.licenses.OR) (
+              lib.map (x: lib.getLicenseFromSpdxIdOr x licenseMap.${x}) spdx
+            );
       }
     );
 
diff --git a/pkgs/development/r-modules/generate-r-packages.R b/pkgs/development/r-modules/generate-r-packages.R
index 57f55a6eb65b..6cf1350d5aba 100755
--- a/pkgs/development/r-modules/generate-r-packages.R
+++ b/pkgs/development/r-modules/generate-r-packages.R
@@ -66,7 +66,7 @@ nixPrefetch <- function(name, version) {
 
 }
 
-formatPackage <- function(name, version, sha256, depends, imports, linkingTo) {
+formatPackage <- function(name, version, sha256, depends, imports, linkingTo, license) {
     options(warn=5)
     depends <- paste( if (is.na(depends)) "" else gsub("[ \t\n]+", "", depends)
                     , if (is.na(imports)) "" else gsub("[ \t\n]+", "", imports)
@@ -79,7 +79,9 @@ formatPackage <- function(name, version, sha256, depends, imports, linkingTo) {
     depends <- lapply(depends, escapeName)
     depends <- paste(depends)
     depends <- sort(unique(depends))
-    list(name=unbox(name), version=unbox(version), sha256=unbox(sha256), depends=depends)
+
+    analyzedLicense <- unlist(strsplit(tools::analyze_license(license)$spdx, " OR ", fixed=TRUE))
+    list(name=unbox(name), version=unbox(version), spdx=analyzedLicense, sha256=unbox(sha256), depends=depends)
 }
 
 cl <- makeCluster(10)
@@ -90,7 +92,7 @@ pkgTable$sha256 <- parApply(cl, pkgTable, 1, function(p) nixPrefetch(p[1], p[2])
 
 stopCluster(cl)
 
-pkgs <- lapply(1:nrow(pkgTable), function(i) with(pkgTable[i,], formatPackage(Package, Version, sha256, Depends, Imports, LinkingTo)))
+pkgs <- lapply(1:nrow(pkgTable), function(i) with(pkgTable[i,], formatPackage(Package, Version, sha256, Depends, Imports, LinkingTo, License)))
 names(pkgs) <- lapply(pkgs, function(p) escapeName(p$name))
 
 # Mark deleted packages as broken
