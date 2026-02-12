From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nodePackages: remove main-programs.nix
Date: Thu, 12 Feb 2026 21:32:28 +0000
Message-ID: <489930.patch.2068ead2aa70@nixpkgs.nixlore.dev>
In-Reply-To: <489930@nixpkgs.nixlore.dev>
References: <489930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489930/commits/2068ead2aa7008605c0c48074b2818989b1accba
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No entries left, so clean this up.
---
 pkgs/development/node-packages/README.md         |  3 +--
 pkgs/development/node-packages/default.nix       | 13 -------------
 pkgs/development/node-packages/main-programs.nix |  3 ---
 pkgs/development/node-packages/overrides.nix     |  9 ---------
 pkgs/development/node-packages/remove-attr.py    |  6 ------
 5 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/development/node-packages/main-programs.nix

diff --git a/pkgs/development/node-packages/README.md b/pkgs/development/node-packages/README.md
index 5f5d28475aec..c13e1b717eed 100644
--- a/pkgs/development/node-packages/README.md
+++ b/pkgs/development/node-packages/README.md
@@ -61,8 +61,7 @@ To add a package from npm to Nixpkgs:
     ```
 
     If the package doesn't build, you may need to add an override as explained above.
-4. If the package's name doesn't match any of the executables it provides, add an entry in [pkgs/development/node-packages/main-programs.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/main-programs.nix). This will be the case for all scoped packages, e.g., `@angular/cli`.
-5. Add and commit all modified and generated files.
+4. Add and commit all modified and generated files.
 
 For more information about the generation process, consult the [README.md](https://github.com/svanderburg/node2nix) file of the `node2nix` tool.
 
diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
index 4257770dc02d..25ae1500976c 100644
--- a/pkgs/development/node-packages/default.nix
+++ b/pkgs/development/node-packages/default.nix
@@ -11,7 +11,6 @@ let
     composeManyExtensions
     extends
     makeExtensible
-    mapAttrs
     ;
 
   nodePackages =
@@ -21,23 +20,11 @@ let
       inherit (stdenv.hostPlatform) system;
     };
 
-  mainProgramOverrides =
-    final: prev:
-    mapAttrs (
-      pkgName: mainProgram:
-      prev.${pkgName}.override (oldAttrs: {
-        meta = oldAttrs.meta // {
-          inherit mainProgram;
-        };
-      })
-    ) (import ./main-programs.nix);
-
   aliases =
     final: prev: lib.optionalAttrs config.allowAliases (import ./aliases.nix pkgs lib final prev);
 
   extensions = composeManyExtensions [
     aliases
-    mainProgramOverrides
     (import ./overrides.nix { inherit pkgs nodejs; })
   ];
 in
diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
deleted file mode 100644
index 71ea5a00e702..000000000000
--- a/pkgs/development/node-packages/main-programs.nix
+++ /dev/null
@@ -1,3 +0,0 @@
-# Use this file to add `meta.mainProgram` to packages in `nodePackages`.
-{
-}
diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index cdedffe7e865..0cadec4c4255 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -1,20 +1,11 @@
-# Do not use overrides in this file to add  `meta.mainProgram` to packages. Use `./main-programs.nix`
-# instead.
 { pkgs, nodejs }:
 
 let
   inherit (pkgs)
-    stdenv
     lib
-    callPackage
     fetchFromGitHub
-    fetchurl
     fetchpatch
-    nixosTests
     ;
-
-  since = version: lib.versionAtLeast nodejs.version version;
-  before = version: lib.versionOlder nodejs.version version;
 in
 
 final: prev: {
diff --git a/pkgs/development/node-packages/remove-attr.py b/pkgs/development/node-packages/remove-attr.py
index 2b13dcd5ee87..cd61f2053be0 100755
--- a/pkgs/development/node-packages/remove-attr.py
+++ b/pkgs/development/node-packages/remove-attr.py
@@ -43,12 +43,6 @@ def remove(attr):
                 else:
                     sys.stdout.write(line)
 
-    with fileinput.input(os.path.join(os.path.dirname(__file__), 'main-programs.nix'), inplace=1) as main_programs:
-        safe_attr = re.escape(attr)
-        for line in main_programs:
-            if not re.fullmatch(rf'  "?{safe_attr}"? = ".*";\n', line):
-                sys.stdout.write(line)
-
     with fileinput.input(os.path.join(os.path.dirname(__file__), 'overrides.nix'), inplace=1) as overrides:
         safe_attr = re.escape(attr)
         in_attr = False
