From: "Moritz Heidkamp" <moritz@twoticketsplease.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] chicken: Add chicken major version to egg package names
Date: Mon, 12 Oct 2026 11:08:43 +0000
Message-ID: <573155.patch.5ba0063a4492@nixpkgs.nixlore.dev>
In-Reply-To: <573155@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155/commits/5ba0063a4492d371134e4da1e211b1962a3d533f
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only cosmetic but useful for debugging.
---
 .../compilers/chicken/common/eggDerivation.nix     | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/chicken/common/eggDerivation.nix b/pkgs/development/compilers/chicken/common/eggDerivation.nix
index 17cea37a31c8..3c1a3ab7a428 100644
--- a/pkgs/development/compilers/chicken/common/eggDerivation.nix
+++ b/pkgs/development/compilers/chicken/common/eggDerivation.nix
@@ -53,7 +53,7 @@ lib.extendMkDerivation {
     let
       nameVersionAssertion =
         pred: lib.assertMsg pred "either name or both pname and version must be given";
-      pname =
+      eggName =
         if args ? pname then
           assert nameVersionAssertion (!args ? name && args ? version);
           args.pname
@@ -84,7 +84,9 @@ lib.extendMkDerivation {
       '';
     in
     {
-      pname = "chicken-${pname}${lib.optionalString (!finalAttrs.doCheck) "-no-check"}";
+      pname = "chicken-${lib.versions.major chicken.version}-${eggName}${
+        lib.optionalString (!finalAttrs.doCheck) "-no-check"
+      }";
       inherit version;
       # Eggs are found in dev, which propagates out and the eggs they depend on.
       outputs =
@@ -167,7 +169,7 @@ lib.extendMkDerivation {
         if [ -e tests/run.scm ]; then
           (
             cd tests
-            csi -s run.scm ${pname} "${version}"
+            csi -s run.scm ${eggName} "${version}"
           )
         fi
 
@@ -199,8 +201,8 @@ lib.extendMkDerivation {
 
           # Patching the generated .egg-info instead of the original .egg; see the
           # script for why.
-          csi -s ${./patch-egg-info.scm} ${lib.escapeShellArg version} "$devRepository" < "$devRepository/${pname}.egg-info" > "${pname}.egg-info.new"
-          mv "${pname}.egg-info.new" "$devRepository/${pname}.egg-info"
+          csi -s ${./patch-egg-info.scm} ${lib.escapeShellArg version} "$devRepository" < "$devRepository/${eggName}.egg-info" > "${eggName}.egg-info.new"
+          mv "${eggName}.egg-info.new" "$devRepository/${eggName}.egg-info"
 
           # Programs run with the repositories of the eggs they use, which are the
           # ones holding extensions and import libraries, in the out outputs, and
@@ -265,7 +267,7 @@ lib.extendMkDerivation {
           '';
 
       passthru = {
-        eggName = pname;
+        inherit eggName;
       }
       // args.passthru or { };
 
