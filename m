From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm: convert to alias
Date: Thu, 21 May 2026 07:54:52 +0000
Message-ID: <522535.patch.82ad6af457d7@nixpkgs.nixlore.dev>
In-Reply-To: <522535@nixpkgs.nixlore.dev>
References: <522535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522535/commits/82ad6af457d7dc4308a29d3d9ec2caf91134ca58
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To prevent usage of `pnpm` in nixpkgs, convert it to a proper alias.
pnpm updates often break our tooling, which means we have to do treewide
changes for some pnpm version updates. By forcing packages to pin to
a certain pnpm version, we can avoid this issue.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/build-support/node/fetch-pnpm-deps/default.nix | 6 ++----
 pkgs/by-name/pn/pnpm-fixup-state-db/package.nix     | 6 +++---
 pkgs/top-level/aliases.nix                          | 1 +
 pkgs/top-level/all-packages.nix                     | 1 -
 4 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index 46b0c67c868b..c8f109247af5 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -6,15 +6,13 @@
   moreutils,
   cacert,
   makeSetupHook,
-  pnpm,
+  pnpm_11,
   pnpm-fixup-state-db,
   writableTmpDirAsHomeHook,
   yq,
   zstd,
 }:
 let
-  pnpmLatest = pnpm;
-
   supportedFetcherVersions = [
     1 # First version. Here to preserve backwards compatibility
     2 # Ensure consistent permissions. See https://github.com/NixOS/nixpkgs/pull/422975
@@ -26,7 +24,7 @@ in
     {
       hash ? "",
       pname,
-      pnpm ? pnpmLatest,
+      pnpm ? pnpm_11,
       pnpmWorkspaces ? [ ],
       prePnpmInstall ? "",
       pnpmInstallFlags ? [ ],
diff --git a/pkgs/by-name/pn/pnpm-fixup-state-db/package.nix b/pkgs/by-name/pn/pnpm-fixup-state-db/package.nix
index 66c5da928e16..3dcca52fed9d 100644
--- a/pkgs/by-name/pn/pnpm-fixup-state-db/package.nix
+++ b/pkgs/by-name/pn/pnpm-fixup-state-db/package.nix
@@ -2,7 +2,7 @@
   buildNpmPackage,
   lib,
   nodejs,
-  pnpm,
+  pnpm_11,
   tests,
 }:
 buildNpmPackage {
@@ -21,7 +21,7 @@ buildNpmPackage {
   '';
 
   passthru.tests = {
-    inherit (tests) pnpm;
+    inherit (tests) pnpm_11;
   };
 
   __structuredAttrs = true;
@@ -29,6 +29,6 @@ buildNpmPackage {
   meta = {
     license = lib.licenses.mit;
     mainProgram = "pnpm-fixup-state-db";
-    inherit (pnpm.meta) maintainers;
+    inherit (pnpm_11.meta) maintainers;
   };
 }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fa2dd3bf642b..05fea6c1ae81 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1723,6 +1723,7 @@ mapAliases {
   pltScheme = throw "'pltScheme' has been renamed to/replaced by 'racket'"; # Converted to throw 2025-10-27
   plv8 = throw "'plv8' has been removed. Use 'postgresqlPackages.plv8' instead."; # Added 2025-07-19
   pn = throw "'pn' has been removed as upstream was archived in 2020"; # Added 2025-10-17
+  pnpm = pnpm_11; # Added 2026-05-21
   poac = throw "'poac' has been renamed to/replaced by 'cabinpkg'"; # Converted to throw 2025-10-27
   pocket-updater-utility = throw "'pocket-updater-utility' has been renamed to/replaced by 'pupdate'"; # Converted to throw 2025-10-27
   podofo010 = throw "'podofo010' has been renamed to/replaced by 'podofo_0_10'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2ec4a15282aa..b727c0abc3fe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3119,7 +3119,6 @@ with pkgs;
     pnpm_10
     pnpm_11
     ;
-  pnpm = pnpm_11;
 
   inherit (callPackages ../build-support/node/fetch-pnpm-deps { })
     fetchPnpmDeps
