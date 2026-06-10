From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] maintainers/scripts/coverage.nix: add optional language attrs
Date: Wed, 10 Jun 2026 00:56:14 +0000
Message-ID: <530162.patch.a2defcb72768@nixpkgs.nixlore.dev>
In-Reply-To: <530162@nixpkgs.nixlore.dev>
References: <530162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530162/commits/a2defcb72768e82f203945078713ae3859594154
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 maintainers/scripts/coverage.nix | 35 ++++++++++++++++++++++++++++----
 1 file changed, 31 insertions(+), 4 deletions(-)

diff --git a/maintainers/scripts/coverage.nix b/maintainers/scripts/coverage.nix
index 09d0a3f50583..4c80df26be5b 100644
--- a/maintainers/scripts/coverage.nix
+++ b/maintainers/scripts/coverage.nix
@@ -156,8 +156,6 @@ let
     in
     if package == null then
       throw "Package with an attribute name `${path}` does not exist."
-    else if get-script package == null then
-      throw "Package with an attribute name `${path}` does not have a `passthru.updateScript` attribute defined."
     else
       {
         attrPath = path;
@@ -226,13 +224,41 @@ let
       version = lib.getVersion package;
       strictDeps = package.strictDeps;
       __structuredAttrs = package.__structuredAttrs;
+      # ${ if ? then } syntax over // optionalAttrs for perf benefits
+      # see https://github.com/NixOS/nixpkgs/pull/506793
+      # premature optimization can be fun :)
+      languageAttrs = {
+        # python
+        ${if package ? pyproject then "pyproject" else null} =
+          package.pyproject != null && package.pyproject != false;
+        # checks pyproject because its in all python builders
+        ${if package ? pyproject then "pythonImportsCheck" else null} = package ? pythonImportsCheck;
+
+        # node/npm
+        # https://github.com/NixOS/nixpkgs/issues/529285
+        ${if package ? pnpmDeps then "pnpm" else null} =
+          package.pnpmDeps.pnpm.version or (lib.getVersion package.pnpmDeps.pnpm);
+        # kinda hacky but seems mostly consistent across the repo?.. tested on mdx-language-server
+        ${
+          if package ? postPatch && lib.hasInfix "package-lock.json" package.postPatch then
+            "lockFile"
+          else
+            null
+        } =
+          true;
+
+        # rust
+        # https://github.com/NixOS/nixpkgs/issues/327064
+        ${if package ? cargoDeps && package.cargoDeps ? lockFile then "lockFile" else null} = true; # want to get rid of these
+
+      };
     };
 
   # JSON file with data for update.py.
   packagesJson = pkgs.writeText "packages.json" (builtins.toJSON (map packageData packages));
 in
-pkgs.stdenv.mkDerivation {
-  name = "nixpkgs-update-script";
+pkgs.stdenvNoCC.mkDerivation {
+  name = "nixpkgs-coverage-checker";
   buildCommand = ''
     echo ""
     echo "----------------------------------------------------------------"
@@ -246,5 +272,6 @@ pkgs.stdenv.mkDerivation {
   shellHook = ''
     unset shellHook # do not contaminate nested shells
     exec ${lib.getExe' pkgs.toybox "cat"} ${packagesJson} | ${lib.getExe pkgs.jq}
+    exit 0 # prevent new shell
   '';
 }
